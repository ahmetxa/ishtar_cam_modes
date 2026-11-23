# HyperOS 4 adaptation notes

## Measurement run

The snapshot is `snapshots/20261123-1629__Faz10.1__probe.txt`, and the facts below were read from it on 2026-11-23.
The manager group was taken at 2026-11-23T16:30:17Z (snapshot:2).
The services group was taken at 2026-11-23T16:29:41Z (snapshot:3).
The serial named for this run on 2026-11-23 is dc27e5d0 (snapshot:4).
The identity scan result on 2026-11-23 is PASS (snapshot:5).
This note does not record identity-property values. The 2026-11-23 scan line reports only zero counts (snapshot:5).
The 2026-11-23 snapshot has no stop line and no skip line, and PRB1 through PRB8 all ran (snapshot:6-81).
PRB9 and PRB10 did not run on 2026-11-23.
Host adb printed `daemon not running; starting now` inside PRB1 (snapshot:8) and inside PRB7 (snapshot:59) on 2026-11-23, followed by `daemon started successfully` (snapshot:9, snapshot:60).
That 2026-11-23 host daemon text is not a phone service (snapshot:8, snapshot:59).
Section exits on 2026-11-23 are 0 for PRB1 (snapshot:12), PRB2 (snapshot:19), PRB3 (snapshot:27), PRB4 (snapshot:34), PRB7 (snapshot:74) and PRB8 (snapshot:81).
The PRB5 exit 1 on 2026-11-23 (snapshot:49) is `grep -ac` printing 0, not a failed run.
The PRB6 exit 1 on 2026-11-23 (snapshot:56) is the zero KSU-sourced mount count, not a failed run.
The PRB3 line `[writeDump] write ERROR: Broken pipe` on 2026-11-23 (snapshot:25) is device stderr on exit 0, not a stop.

## Root manager and WebUI

On 2026-11-23T16:30:17Z, PRB1 listed `com.sukisu.ultra` versionCode 41150 (snapshot:11).
On 2026-11-23T16:30:17Z, the same list also printed `com.xiaomi.android.overlay.ishtar` versionCode 33 (snapshot:10).
No `com.ishtar.*` package appeared in that 2026-11-23 list (snapshot:7-11).
No other root-manager package appeared in that 2026-11-23 list (snapshot:7-11).
On 2026-11-23T16:30:17Z, PRB2 found one activity for the view action `ksu://webui`: `com.sukisu.ultra/.ui.jeksggvxarxActivity` (snapshot:15-18).
On 2026-11-23T16:30:17Z, PRB3 reported versionCode 41150 and versionName `v4.3.0-r2` (snapshot:22-23).
On 2026-11-23T16:30:17Z, PRB3 reported lastUpdateTime `2026-11-15 16:39:33` (snapshot:24).
On 2026-11-23T16:30:17Z, resolving `com.sukisu.ultra/.ui.webui.WebUIActivity` printed `No activity found` (snapshot:26).

## Root channel

On 2026-11-23T16:30:17Z, `su -v` printed `4.3.0-r2:KernelSU` (snapshot:30).
On 2026-11-23T16:30:17Z, `su -V` printed 41150 (snapshot:31).
On 2026-11-23T16:30:17Z, `ksud -V` printed `ksud 4.3.0-r2 (uapi: 6)` (snapshot:32).
On 2026-11-23T16:30:17Z, `id -Z` printed `u:r:ksu:s0` (snapshot:33).
PRB4 on 2026-11-23 exited 0 with no timeout, and the host did not touch a dialog (snapshot:29-34).

## KernelSU state

On 2026-11-23T16:30:17Z, `/data/adb/ksu` contained `.allowlist`, `.feature_config`, `bin`, `lib`, `log`, `preinit_status` and `temporary-root` (snapshot:38-46).
The allowlist is recorded only as a count. On 2026-11-23T16:30:17Z the count of `com.ishtar.cammodes` was 0 (snapshot:48).
This note does not copy allowlist contents. The count above is the 2026-11-23 record (snapshot:48).
On 2026-11-23T16:30:17Z, `ls` printed `ls: /data/adb/metamodule: No such file or directory` (snapshot:47).
No output line on 2026-11-23 contained `metamodule=` (snapshot:37-48). The command on snapshot:36 is not an output line.
The mount summary on 2026-11-23T16:30:17Z was 16 `data/app`, 1 `system/lib64` and 1 `system/priv-app` (snapshot:52-54).
The KSU-sourced mount count on 2026-11-23T16:30:17Z was 0 (snapshot:55).
That 2026-11-23 summary has no `odm/` line, no `vendor/` line and no ishtar module directory (snapshot:52-54).

## Camera services

