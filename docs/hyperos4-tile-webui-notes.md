# HyperOS 4 tile and WebUI notes

## System-app evaluation (F10.4-13)

Paper evaluation only. Nothing was installed. The phone was not read for this note. No launch outcome, registration count, allowlist count, certificate digest, key path, or tile-list string is recorded here. The orchestrator may append the certificate digest and the key path later.

### Facts

- On 2026-11-15 there was no metamodule. The recorded read found no `/data/adb/metamodule` directory.
- This module has no `system/` tree. Its files are the module scripts, blobs, WebUI page, and tile-app sources. It does not ship a `system/priv-app` copy of the tile app.
- `scripts/build-release.py` has no `system/**` rule. The comment at lines 63-66 says a module file that matches no include or exclude rule is unclassified and fails the build. The `INCLUDE` list at lines 67-86 has no `system/**` pattern. A packaged `system/priv-app` tree would therefore fail the build today.

### Inferences

- Inference: a module `system/` overlay needs a metamodule under KernelSU v3 and later. That requirement is upstream documentation, not a result measured again for this note.
- Inference: a self bind-mount of a privileged copy, of the kind another module used for `system/priv-app`, would need a `post-fs-data.sh` change. This plan does not own that file.
- Inference: a privileged app may need a permissions allowlist. This note does not quote any allowlist body.
- Inference: a system copy of the tile app would still need a root grant for `su`. The tile chain runs its commands through `su -c`, and moving the package under `system/priv-app` does not by itself grant that.

### Recommendation

Do not make the tile app a system app in this plan. The tiles already run as a user app whose root commands go through `su`. A `system/priv-app` package cannot be built into the module archive until the release builder grows a rule, and that rule is not added here.

### Decision the user would need

Adopting a system app would be a later plan. The user would have to decide whether to install a metamodule and add both a `system/` tree and a release-builder rule, or to keep the current user app and its root grant. This evaluation does not take that decision.

## Signing certificate (F10.4-09)

Host build only, 2026-11-24. The phone was not read.

- Fact: the rebuilt untracked `ishtar-cam-modes/tile-app.apk` has certificate SHA-256 `51d1eb54b3b6f45c1ea0b7d3e009fbe5aeb184759fcbab6ef9778df02e69063f`. That digest is the same as the APK that was already on disk before this rebuild. Its md5 is `d07adc43d4ed994c47bc647eca5940a3` and its size is 25507 bytes.
- Fact: the key path is `ishtar-cam-modes/tile-app/debug.keystore`. The password is not written here. No new key was created.
