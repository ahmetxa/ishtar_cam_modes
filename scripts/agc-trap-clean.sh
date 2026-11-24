#!/usr/bin/env bash
# HyperOS 4 trap-line cleanup for one device.
# --fixture builds a synthetic file under the host temp directory and returns
# before any adb call. The live path is for a later session.
# Comparison owner is u0_a478. Comparison label categories are
# c222, c257, c512 and c768. Mode is the runtime ls -lZ reading.
# Size guard: filtered output must be non-empty and no larger than the source.
# There is no eight-byte size window.

set -euo pipefail
export LC_ALL=C

ROOT=$(cd "$(dirname "$0")/.." && pwd)
SERIAL_EXPECTED=dc27e5d0
CMP_OWNER=u0_a478
LIVE=/data/data/org.codeaurora.snapcam/shared_prefs/org.codeaurora.snapcam_preferences.xml
DEV_BACKUP=/data/local/tmp/faz103-agc-backup.xml
DEV_FILTERED=/data/local/tmp/faz103-agc-filtered.xml
DEV_SCRIPT=/data/local/tmp/faz103-agc-write.sh
PKG=org.codeaurora.snapcam
FAILS=0

die() {
  printf '%s\n' "$*" >&2
  exit 1
}

file_md5() {
  local line
  line=$(md5sum -- "$1")
  printf '%s\n' "${line%% *}"
}

file_len() {
  local n
  n=$(wc -c < "$1" | tr -d '[:space:]')
  printf '%s\n' "$n"
}

is_protected_line() {
  case "$1" in
    *pref_camera_picturesize_back_key*|*pref_48m_key*|*pref_camera_resolution*)
      return 0
      ;;
  esac
  return 1
}

is_trap_mention() {
  local re='name="(pref_raw_key|pref_fix_resolution_key)'
  [[ "$1" =~ $re ]]
}

is_exact_trap_line() {
  local line="$1"
  local name_re='name="(pref_raw_key|pref_fix_resolution_key)(_[0-9])?"'
  local whole_re='^[[:space:]]*<.*>[[:space:]]*$'
  [[ "$line" =~ $name_re ]] || return 1
  [[ "$line" =~ $whole_re ]] || return 1
  case "$line" in
    *'/>'*) return 0 ;;
    *'</'*) return 0 ;;
  esac
  return 1
}

ends_with_newline() {
  local marker
  marker=$(tail -c 1 "$1"; printf x)
  [[ "$marker" == $'\n'x ]]
}

write_lines() {
  local dest="$1" no_nl="$2" line n i
  shift 2
  n=$#
  i=0
  : > "$dest"
  for line in "$@"; do
    i=$((i + 1))
    if [[ "$i" -eq "$n" && "$no_nl" -eq 1 ]]; then
      printf '%s' "$line" >> "$dest"
    else
      printf '%s\n' "$line" >> "$dest"
    fi
  done
}

marker_blob() {
  local f="$1" line trimmed xml="" open="" close=""
  while IFS= read -r line || [[ -n "$line" ]]; do
    trimmed=${line#"${line%%[![:space:]]*}"}
    case "$trimmed" in
      '<?xml'*) xml+="${line}"$'\n' ;;
    esac
    case "$line" in
      *'</map>'*) close+="${line}"$'\n' ;;
      *'<map>'*) open+="${line}"$'\n' ;;
    esac
  done < "$f"
  printf 'XML\n%sOPEN\n%sCLOSE\n%s' "$xml" "$open" "$close"
}

protected_blob() {
  local f="$1" line blob=""
  while IFS= read -r line || [[ -n "$line" ]]; do
    if is_protected_line "$line"; then
      blob+="${line}"$'\n'
    fi
  done < "$f"
  printf '%s' "$blob"
}

