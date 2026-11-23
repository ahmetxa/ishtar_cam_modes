#!/usr/bin/env python
"""Read-only HyperOS 4 camera probe for Faz10.1 (IMPL-97, F10.1-01 to F10.1-08).

Runs the frozen PRB1..PRB8 shell payloads on the pinned device dc27e5d0 through
platform-tools/adb.exe, scans each transcript for identity values before any of
its text is printed, and assembles the passing transcripts into one snapshot.
PRB9 and PRB10 are data only and never run from this script. Standard library
only; no install, no mode switch, no am start, no host shell.

Usage:
    py -3 scripts/hyperos4-probe.py --live manager [--skip-prb3]
    py -3 scripts/hyperos4-probe.py --live services
    py -3 scripts/hyperos4-probe.py --assemble MANAGER_DUMP SERVICES_DUMP
    py -3 scripts/hyperos4-probe.py --scan-file PATH [PATH ...]
    py -3 scripts/hyperos4-probe.py --self-test

Exit codes: 0 success; 1 self-test FAIL or identity hit; 2 usage error or
refusal; 3 adb or device missing; 4 other root manager; 5 root or timeout stop.
"""

import argparse
import contextlib
import datetime
import glob
import hashlib
import io
import os
import re
import subprocess
import sys
import tempfile

REPO_ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
ADB = os.path.join(REPO_ROOT, "platform-tools", "adb.exe")
SNAPSHOT_DIR = os.path.join(REPO_ROOT, "snapshots")
SNAPSHOT_GLOB = "*__Faz10.1__probe.txt"
SERIAL = "dc27e5d0"
OWN_MANAGER = "com.sukisu.ultra"
TIMEOUT_S = 60
REDACTED = "<redacted>"
CLASSES = ("luhn15", "keyvalue", "serial")
TIMESTAMP_FORMAT = "%Y-%m-%dT%H:%M:%SZ"
SNAPSHOT_HEADER = (
    "# Faz10.1 HyperOS 4 probe (IMPL-97)\n"
    "# taken   : %s (manager group)\n"
    "# taken   : %s (services group)\n"
    "# serial  : " + SERIAL + "\n"
    "# identity scan: PASS (luhn15=0 keyvalue=0 serial=0)\n"
)

# --- Frozen payloads (F10.1-01) ---------------------------------------------
# The text of ORCHESTRATION_PLAN.md:650-659 after each ID and its spaces, byte
# for byte. Raw strings: the payloads hold backslashes and single quotes, and
# no double quote. Do not edit; a change is a plan change.

PRB = {
    "PRB1": r"pm list packages --show-versioncode | grep -iE 'sukisu|ksu|kernelsu|rifsxd|weishu|apatch|magisk|ishtar'",
    "PRB2": r"cmd package query-activities --brief -a android.intent.action.VIEW -d ksu://webui",
    "PRB3": r"dumpsys package com.sukisu.ultra | grep -m3 -E 'versionName=|versionCode=|lastUpdateTime='; cmd package resolve-activity --brief -n com.sukisu.ultra/.ui.webui.WebUIActivity",
    "PRB4": r"su -v; su -V; timeout 20 su -c '/data/adb/ksud -V; id -Z'",
    "PRB5": r"timeout 20 su -c 'ls -la /data/adb/ksu; ls -ld /data/adb/metamodule; grep -il metamodule= /data/adb/modules/*/module.prop; grep -ac com.ishtar.cammodes /data/adb/ksu/.allowlist'",
    "PRB6": r"su -c 'cat /proc/1/mountinfo' | grep -E '^[0-9]+ [0-9]+ [0-9]+:[0-9]+ /adb/modules/' | cut -d' ' -f5 | cut -d/ -f2-3 | sort | uniq -c; su -c 'cat /proc/1/mountinfo' | grep -cE ' - [^ ]+ KSU '",
    "PRB7": r"getprop | grep -E '^\[init\.svc\.[^]]*camera'; grep -rhoE '^service [^ ]*camera[^ ]* [^ ]+' /system/etc/init /vendor/etc/init /odm/etc/init 2>/dev/null | sort -u; ps -A -o LABEL,NAME | grep -i camera",
    "PRB8": r"ls -lZ /odm/lib64/hw/camera.qcom.so /odm/lib64/camera/com.qti.sensormodule.ishtar_semco_imx989_wide.bin; ls -ldZ /odm/lib64/hw /odm/lib64/camera",
    "PRB9": r"timeout 20 su -c 'ls -ldZ /data/data/org.codeaurora.snapcam/shared_prefs; ls -lZ /data/data/org.codeaurora.snapcam/shared_prefs/org.codeaurora.snapcam_preferences.xml; grep -l -e pref_raw_key -e pref_fix_resolution_key /data/data/org.codeaurora.snapcam/shared_prefs/*.xml'",
    "PRB10": r"settings get secure sysui_qs_tiles",
}
ORDER = tuple("PRB%d" % n for n in range(1, 11))
LIVE = ("PRB1", "PRB2", "PRB3", "PRB4", "PRB5", "PRB6", "PRB7", "PRB8")
# Split only so the source holds no digit run of 15 or more.
PRB_SHA256 = ("515d426d45bb8cf90ea5c5b9db9cf84b210983c10be4a666"
              "5384778700188f84")