Services in this section were taken at 2026-11-23T16:29:41Z.
Running init services on 2026-11-23 were `cameraserver`, `vendor.camera-provider` and `vendor.camera-provider-2-7-ext-uvc` (snapshot:61-63).
The PRB7 rc scan on 2026-11-23 read only `/system/etc/init`, `/vendor/etc/init` and `/odm/etc/init` (snapshot:58).
rc-defined on 2026-11-23: `cameraserver` `/system/bin/cameraserver` (snapshot:64).
rc-defined on 2026-11-23: `vendor.camera-provider` `/odm/bin/hw/vendor.qti.camera.provider-service_64` (snapshot:65).
rc-defined on 2026-11-23: `vendor.camera-provider-2-7-ext` `/vendor/bin/hw/android.hardware.camera.provider@2.7-virtual-camera-service` (snapshot:66).
rc-defined on 2026-11-23: `vendor.camera-provider-2-7-ext-uvc` `/vendor/bin/hw/android.hardware.camera.provider@2.7-external-service` (snapshot:67).
rc-defined on 2026-11-23: `virtual_camera` `/system/bin/virtual_camera` (snapshot:68).
`vendor.camera-provider-2-7-ext` and `virtual_camera` were rc-defined on 2026-11-23 and were not among the running init services (snapshot:61-63, snapshot:66, snapshot:68).
Process label on 2026-11-23: `u:r:hal_camera_default:s0` on `android.hardware.camera.provider@2.7-external-service` (snapshot:69).
Process label on 2026-11-23: `u:r:hal_camera_default:s0` on `vendor.qti.camera.provider-service_64` (snapshot:70).
Process label on 2026-11-23: `u:r:cameraserver:s0` on `cameraserver` (snapshot:71).
Process label on 2026-11-23: `u:r:platform_app_36:s0:c512,c768` on `com.xiaomi.vtcamera` (snapshot:72).
Process label on 2026-11-23: `u:r:platform_app_36:s0:c512,c768` on `com.android.camera` (snapshot:73).
The 2026-11-23 process list does not print a binary path (snapshot:69-73). The paths above are the rc service arguments from the same run (snapshot:64-68).
A separate sentence of AOSPA history, not a HyperOS 4 fact: `docs/rom-build-device-notes.md:153-155` says `vendor.camera-provider-2-7-ext` was running, and that sentence is not this 2026-11-23 run.

## Restart order

The measured client on 2026-11-23 is `cameraserver`, and the measured running HAL providers are `vendor.camera-provider` and `vendor.camera-provider-2-7-ext-uvc` (snapshot:61-63).
The order later plans must keep, using those measured 2026-11-23 names, is to stop client `cameraserver` before the HAL providers and to start the HAL providers before `cameraserver`.
`ishtar-cam-modes/setmode.sh:52-57`, read on 2026-11-23, stops `cameraserver` before `vendor.camera-provider` and `vendor.camera-provider-2-7-ext`.
`ishtar-cam-modes/setmode.sh:79-81`, read on 2026-11-23, starts those two providers before `cameraserver`.
Ontology invariant 3 is the consumer of this order and is not edited in this file (2026-11-23).
On 2026-11-23, `setmode.sh` still names `vendor.camera-provider-2-7-ext` at lines 57 and 80 and does not name `vendor.camera-provider-2-7-ext-uvc` or `virtual_camera`.
That naming gap is a fact about the script on 2026-11-23, separate from the wake-up inference below.
The 2026-11-23 probe transcript contains no service stop and no service start (snapshot:6-81).

## File labels

Labels in this section were taken at 2026-11-23T16:29:41Z.
The sensor file `/odm/lib64/camera/com.qti.sensormodule.ishtar_semco_imx989_wide.bin` was owner root root, label `u:object_r:vendor_file:s0`, size 1062250 on 2026-11-23 (snapshot:77).
The HAL file `/odm/lib64/hw/camera.qcom.so` was owner root root, label `u:object_r:vendor_file:s0`, size 27305440 on 2026-11-23 (snapshot:78).
The directory `/odm/lib64/camera` was label `u:object_r:vendor_file:s0` on 2026-11-23 (snapshot:79).
W3P03 did not record the `/odm/lib64/camera` directory label, so this 2026-11-23 note does not invent a 2026-11-15 value for it.
The directory `/odm/lib64/hw` was label `u:object_r:vendor_hal_file:s0` on 2026-11-23 (snapshot:80).
Four repository sites, read on 2026-11-23, each run `chcon u:object_r:vendor_file:s0`: `ishtar-cam-modes/post-fs-data.sh:70`, `ishtar-cam-modes/halpatch.sh:114`, `ishtar-cam-modes/setmode.sh:256` and `ishtar-aon-fix/post-fs-data.sh:32-33`.
The measured HAL and sensor file label on 2026-11-23 matches those four `chcon` sites (snapshot:77-78).
The hw directory label `vendor_hal_file` measured on 2026-11-23 is not what those `chcon` lines set (snapshot:80).
This 2026-11-23 survey did not install a module and did not run those `chcon` lines.

## Comparison with 2026-11-15

Each line below scores one W3P01, W3P02 or W3P03 fact against the 2026-11-23 run. W3P04 is not compared. The 2026-11-15 window is 2026-11-15T13:01:41Z through 2026-11-15T13:01:43Z (W3P01; W3P02 and W3P03 use that same window).

