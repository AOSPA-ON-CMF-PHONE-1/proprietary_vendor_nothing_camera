# Nothing Camera (`vendor/nothing/camera`) for CMF Phone 1 (`Tetris`)

Standalone, ROM-agnostic Nothing Camera vendor repository for CMF Phone 1 (`Tetris`, MT6878).
Works natively without Magisk or root on **AOSPA**, **PenguinOS**, **LineageOS**, and other
Android 16/17 custom ROMs.

Adapted from `NtCam_Port_v1.23` by **@UCYTOFFICIAL x @CyberZaki** with lossless deduplication
(1,571 MB unpacked Magisk module → 750 MB unpacked, zero features removed):
- Stripped 107 duplicate extracted `.so` files from `priv-app/NtCamera/lib/arm64/` (-535.6 MB).
- Stripped 23 bit-for-bit identical `.so` libraries from `NtCamera.apk` already exposed via
  `/vendor/etc/public.libraries.txt` (`NtCamera.apk`: 416.8 MB → 179.3 MB).
- Symlinked `/vendor/etc/camera/SansCJKfont/NotoSansCJK.ttc` → `/system/fonts/NotoSansCJK-Regular.ttc` (-30.9 MB).
- Replaced Magisk `service.sh` / `sepolicy.rule` hacks with native init (`LD_PRELOAD`), VINTF
  manifest + compatibility matrix, `privapp-permissions`, `hidden-api-whitelisted-app`, and
  Enforcing SELinux policy.

## Integration (any ROM)

1. Add this repository to your local manifest at `vendor/nothing/camera` (requires `git-lfs`):
   ```xml
   <project path="vendor/nothing/camera" name="AOSPA-ON-CMF-PHONE-1/proprietary_vendor_nothing_camera" remote="github" revision="calcite" />
   ```
2. In your device tree `device.mk`:
   ```makefile
   $(call inherit-product-if-exists, vendor/nothing/camera/camera.mk)
   ```
3. In your device tree `BoardConfig.mk`:
   ```makefile
   -include vendor/nothing/camera/camera-board.mk
   ```
4. Ensure `vendor.debug.morpho.videoeis.enable` is **not** forced `true` in `vendor.prop`
   (leaving it unset enables Morpho EIS in video sessions without starving rear portrait preview).

`NtCamera` overrides `Aperture`, `Camera2`, `GCamGOPrebuilt`, `GoogleCamera`, `ParanoidCamera`,
and `Snap` automatically.

## Credits
- Original Nothing Camera port for CMF Phone 1 (`NtCam_Port_v1.23`): **@UCYTOFFICIAL x @CyberZaki**
- Copyright (C) 2026 Paranoid Android (`SPDX-License-Identifier: Apache-2.0`)