# --- Identity patterns (F10.1-02) -------------------------------------------
# Key names are built by concatenation so no key literal sits in this source.

IDENTITY_KEYS = ("persist.sys.miui" + ".sno", "ro.ril.miui" + ".imei0",
                 "ro.ril.miui" + ".imei1")
SERIAL_KEYS = ("ro" + ".serialno", "ro.boot" + ".serialno")
KEY_SNO, KEY_IMEI0, KEY_IMEI1 = IDENTITY_KEYS
SERIAL_KEY, SERIAL_BOOT_KEY = SERIAL_KEYS


def _key_alt(keys):
    return "(?:%s)" % "|".join(re.escape(k) for k in keys)


LUHN_RE = re.compile(r"(?<!\d)\d{15}(?!\d)")
KEYVALUE_RE = re.compile(
    r"(?<![\w.])%s\]?\s*[=:]\s*\[?([^\]\s]*)" % _key_alt(IDENTITY_KEYS))
SERIAL_RE = re.compile(
    r"(?<![\w.])%s\]?\s*[=:]\s*\[?([^\]\s]*)" % _key_alt(SERIAL_KEYS))

# --- Transport, manager and root rules (F10.1-04 to F10.1-06) ---------------

TRANSPORT_RE = re.compile(
    r"^(adb: )?error: (device '[^']*' not found|device offline|device unauthorized"
    r"|no devices/emulators found)")
PKG_RE = re.compile(r"^package:(\S+)")
MANAGER_RE = re.compile(r"sukisu|ksu|kernelsu|rifsxd|weishu|apatch|magisk",
                        re.IGNORECASE)
COMPONENT_RE = re.compile(r"^\s*(\S+)/\S+$")
TAKEN_RE = re.compile(r"^# taken\s*: (\S+)", re.MULTILINE)
GROUP_RE = re.compile(r"^# group[ \t]*: (\S+)[ \t\r]*$", re.MULTILINE)
SERIAL_LINE_RE = re.compile(r"^# serial[ \t]*: (\S+)[ \t\r]*$", re.MULTILINE)
ASSEMBLE_PREFIX = {"manager": "ishtar-faz101-manager-",
                   "services": "ishtar-faz101-services-"}


class Refused(Exception):
    """A payload or ID outside the frozen live table; raised before any spawn."""


class SpawnFailed(Exception):
    """adb.exe exists but could not be started; raised by run_prb."""