only_trap_lines_removed() {
  local -a ol=() cl=()
  local i=0 j=0 ni nj
  mapfile -t ol < "$1" || true
  mapfile -t cl < "$2" || true
  ni=${#ol[@]}
  nj=${#cl[@]}
  while [[ "$i" -lt "$ni" && "$j" -lt "$nj" ]]; do
    if [[ "${ol[$i]}" == "${cl[$j]}" ]]; then
      i=$((i + 1))
      j=$((j + 1))
      continue
    fi
    if is_protected_line "${ol[$i]}" || ! is_exact_trap_line "${ol[$i]}"; then
      return 1
    fi
    i=$((i + 1))
  done
  if [[ "$j" -ne "$nj" ]]; then
    return 1
  fi
  while [[ "$i" -lt "$ni" ]]; do
    if is_protected_line "${ol[$i]}" || ! is_exact_trap_line "${ol[$i]}"; then
      return 1
    fi
    i=$((i + 1))
  done
  return 0
}

assess_filter() {
  local orig="$1" cand="$2" os cs
  if [[ ! -f "$cand" || ! -s "$cand" ]]; then
    printf '%s\n' empty
    return 1
  fi
  os=$(file_len "$orig")
  cs=$(file_len "$cand")
  if [[ "$cs" -gt "$os" ]]; then
    printf '%s\n' larger
    return 1
  fi
  if [[ "$(marker_blob "$orig")" != "$(marker_blob "$cand")" ]]; then
    printf '%s\n' broken-map
    return 1
  fi
  if [[ "$(protected_blob "$orig")" != "$(protected_blob "$cand")" ]]; then
    printf '%s\n' picture-size
    return 1
  fi
  if ! only_trap_lines_removed "$orig" "$cand"; then
    printf '%s\n' non-trap
    return 1
  fi
  printf '%s\n' ok
  return 0
}

produce_filter() {
  local src="$1" dst="$2" line no_nl=0 open=0 lt gt tmp verdict
  local -a lines=() out=()
  local i n
  if [[ ! -s "$src" ]]; then
    printf '%s\n' empty
    return 1
  fi
  if ends_with_newline "$src"; then
    no_nl=0
  else
    no_nl=1
  fi
  while IFS= read -r line || [[ -n "$line" ]]; do
    lines+=("$line")
  done < "$src"
  n=${#lines[@]}
  for ((i = 0; i < n; i++)); do
    line=${lines[$i]}
    if is_trap_mention "$line"; then
      if [[ "$open" -gt 0 ]] || ! is_exact_trap_line "$line"; then
        printf '%s\n' multiline
        return 1
      fi
      if is_protected_line "$line"; then
        printf '%s\n' picture-size
        return 1
      fi
      continue
    fi
    out+=("$line")
    tmp=${line//</}
    lt=$((${#line} - ${#tmp}))
    tmp=${line//>/}
    gt=$((${#line} - ${#tmp}))
    open=$((open + lt - gt))
    if [[ "$open" -lt 0 ]]; then
      open=0
    fi
  done
  if [[ "$open" -ne 0 ]]; then
    printf '%s\n' multiline
    return 1
  fi
  if [[ ${#out[@]} -eq 0 ]]; then
    printf '%s\n' empty
    return 1
  fi
  write_lines "$dst" "$no_nl" "${out[@]}"
  verdict=$(assess_filter "$src" "$dst" || true)
  if [[ "$verdict" != ok ]]; then
    rm -f "$dst"
    printf '%s\n' "$verdict"
    return 1
  fi
  printf '%s\n' ok
}

resolve_host_temp() {
  local raw base canon root_canon drive rest
  raw="${TEMP:-${TMP:-${TMPDIR:-/tmp}}}"
  if [[ "$raw" =~ ^[A-Za-z]:[\\/].* ]]; then
    if command -v cygpath >/dev/null 2>&1; then
      base=$(cygpath -u "$raw")
    else
      drive=${raw:0:1}
      drive=$(printf '%s' "$drive" | tr '[:upper:]' '[:lower:]')
      rest=${raw:2}
      rest=${rest//\\//}
      base="/${drive}${rest}"
    fi
  else
    base=$raw
  fi
  base=${base%/}
  if [[ -z "$base" || ! -d "$base" ]]; then
    die "refusing: temp directory is not usable"
  fi
  canon=$(cd "$base" && pwd)
  root_canon=$(cd "$ROOT" && pwd)
  case "$canon/" in
    "$root_canon/"*)
      die "refusing: temp directory is inside the repository"
      ;;
  esac
  printf '%s\n' "$canon"
}

outside_repo() {
  local dir canon root_canon
  dir=$1
  canon=$(cd "$dir" && pwd)
  root_canon=$(cd "$ROOT" && pwd)
  case "$canon/" in
    "$root_canon/"*) return 1 ;;
  esac
  return 0
}

write_synth() {
  local dest=$1
  cat > "$dest" <<'EOF'
<?xml version='1.0' encoding='utf-8' standalone='yes' ?>
<map>
    <int name="pref_raw_key" value="TRAP" />
    <int name="pref_raw_key_1" value="TRAP" />
    <int name="pref_fix_resolution_key" value="TRAP" />
    <int name="pref_fix_resolution_key_2" value="TRAP" />
    <string name="pref_camera_picturesize_back_key">KEEP</string>
    <string name="pref_48m_key">KEEP</string>
    <string name="pref_camera_resolution">KEEP</string>
    <string name="pref_keep_note">KEEP</string>
</map>
EOF
}

copy_bad_candidate() {
  local src=$1 dest=$2 mode=$3 line prefix
  : > "$dest"
  while IFS= read -r line || [[ -n "$line" ]]; do
    case "$mode" in
      nontrap)
        case "$line" in
          *pref_keep_note*) continue ;;
        esac
        printf '%s\n' "$line"
        ;;
      picturesize)
        case "$line" in
          *pref_camera_picturesize_back_key*)
            printf '%s\n' "${line//KEEP/EDIT}"
            ;;
          *)
            printf '%s\n' "$line"
            ;;
        esac
        ;;
      broken)
        case "$line" in
          *'</map>'*)
            prefix=${line%</map>*}
            printf '%s\n' "${prefix}</maX>"
            ;;
          *)
            printf '%s\n' "$line"
            ;;
        esac
        ;;
      *)
        die "refusing: unknown fixture candidate"
        ;;
    esac
  done < "$src" > "$dest"
}

show_refusal() {
  local name=$1 orig=$2 cand=$3 stand=$4 backup=$5 expect=$6
  local before after got bm
  before=$(file_md5 "$stand")
  got=$(assess_filter "$orig" "$cand" || true)
  after=$(file_md5 "$stand")
  bm=$(file_md5 "$backup")
  if [[ "$got" == "$expect" && "$before" == "$after" && "$after" == "$bm" ]]; then
    printf 'RESULT %s REFUSED digest-unchanged\n' "$name"
    return 0
  fi
  printf 'RESULT %s FAIL\n' "$name"
  FAILS=1
  return 0
}

run_fixture() {
  local base work orig stand backup filtered reason
  local sm bm sl bl fm fl short_n text
  base=$(resolve_host_temp)
  work=$(mktemp -d "$base/faz103-agc-fixture.XXXXXX")
  if ! outside_repo "$work"; then
    die "refusing: fixture directory is inside the repository"
  fi
  orig=$work/original.xml
  stand=$work/stand-in.xml
  backup=$work/backup.xml
  write_synth "$orig"
  cp "$orig" "$stand"
  cp "$orig" "$backup"
  : > "$work/empty.xml"
  copy_bad_candidate "$orig" "$work/nontrap.xml" nontrap
  copy_bad_candidate "$orig" "$work/picturesize.xml" picturesize
  copy_bad_candidate "$orig" "$work/broken.xml" broken
  show_refusal empty-filter "$orig" "$work/empty.xml" "$stand" "$backup" empty
  show_refusal non-trap-deletion "$orig" "$work/nontrap.xml" "$stand" "$backup" non-trap
  show_refusal picture-size-edit "$orig" "$work/picturesize.xml" "$stand" "$backup" picture-size
  show_refusal broken-map "$orig" "$work/broken.xml" "$stand" "$backup" broken-map

  filtered=$work/filtered-short.xml
  reason=$(produce_filter "$orig" "$filtered" || true)
  sm=$(file_md5 "$stand")
  bm=$(file_md5 "$backup")
  if [[ "$reason" != ok || "$sm" != "$bm" ]]; then
    printf 'RESULT short-write FAIL\n'
    FAILS=1
  else
    fl=$(file_len "$filtered")
    short_n=$((fl / 2))
    if [[ "$short_n" -lt 1 ]]; then
      printf 'RESULT short-write FAIL\n'
      FAILS=1
    else
      head -c "$short_n" "$filtered" > "$stand"
      sm=$(file_md5 "$stand")
      sl=$(file_len "$stand")
      bl=$(file_len "$backup")
      if [[ "$sm" == "$bm" || "$sl" == "$bl" || "$sl" -ge "$fl" ]]; then
        printf 'RESULT short-write FAIL\n'
        FAILS=1
      else
        cat "$backup" > "$stand"
        sm=$(file_md5 "$stand")
        sl=$(file_len "$stand")
        if [[ "$sm" == "$bm" && "$sl" == "$bl" ]]; then
          printf 'RESULT short-write RESTORED md5-length-match\n'
        else
          printf 'RESULT short-write FAIL\n'
          FAILS=1
        fi
      fi
    fi
  fi

  filtered=$work/filtered-good.xml
  reason=$(produce_filter "$orig" "$filtered" || true)
  if [[ "$reason" != ok ]]; then
    printf 'RESULT trap-line-only FAIL\n'
    FAILS=1
  else
    text=$(cat "$filtered")
    fm=$(file_md5 "$filtered")
    fl=$(file_len "$filtered")
    bm=$(file_md5 "$backup")
    bl=$(file_len "$backup")
    if [[ "$fm" == "$bm" || "$fl" -ge "$bl" ]]; then
      printf 'RESULT trap-line-only FAIL\n'
      FAILS=1
    elif [[ "$text" == *'name="pref_raw_key"'* || "$text" == *'name="pref_fix_resolution_key"'* ]]; then
      printf 'RESULT trap-line-only FAIL\n'
      FAILS=1
    elif [[ "$text" != *pref_camera_picturesize_back_key* || "$text" != *pref_48m_key* ]]; then
      printf 'RESULT trap-line-only FAIL\n'
      FAILS=1
    elif [[ "$text" != *pref_camera_resolution* || "$text" != *pref_keep_note* || "$text" != *'</map>'* ]]; then
      printf 'RESULT trap-line-only FAIL\n'
      FAILS=1
    else
      cat "$filtered" > "$stand"
      sm=$(file_md5 "$stand")
      sl=$(file_len "$stand")
      if [[ "$sm" == "$fm" && "$sl" == "$fl" && "$sm" != "$bm" ]]; then
        printf 'RESULT trap-line-only WRITTEN stands\n'
      else
        printf 'RESULT trap-line-only FAIL\n'
        FAILS=1
      fi
    fi
  fi

  rm -rf "$work" || true
  if [[ "$FAILS" -ne 0 ]]; then
    exit 1
  fi
  exit 0
}

label_has_categories() {
  local label=$1 padded cat
  padded=",${label//:/,},"
  for cat in c222 c257 c512 c768; do
    case "$padded" in
      *",${cat},"*) ;;
      *) return 1 ;;
    esac
  done
  return 0
}

parse_ls_text() {
  local text=$1 line tok
  local -a f=()
  REF_MODE=""
  REF_OWNER=""
  REF_LABEL=""
  while IFS= read -r line || [[ -n "$line" ]]; do
    case "$line" in
      *org.codeaurora.snapcam_preferences.xml*)
        read -r -a f <<< "$line"
        REF_MODE=${f[0]:-}
        REF_OWNER=${f[2]:-}
        for tok in "${f[@]}"; do
          case "$tok" in
            u:*) REF_LABEL=$tok ;;
          esac
        done
        ;;
    esac
  done <<< "$text"
}

