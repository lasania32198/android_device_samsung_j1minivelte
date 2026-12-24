# Samsung Galaxy J1 Mini Prime (SM-J106F) device tree

Device: **Samsung Galaxy J1 Mini Prime SM-J106F**  
Device codename: `j1minivelte`  
Platform family: Spreadtrum SC9830I / SCX35L  
Target: **LineageOS 16.0 (Android 9 Pie)**

> This is an active bring-up tree, not a claim of a bootable ROM. The
> product scaffolding is being prepared before the first full build.

## Source repositories

| Component | Repository | Local path |
| --- | --- | --- |
| Device | `lasania32198/android_device_samsung_j1minivelte` | `device/samsung/j1minivelte` |
| Kernel | `lasania32198/android_kernel_samsung_j1minivelte` | `kernel/samsung/j1minivelte` |
| Vendor | `lasania32198/android_vendor_samsung_j1minivelte` | `vendor/samsung/j1minivelte` |

The Samsung J106F kernel source (Linux 3.10.65) and its
`j1minivelte_defconfig` are the primary kernel baseline. The J3
(`j3xnlte`) / SHARKLS device tree is reference material only. It is
not a drop-in device configuration.

## Current state

- [x] Register a LineageOS product and lunch targets.
- [x] Add the initial phone product makefile.
- [x] Point the board configuration at the J106F Samsung kernel source.
- [x] Correct the device-tree Binder setting to match the kernel's
      `CONFIG_ANDROID_BINDER_IPC_32BIT=y`.
- [x] Hook in the existing J106F vendor makefile when present.
- [ ] Validate the complete proprietary blob list against the vendor tree.
- [ ] Add and validate Android init, fstab, ueventd, and SELinux policy.
- [ ] Validate graphics, audio, camera, GPS, Wi-Fi, Bluetooth, and RIL
      configuration against J106F-specific sources.
- [ ] Confirm boot image header, offsets, DT handling, and partition sizes
      using a stock J106F boot image / partition map.
- [ ] Complete a clean LineageOS 16.0 build.
- [ ] Test boot, radio, sensors, camera, media, and suspend on hardware.

## Important technical notes

- This is a non-Treble device. A GSI is not the bring-up target.
- The kernel is ARM32. The Samsung defconfig enables 32-bit Binder IPC;
  do not set `TARGET_USES_64_BIT_BINDER := true`.
- The current board file retains the existing separated DT image and
  boot geometry as provisional values. They must not be treated as
  verified until compared with stock firmware.
- The vendor repository contains a generated blob makefile and a
  device-specific wrapper at
  `vendor/samsung/j1minivelte/j1minivelte-vendor.mk`.
- Do not copy J320F/J320FN-specific NFC, camera, display, radio, or
  partition settings into this tree without J106F evidence.

## Build outline

Sync a LineageOS 16.0 source tree, then place the three repositories at
the paths listed above. From the Android source root:

```bash
source build/envsetup.sh
lunch lineage_j1minivelte-userdebug
mka bacon
```

The first build is expected to expose missing device configuration and
legacy vendor-interface issues. Treat those errors as bring-up work;
do not work around them with global `ALLOW_MISSING_DEPENDENCIES := true`.