def luhn_ok(digits):
    """True when a digit string passes the Luhn check."""
    total = 0
    for i, ch in enumerate(reversed(digits)):
        d = int(ch)
        if i % 2:
            d *= 2
            if d > 9:
                d -= 9
        total += d
    return total % 10 == 0


def scan(text):
    """Return {class: [1-based line numbers]} for the three identity classes."""
    hits = {name: [] for name in CLASSES}
    for no, line in enumerate(text.splitlines(), 1):
        if any(luhn_ok(run) for run in LUHN_RE.findall(line)):
            hits["luhn15"].append(no)
        if any(v and v != REDACTED for v in KEYVALUE_RE.findall(line)):
            hits["keyvalue"].append(no)
        if any(v not in ("", SERIAL, REDACTED) for v in SERIAL_RE.findall(line)):
            hits["serial"].append(no)
    return hits


def report(hits):
    """Class counts and hit line numbers; never line text."""
    parts = []
    for name in CLASSES:
        lines = hits[name]
        where = " at lines " + ", ".join(str(n) for n in lines) if lines else ""
        parts.append("%s=%d%s" % (name, len(lines), where))
    return " ".join(parts)


def is_transport_error(status, text):
    """A non-zero exit whose segment reports that the adb transport is gone."""
    if status in (0, "timeout"):
        return False
    return any(TRANSPORT_RE.match(line) for line in text.splitlines())


def has_foreign_manager(prb_id, text):
    """PRB1: a manager-named package other than ours. PRB2: a component of another package."""
    for line in text.splitlines():
        if prb_id == "PRB1":
            m = PKG_RE.match(line)
            if m and MANAGER_RE.search(m.group(1)) and m.group(1) != OWN_MANAGER:
                return True
        else:
            m = COMPONENT_RE.match(line)
            if m and m.group(1) != OWN_MANAGER:
                return True
    return False


def has_root_context(text):
    """True when a PRB4 segment shows a root SELinux context."""
    return any(line.startswith("u:r:") for line in text.splitlines())


# --- Dump handling and runner (F10.1-01) ------------------------------------

def _read_text(path):
    with open(path, "rb") as f:
        return f.read().decode("utf-8", errors="replace")


def _put(out, text):
    """Append text to the dump, flush, and return the end offset."""
    out.seek(0, os.SEEK_END)
    out.write(text.encode("utf-8"))
    out.flush()
    return out.tell()


def run_prb(prb_id, payload, out):
    """Spawn one frozen live payload and append its block to the dump.

    Refuses (raises Refused) before any process starts when prb_id is outside
    LIVE or payload is not the table's text. Returns (status, segment) where
    status is the exit code or "timeout" and segment is the block's output.
    """
    if prb_id not in LIVE or PRB.get(prb_id) != payload:
        raise Refused("refused: %s is not a live payload of the table" % prb_id)
    env = dict(os.environ)
    env["ANDROID_SERIAL"] = SERIAL
    start = _put(out, "### %s\n$ %s\n" % (prb_id, payload))
    try:
        status = subprocess.run(
            [ADB, "-s", SERIAL, "shell", payload],
            stdin=subprocess.DEVNULL, stdout=out, stderr=subprocess.STDOUT,
            env=env, timeout=TIMEOUT_S).returncode
    except subprocess.TimeoutExpired:
        status = "timeout"
    except OSError as exc:
        raise SpawnFailed("adb could not be started") from exc
    end = out.seek(0, os.SEEK_END)
    out.seek(start)
    text = out.read(end - start).decode("utf-8", errors="replace")
    if status == "timeout":
        _put(out, "# timeout: %d s\n" % TIMEOUT_S)
    else:
        _put(out, "# exit: %d\n" % status)
    return status, text


def _spawn_guard(*args, **kwargs):
    raise RuntimeError("subprocess.run called during self-test")


def _now():
    return datetime.datetime.now(datetime.timezone.utc).strftime(TIMESTAMP_FORMAT)