to_windows_path() {
  if command -v cygpath >/dev/null 2>&1; then
    cygpath -w "$1"
    return 0
  fi
  die "refusing: cygpath is required to pass a host path to adb"
}

adb_su_out() {
  local payload=$1
  MSYS_NO_PATHCONV=1 "$ADB" -s "$SERIAL_EXPECTED" shell "su -c '$payload'" | tr -d '\r' || true
}

adb_su_ok() {
  local payload=$1
  MSYS_NO_PATHCONV=1 "$ADB" -s "$SERIAL_EXPECTED" shell "su -c '$payload'"
}

dev_md5() {
  local out first
  out=$(adb_su_out "md5sum $1")
  first=${out%%$'\n'*}
  printf '%s\n' "${first%% *}"
}

dev_len() {
  local out
  out=$(adb_su_out "wc -c < $1")
  out=${out//[[:space:]]/}
  printf '%s\n' "$out"
}

leave_backup() {
  printf '%s\n' "$*" >&2
  printf '%s\n' "device backup left at $DEV_BACKUP" >&2
  exit 1
}

write_device_script() {
  local dest=$1 mode=$2 owner=$3 label=$4 exp_md5=$5 exp_len=$6 body
  body=$(cat <<'EOF'
#!/system/bin/sh
P=/data/data/org.codeaurora.snapcam/shared_prefs/org.codeaurora.snapcam_preferences.xml
B=/data/local/tmp/faz103-agc-backup.xml
F=/data/local/tmp/faz103-agc-filtered.xml
EXP_MODE='__EXP_MODE__'
EXP_OWNER='__EXP_OWNER__'
EXP_LABEL='__EXP_LABEL__'
EXP_MD5='__EXP_MD5__'
EXP_LEN='__EXP_LEN__'

md5_of() {
  md5sum "$1" | cut -d ' ' -f 1
}
len_of() {
  wc -c < "$1" | tr -d '[:space:]'
}
attrs_of() {
  line=$(ls -lZ "$1")
  set -- $line
  GOT_MODE=$1
  GOT_OWNER=$3
  GOT_LABEL=
  for tok in $line; do
    case $tok in
      u:*) GOT_LABEL=$tok ;;
    esac
  done
}
pid_empty() {
  pid=$(pidof org.codeaurora.snapcam 2>/dev/null || true)
  if [ -n "$pid" ]; then
    return 1
  fi
  return 0
}

am force-stop org.codeaurora.snapcam
if ! pid_empty; then
  echo "FAIL pid-before-write"
  exit 2
fi
if [ ! -s "$F" ] || [ ! -s "$B" ]; then
  echo "FAIL missing-filtered-or-backup"
  exit 2
fi
lm=$(md5_of "$P")
bm=$(md5_of "$B")
ll=$(len_of "$P")
bl=$(len_of "$B")
if [ "$lm" != "$bm" ] || [ "$ll" != "$bl" ]; then
  echo "FAIL drift-no-write-no-restore"
  exit 3
fi
fm=$(md5_of "$F")
fl=$(len_of "$F")
if [ "$fm" != "$EXP_MD5" ] || [ "$fl" != "$EXP_LEN" ]; then
  echo "FAIL filtered-md5-before-write"
  exit 3
fi

cat "$F" > "$P"
wm=$(md5_of "$P")
wl=$(len_of "$P")
attrs_of "$P"
content_ok=0
attr_ok=0
if [ "$wm" = "$EXP_MD5" ] && [ "$wl" = "$EXP_LEN" ]; then
  content_ok=1
fi
if [ "$GOT_MODE" = "$EXP_MODE" ] && [ "$GOT_OWNER" = "$EXP_OWNER" ] && [ "$GOT_LABEL" = "$EXP_LABEL" ]; then
  attr_ok=1
fi

restore_ok() {
  cat "$B" > "$P"
  rm=$(md5_of "$P")
  rl=$(len_of "$P")
  attrs_of "$P"
  if [ "$rm" != "$bm" ] || [ "$rl" != "$bl" ]; then
    return 1
  fi
  if [ "$GOT_MODE" != "$EXP_MODE" ] || [ "$GOT_OWNER" != "$EXP_OWNER" ] || [ "$GOT_LABEL" != "$EXP_LABEL" ]; then
    return 1
  fi
  if ! pid_empty; then
    return 1
  fi
  return 0
}

if [ "$content_ok" -ne 1 ] || [ "$attr_ok" -ne 1 ]; then
  if restore_ok; then
    echo "OK restored"
    exit 0
  fi
  echo "FAIL restore-unverified"
  echo "BACKUP $B"
  exit 5
fi
if ! pid_empty; then
  if restore_ok; then
    echo "OK restored"
    exit 0
  fi
  echo "FAIL restore-unverified"
  echo "BACKUP $B"
  exit 5
fi
echo "OK wrote"
echo "ATTR $GOT_MODE $GOT_OWNER $GOT_LABEL"
exit 0
EOF
)
  body=${body//__EXP_MODE__/$mode}
  body=${body//__EXP_OWNER__/$owner}
  body=${body//__EXP_LABEL__/$label}
  body=${body//__EXP_MD5__/$exp_md5}
  body=${body//__EXP_LEN__/$exp_len}
  printf '%s\n' "$body" > "$dest"
}

confirm_live() {
  local expect_md5=$1 expect_len=$2 lm ll text
  lm=$(dev_md5 "$LIVE")
  ll=$(dev_len "$LIVE")
  if [[ "$lm" != "$expect_md5" || "$ll" != "$expect_len" ]]; then
    return 1
  fi
  text=$(adb_su_out "ls -lZ $LIVE")
  parse_ls_text "$text"
  if [[ "$REF_MODE" != "$EXP_MODE" || "$REF_OWNER" != "$EXP_OWNER" || "$REF_LABEL" != "$EXP_LABEL" ]]; then
    return 1
  fi
  if [[ -n "$(adb_su_out "pidof $PKG" | tr -d '[:space:]')" ]]; then
    return 1
  fi
  return 0
}

clear_device_tmp() {
  adb_su_ok "rm -f $DEV_BACKUP $DEV_FILTERED $DEV_SCRIPT"
}

run_live() {
  local sn base host_dir host_backup host_filtered host_script
  local live_md5 live_len bak_md5 bak_len host_md5 host_len
  local reason filt_md5 filt_len dev_filt_md5 win out rc
  local saved_mode saved_owner saved_label
  if [[ "${ANDROID_SERIAL+set}" == set && "$ANDROID_SERIAL" != "$SERIAL_EXPECTED" ]]; then
    die "refusing: ANDROID_SERIAL is not dc27e5d0"
  fi
  ADB=$ROOT/platform-tools/adb.exe
  if [[ ! -f "$ADB" ]]; then
    die "refusing: platform-tools adb is missing"
  fi
  sn=$(MSYS_NO_PATHCONV=1 "$ADB" -s "$SERIAL_EXPECTED" get-serialno | tr -d '[:space:]')
  if [[ "$sn" != "$SERIAL_EXPECTED" ]]; then
    die "refusing: get-serialno did not print dc27e5d0"
  fi
  export ANDROID_SERIAL=$SERIAL_EXPECTED
  printf '%s\n' "serial-ok"
  adb_su_ok "am force-stop $PKG" || die "refusing: force-stop failed before backup"
  if [[ -n "$(adb_su_out "pidof $PKG" | tr -d '[:space:]')" ]]; then
    die "refusing: process still present before backup"
  fi
  printf '%s\n' "pidof-backup-empty"
  parse_ls_text "$(adb_su_out "ls -lZ $LIVE")"
  case "$REF_MODE" in
    -*) ;;
    *) die "refusing: mode was not read" ;;
  esac
  if [[ "$REF_OWNER" != "$CMP_OWNER" ]]; then
    die "refusing: owner is not the comparison owner"
  fi
  if ! label_has_categories "$REF_LABEL"; then
    die "refusing: label is missing comparison categories"
  fi
  saved_mode=$REF_MODE
  saved_owner=$REF_OWNER
  saved_label=$REF_LABEL
  EXP_MODE=$saved_mode
  EXP_OWNER=$saved_owner
  EXP_LABEL=$saved_label
  printf '%s\n' "attributes-ok mode=$saved_mode owner=$saved_owner"
  adb_su_ok "cp $LIVE $DEV_BACKUP" || die "refusing: device backup copy failed"
  live_md5=$(dev_md5 "$LIVE")
  live_len=$(dev_len "$LIVE")
  bak_md5=$(dev_md5 "$DEV_BACKUP")
  bak_len=$(dev_len "$DEV_BACKUP")
  if [[ "$live_md5" != "$bak_md5" || "$live_len" != "$bak_len" ]]; then
    leave_backup "refusing: device backup does not match the live file"
  fi
  base=$(resolve_host_temp)
  host_dir=$base/faz103-agc
  mkdir -p "$host_dir"
  if ! outside_repo "$host_dir"; then
    leave_backup "refusing: host backup directory is inside the repository"
  fi
  host_backup=$host_dir/faz103-agc-backup.xml
  host_filtered=$host_dir/faz103-agc-filtered.xml
  host_script=$host_dir/faz103-agc-write.sh
  win=$(to_windows_path "$host_backup")
  MSYS_NO_PATHCONV=1 "$ADB" -s "$SERIAL_EXPECTED" pull "$DEV_BACKUP" "$win" \
    || leave_backup "refusing: host backup pull failed"
  host_md5=$(file_md5 "$host_backup")
  host_len=$(file_len "$host_backup")
  if [[ "$host_md5" != "$live_md5" || "$host_len" != "$live_len" ]]; then
    leave_backup "refusing: host backup does not match the live file"
  fi
  printf '%s\n' "backup-match bytes=$live_len"
  reason=$(produce_filter "$host_backup" "$host_filtered" || true)
  if [[ "$reason" != ok ]]; then
    leave_backup "refusing: host filter returned $reason"
  fi
  filt_md5=$(file_md5 "$host_filtered")
  filt_len=$(file_len "$host_filtered")
  case "$filt_md5" in
    [0-9a-f][0-9a-f][0-9a-f][0-9a-f][0-9a-f][0-9a-f][0-9a-f][0-9a-f][0-9a-f][0-9a-f][0-9a-f][0-9a-f][0-9a-f][0-9a-f][0-9a-f][0-9a-f][0-9a-f][0-9a-f][0-9a-f][0-9a-f][0-9a-f][0-9a-f][0-9a-f][0-9a-f][0-9a-f][0-9a-f][0-9a-f][0-9a-f][0-9a-f][0-9a-f][0-9a-f][0-9a-f]) ;;
    *) leave_backup "refusing: filtered digest is not usable" ;;
  esac
  case "$filt_len" in
    ''|*[!0-9]*) leave_backup "refusing: filtered length is not usable" ;;
  esac
  case "${saved_mode}${saved_owner}${saved_label}${filt_md5}${filt_len}" in
    *\'*) leave_backup "refusing: attribute token is not usable" ;;
  esac
  printf '%s\n' "filter-ok bytes=$filt_len"
  win=$(to_windows_path "$host_filtered")
  MSYS_NO_PATHCONV=1 "$ADB" -s "$SERIAL_EXPECTED" push "$win" "$DEV_FILTERED" \
    || leave_backup "refusing: filtered push failed"
  dev_filt_md5=$(dev_md5 "$DEV_FILTERED")
  if [[ "$dev_filt_md5" != "$filt_md5" ]]; then
    leave_backup "refusing: device filtered md5 does not match the host"
  fi
  printf '%s\n' "pushed-md5-match"
  write_device_script "$host_script" "$saved_mode" "$saved_owner" "$saved_label" "$filt_md5" "$filt_len"
  win=$(to_windows_path "$host_script")
  MSYS_NO_PATHCONV=1 "$ADB" -s "$SERIAL_EXPECTED" push "$win" "$DEV_SCRIPT" \
    || leave_backup "refusing: write script push failed"
  set +e
  out=$(MSYS_NO_PATHCONV=1 "$ADB" -s "$SERIAL_EXPECTED" shell "su -c 'sh $DEV_SCRIPT'" | tr -d '\r')
  rc=$?
  set -e
  printf '%s\n' "$out"
  case "$out" in
    *"FAIL"*|*"BACKUP "*)
      leave_backup "refusing: write script did not verify an outcome"
      ;;
  esac
  case "$out" in
    *"OK wrote"*)
      if [[ "$rc" -ne 0 ]]; then
        leave_backup "refusing: write script status was not zero"
      fi
      confirm_live "$filt_md5" "$filt_len" \
        || leave_backup "refusing: host confirm failed after write"
      clear_device_tmp
      printf '%s\n' "outcome wrote"
      printf '%s\n' "cleared-tmp"
      ;;
    *"OK restored"*)
      if [[ "$rc" -ne 0 ]]; then
        leave_backup "refusing: restore script status was not zero"
      fi
      confirm_live "$bak_md5" "$bak_len" \
        || leave_backup "refusing: host confirm failed after restore"
      clear_device_tmp
      printf '%s\n' "outcome restored"
      printf '%s\n' "cleared-tmp"
      ;;
    *)
      leave_backup "refusing: no verified write or restore"
      ;;
  esac
}

main() {
  if [[ $# -gt 0 && "$1" == "--fixture" ]]; then
    if [[ $# -ne 1 ]]; then
      die "refusing: --fixture takes no other arguments"
    fi
    run_fixture
  fi
  if [[ $# -ne 0 ]]; then
    die "refusing: unexpected arguments"
  fi
  run_live
}

main "$@"