- W3P01 manager package `com.sukisu.ultra` matches on 2026-11-23 (snapshot:11; W3P01).
- W3P01 versionCode 41140 differs on 2026-11-23, which measured 41150 (snapshot:11; W3P01).
- W3P01 versionName `v4.3.0-r1` differs on 2026-11-23, which measured `v4.3.0-r2` (snapshot:23; W3P01).
- W3P01 absence of `com.rifsxd.ksunext` and of any other root manager matches on 2026-11-23 (snapshot:7-11; W3P01).
- W3P01 handler package `com.sukisu.ultra` matches on 2026-11-23 (snapshot:18; W3P01).
- W3P01 handler class `com.sukisu.ultra/.ui.hdhrsdynpwdActivity` differs on 2026-11-23, which resolved `com.sukisu.ultra/.ui.jeksggvxarxActivity` (snapshot:18; W3P01).
- W3P01 result `No activity found` for `.ui.webui.WebUIActivity` matches on 2026-11-23 (snapshot:26; W3P01).
- W3P02 `su -v` string `4.3.0-r1:KernelSU` differs on 2026-11-23, which measured `4.3.0-r2:KernelSU` (snapshot:30; W3P02).
- W3P02 `su -V` value 41140 differs on 2026-11-23, which measured 41150 (snapshot:31; W3P02).
- W3P02 `ksud` version string `4.3.0-r1` differs on 2026-11-23, which measured `ksud 4.3.0-r2 (uapi: 6)` (snapshot:32; W3P02).
- W3P02 uapi 6 matches on 2026-11-23 (snapshot:32; W3P02).
- W3P02 context `u:r:ksu:s0` matches on 2026-11-23 (snapshot:33; W3P02).
- W3P02 dialog-free `su` matches on 2026-11-23: exit 0, no timeout, and the host did not touch a dialog (snapshot:33-34; W3P02).
- W3P02 allowlist count 0 for `com.ishtar.cammodes` matches on 2026-11-23 (snapshot:48; W3P02).
- W3P02 absent `/data/adb/metamodule` matches on 2026-11-23 (snapshot:47; W3P02).
- W3P02 absence of a `metamodule=` module line matches on 2026-11-23 (snapshot:37-48; W3P02).
- W3P02 `data/app` count 4 differs on 2026-11-23, which measured 16 (snapshot:52; W3P02).
- W3P02 `system/lib64` count 1 matches on 2026-11-23 (snapshot:53; W3P02).
- W3P02 `system/priv-app` count 1 matches on 2026-11-23 (snapshot:54; W3P02).
- W3P02 KSU-sourced count 0 matches on 2026-11-23 (snapshot:55; W3P02).
- W3P03 running services `cameraserver`, `vendor.camera-provider` and `vendor.camera-provider-2-7-ext-uvc` match on 2026-11-23 (snapshot:61-63; W3P03).
- W3P03 rc binary `/odm/bin/hw/vendor.qti.camera.provider-service_64` for `vendor.camera-provider` matches on 2026-11-23 (snapshot:65; W3P03).
- W3P03 defined-but-not-running services `vendor.camera-provider-2-7-ext` and `virtual_camera` match on 2026-11-23 (snapshot:66, snapshot:68, snapshot:61-63; W3P03).
- W3P03 HAL and sensor file label `u:object_r:vendor_file:s0` matches on 2026-11-23 (snapshot:77-78; W3P03).
- W3P03 `/odm/lib64/hw` label `vendor_hal_file` matches on 2026-11-23 (snapshot:80; W3P03).
- W3P03 process list differs on 2026-11-23 by `com.xiaomi.vtcamera` and `com.android.camera`, which W3P03 did not name (snapshot:72-73; W3P03).

## Inferences and open questions

[INFERENCE] Idle-provider wake-up: `setmode.sh` stops and starts `vendor.camera-provider-2-7-ext`, which rc defines and which was not running on 2026-11-23, so a later restart would wake it, and this survey did not start or stop any service (snapshot:61-63, snapshot:66; setmode.sh:57, setmode.sh:80).
[INFERENCE] Upstream URI reading: the stable WebUI entry read from the upstream view action is `ksu://webui`, the activity class name is not a stable API, and that class changed between 2026-11-15 and 2026-11-23 (snapshot:18; W3P01).
[INFERENCE] The dumpsys lastUpdateTime string `2026-11-15 16:39:33` (snapshot:24) is later than the 2026-11-15T13:01Z W3P pass, so the version bump may have landed later that day.
Whether `Faz10.4` should install a metamodule is an open question recorded on 2026-11-23 and is not answered here (snapshot:47).
PRB9 and PRB10 did not run on 2026-11-23, so this note makes no claim about the AGC owner, AGC labels or QS tiles.
No smoke bracket was run on 2026-11-23, no service was stopped, and no package was installed.
The HAL layer stays off (`DEC-33`). This 2026-11-23 survey did not narrow the wide RAW table and did not touch the DCG/LN exclusion.