def _header(group, taken):
    return ("# ishtar Faz10.1 probe transcript\n"
            "# group   : %s\n"
            "# taken   : %s\n"
            "# serial  : %s\n"
            "# adb     : platform-tools/adb.exe -s %s shell <PRB>\n"
            % (group, taken, SERIAL, SERIAL))


def preflight():
    """Refuse before any dump exists: a foreign ANDROID_SERIAL, or missing adb."""
    if "ANDROID_SERIAL" in os.environ and os.environ["ANDROID_SERIAL"] != SERIAL:
        print("refused: ANDROID_SERIAL is set to another serial; adb not started")
        return 2
    if not os.path.isfile(ADB):
        print("adb missing: platform-tools/adb.exe not found under the repository root")
        return 3
    return None


def _norm(path):
    """Real, case-folded path for comparisons."""
    return os.path.normcase(os.path.realpath(path))


def _within(path, root):
    """True when path is root or lies under it."""
    real, base = _norm(path), _norm(root)
    try:
        return os.path.commonpath((real, base)) == base
    except ValueError:
        return False


def _delete(path):
    """Delete a dump. A failed delete prints the path only and is reported."""
    try:
        os.remove(path)
    except OSError:
        print("dump NOT deleted: %s" % path)
        return False
    print("dump deleted")
    return True


def _clean_or_delete(path):
    """Scan a closed dump. A hit deletes it and prints counts and lines only."""
    hits = scan(_read_text(path))
    if any(hits.values()):
        print("identity scan: HIT (%s); nothing copied" % report(hits))
        _delete(path)
        return False
    print("dump: %s" % path)
    print("identity scan: PASS (luhn15=0 keyvalue=0 serial=0)")
    return True


def _run_group(out, group, skip_prb3):
    """Run one group's PRB blocks. Returns (exit code, stop reason or None)."""
    if group == "services":
        plan = ("PRB7", "PRB8")
    else:
        plan = ("PRB1", "PRB2", "PRB3", "PRB4", "PRB5", "PRB6")
    segments = {}
    for prb_id in plan:
        if prb_id == "PRB3" and skip_prb3:
            _put(out, "# skip: PRB3 skipped by user decision (AUDIT-FIX-74)\n")
            print("PRB3: skipped by user decision")
            continue
        status, text = run_prb(prb_id, PRB[prb_id], out)
        print("%s: %s" % (prb_id, "timeout" if status == "timeout" else "exit %s" % status))
        if is_transport_error(status, text):
            return 3, None
        if status == "timeout":
            return 5, "timeout"
        segments[prb_id] = text
        if prb_id == "PRB2" and not skip_prb3 and (
                has_foreign_manager("PRB1", segments["PRB1"])
                or has_foreign_manager("PRB2", text)):
            return 4, "other root manager before PRB3 (AUDIT-FIX-74)"
        if prb_id == "PRB4" and not has_root_context(text):
            return 5, "no root context after PRB4"
    return 0, None


def run_live(group, skip_prb3):
    """Run a live group, scan the closed dump, and keep it only on a pass."""
    refusal = preflight()
    if refusal is not None:
        return refusal
    if _within(tempfile.gettempdir(), REPO_ROOT):
        print("refused: the temporary directory is inside the repository; adb not started")
        return 2
    taken = _now()
    fd, path = tempfile.mkstemp(prefix="ishtar-faz101-%s-" % group, suffix=".txt")
    try:
        with os.fdopen(fd, "w+b") as out:
            _put(out, _header(group, taken))
            code, stop = _run_group(out, group, skip_prb3)
            if code != 3 and stop is not None:
                _put(out, "# stop: %s\n" % stop)
                print("stop: %s" % stop)
        if code == 3:
            print("adb transport error; nothing copied")
            _delete(path)
            return 3
        if not _clean_or_delete(path):
            return 1
        return code
    except BaseException as exc:
        if isinstance(exc, Refused):
            print(exc)
            _delete(path)
            return 2
        if isinstance(exc, SpawnFailed):
            print(exc)
            _delete(path)
            return 3
        _delete(path)
        raise


# --- Assembly (F10.1-08) -----------------------------------------------------

def _taken(text):
    m = TAKEN_RE.search(text)
    if not m:
        return None
    try:
        return datetime.datetime.strptime(m.group(1), TIMESTAMP_FORMAT)
    except ValueError:
        return None


def _body(text):
    """The transcript from its first PRB block on, with LF line endings."""
    lines = text.replace("\r\n", "\n").splitlines(keepends=True)
    for i, line in enumerate(lines):
        if line.startswith("### "):
            return "".join(lines[i:])
    return ""


def _pair_refusal(manager_path, services_path, tmp_root):
    """Why two dumps may not be assembled, or None. Reads, writes and deletes nothing."""
    paths = {"manager": _norm(manager_path), "services": _norm(services_path)}
    if paths["manager"] == paths["services"]:
        return "refused: the two paths are the same file"
    tmp = _norm(tmp_root)
    for group, path in paths.items():
        if not os.path.isfile(path):
            return "refused: the %s path is not an existing file" % group
        if os.path.dirname(path) != tmp or _within(path, REPO_ROOT):
            return "refused: the %s dump is not directly in the temporary directory" % group
        name = os.path.basename(path)
        if not (name.startswith(ASSEMBLE_PREFIX[group]) and name.endswith(".txt")):
            return "refused: the %s dump has the wrong name" % group
    return None


def _header_ok(group, text):
    """True when the dump's group and serial lines match its position and the pinned serial."""
    g = GROUP_RE.search(text)
    s = SERIAL_LINE_RE.search(text)
    return bool(g and s and g.group(1) == group and s.group(1) == SERIAL)


def assemble(manager_path, services_path):
    """Write one new snapshot from two passing dumps, then delete both."""
    refusal = _pair_refusal(manager_path, services_path, tempfile.gettempdir())
    if refusal is not None:
        print(refusal)
        return 2
    try:
        texts = [_read_text(p) for p in (manager_path, services_path)]
    except OSError:
        print("cannot read a dump")
        return 2
    hits = [scan(t) for t in texts]
    if any(any(h.values()) for h in hits):
        for path, h in zip((manager_path, services_path), hits):
            print("%s: identity scan HIT (%s)" % (path, report(h)))
        _delete(manager_path)
        _delete(services_path)
        print("nothing written")
        return 1
    for group, text in zip(("manager", "services"), texts):
        if not _header_ok(group, text):
            print("refused: the %s dump header does not match its position" % group)
            return 2
    if glob.glob(os.path.join(SNAPSHOT_DIR, SNAPSHOT_GLOB)):
        print("refused: a Faz10.1 probe snapshot already exists")
        return 2
    taken = [_taken(t) for t in texts]
    if None in taken:
        print("refused: a dump has no readable taken line")
        return 2
    manager_taken, services_taken = taken
    name = services_taken.strftime("%Y%m%d-%H%M") + "__Faz10.1__probe.txt"
    content = (SNAPSHOT_HEADER % (manager_taken.strftime(TIMESTAMP_FORMAT),
                                  services_taken.strftime(TIMESTAMP_FORMAT))
               + _body(texts[0]) + _body(texts[1]))
    path = os.path.join(SNAPSHOT_DIR, name)
    try:
        with open(path, "x", encoding="utf-8", newline="\n") as f:
            f.write(content)
    except FileExistsError:
        print("refused: snapshot already exists")
        return 2
    _delete(manager_path)
    _delete(services_path)
    print("snapshot: %s" % os.path.relpath(path, REPO_ROOT))
    return 0


# --- Scan-only mode (AUDIT-FIX-86) ------------------------------------------

def scan_files(paths):
    """Identity-scan files without adb. 1 on a hit, else 2 on an unreadable path, else 0."""
    hit = False
    unreadable = False
    for path in paths:
        try:
            hits = scan(_read_text(path))
        except OSError:
            print("unreadable: %s" % path)
            unreadable = True
            continue
        print("%s: %s" % (path, report(hits)))
        hit = hit or any(hits.values())
    if hit:
        return 1
    return 2 if unreadable else 0


# --- Self-test (F10.1-02) ----------------------------------------------------

def _luhn_run(body):
    """body plus the one check digit that passes Luhn, built at run time."""
    return next(body + d for d in "0123456789" if luhn_ok(body + d))


def _bad_run(body):
    """body plus a check digit that fails Luhn, built at run time."""
    return next(body + d for d in "0123456789" if not luhn_ok(body + d))


def _write_fixture(directory, name, lines):
    path = os.path.join(directory, name)
    with open(path, "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(lines) + "\n")
    return path


def _refused(prb_id, payload):
    try:
        run_prb(prb_id, payload, io.BytesIO())
    except Refused:
        return True
    except Exception:
        return False
    return False


LUHN_BODY = "86402468013579"


def self_test():
    """Host checks only: no adb and no device; subprocess.run is guarded throughout."""
    if _within(tempfile.gettempdir(), REPO_ROOT):
        print("refused: the temporary directory is inside the repository; self-test not run")
        return 2
    checks = []
    values = []
    buf = io.StringIO()
    real_run = subprocess.run
    subprocess.run = _spawn_guard
    try:
        with contextlib.redirect_stdout(buf), tempfile.TemporaryDirectory() as tmp:
            def check(name, ok):
                checks.append((name, bool(ok)))

            run_ok = _luhn_run(LUHN_BODY)
            run_bad = _bad_run(LUHN_BODY)
            fx_value = "fx-value"
            fx_serial = "fx-serial"
            values.extend((run_ok, run_bad, fx_value, fx_serial))

            digest = hashlib.sha256("\n".join(PRB[k] for k in ORDER).encode("utf-8")).hexdigest()
            check(("PRB_SHA256 %s matches the ten payloads" % digest) if digest == PRB_SHA256
                  else ("PRB_SHA256 computed %s does not match expected %s" % (digest, PRB_SHA256)),
                  digest == PRB_SHA256)
            check("refused before adb: PRB11", _refused("PRB11", "id"))
            check("refused before adb: PRB9 is data only", _refused("PRB9", PRB["PRB9"]))
            check("refused before adb: PRB10 is data only", _refused("PRB10", PRB["PRB10"]))
            check("refused before adb: off-table payload", _refused("PRB1", PRB["PRB1"] + " ; id"))

            cases = (
                ("luhn15", ["# header", "probe " + run_ok + " end"], [2]),
                ("keyvalue", ["# header",
                              KEY_SNO + "=" + fx_value,
                              "[" + KEY_IMEI0 + "]: [" + fx_value + "]",
                              KEY_IMEI1 + ": " + fx_value], [2, 3, 4]),
                ("serial", ["# header",
                            SERIAL_KEY + "=" + fx_serial,
                            "[" + SERIAL_BOOT_KEY + "]: [" + REDACTED + "]"], [2]),
            )
            for cls, lines, expected in cases:
                path = _write_fixture(tmp, cls + ".txt", lines)
                hits = scan(_read_text(path))
                check("class %s: hit on lines %s only" % (cls, expected),
                      hits[cls] == expected and not any(
                          hits[o] for o in CLASSES if o != cls))
                check("class %s: --scan-file exits 1" % cls,
                      main(["--scan-file", path]) == 1)

            clean = _write_fixture(tmp, "clean.txt", [
                "# header",
                SERIAL_KEY + "=" + SERIAL,
                "[" + KEY_SNO + "]: [" + REDACTED + "]",
                KEY_SNO,
                KEY_IMEI0 + ":",
                "[" + SERIAL_BOOT_KEY + "]: []",
                run_bad,
            ])
            check("clean fixture: no hit", not any(scan(_read_text(clean)).values()))
            check("clean fixture: --scan-file exits 0", main(["--scan-file", clean]) == 0)

            unread = _write_fixture(tmp, "hit-and-missing.txt", ["probe " + run_ok])
            check("scan-file: a hit plus a missing path exits 1",
                  main(["--scan-file", unread, os.path.join(tmp, "missing.txt")]) == 1)

            planted = _write_fixture(tmp, "planted.txt", ["probe " + run_ok])
            check("planted hit dump is deleted",
                  not _clean_or_delete(planted) and not os.path.exists(planted))

            check("transport: exit 127 'su: not found' is not a transport error",
                  not is_transport_error(127, "sh: su: not found\n"))
            check("transport: device not found is a transport error",
                  is_transport_error(1, "error: device 'dc27e5d0' not found\n"))
            check("PRB2: header lines and own component pass",
                  not has_foreign_manager(
                      "PRB2", "3 activities found:\ncom.sukisu.ultra/.ui.webui.WebUIActivity\n"))
            check("PRB2: foreign component stops",
                  has_foreign_manager("PRB2", "1 activities found:\ncom.example.root/.Main\n"))
            check("PRB1: overlay and own manager pass",
                  not has_foreign_manager(
                      "PRB1", "package:com.xiaomi.android.overlay.ishtar versionCode:1\n"
                              "package:com.sukisu.ultra versionCode:2\n"))
            check("PRB1: foreign manager package stops",
                  has_foreign_manager("PRB1", "package:io.github.rifsxd.ksunext versionCode:3\n"))

            man = _write_fixture(tmp, "ishtar-faz101-manager-t.txt", ["# header"])
            svc = _write_fixture(tmp, "ishtar-faz101-services-t.txt", ["# header"])
            snap = os.path.join(SNAPSHOT_DIR,
                                "20261113-1821__IMPL96__hyperos4-smoke-baseline.txt")
            check("pair: a valid pair passes", _pair_refusal(man, svc, tmp) is None)
            check("pair: a path outside the root is refused",
                  os.path.isfile(snap) and _pair_refusal(snap, svc, tmp) is not None)
            check("pair: swapped prefixes are refused",
                  _pair_refusal(svc, man, tmp) is not None)
            check("pair: the same path twice is refused",
                  _pair_refusal(man, man, tmp) is not None)
            check("pair: the checks delete nothing",
                  all(os.path.isfile(p) for p in (man, svc, snap)))

            captured = buf.getvalue()
            check("captured output holds no fixture value",
                  not any(v in captured for v in values))
    finally:
        subprocess.run = real_run

    for name, ok in checks:
        print("%s  %s" % ("PASS" if ok else "FAIL", name))
    passed = all(ok for _, ok in checks)
    print("SELF-TEST: %s" % ("PASS" if passed else "FAIL"))
    return 0 if passed else 1


# --- Entry point -------------------------------------------------------------

def main(argv=None):
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    mode = ap.add_mutually_exclusive_group(required=True)
    mode.add_argument("--live", choices=("manager", "services"),
                      help="run a read-only PRB group on dc27e5d0")
    mode.add_argument("--assemble", nargs=2, metavar=("MANAGER", "SERVICES"),
                      help="assemble two passing dumps into one snapshot")
    mode.add_argument("--scan-file", nargs="+", metavar="PATH",
                      help="identity-scan files without adb")
    mode.add_argument("--self-test", action="store_true",
                      help="run the host checks")
    ap.add_argument("--skip-prb3", action="store_true",
                    help="manager group: skip PRB3 by user decision")
    args = ap.parse_args(argv)
    if args.skip_prb3 and args.live != "manager":
        ap.error("--skip-prb3 applies to --live manager only")
    if args.live:
        return run_live(args.live, args.skip_prb3)
    if args.assemble:
        return assemble(*args.assemble)
    if args.scan_file:
        return scan_files(args.scan_file)
    return self_test()


if __name__ == "__main__":
    sys.exit(main())
