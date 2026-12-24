# Samsung Galaxy J1 Mini Prime (SM-J106F) device tree

Device: **Samsung Galaxy J1 Mini Prime SM-J106F**  
Device codename: `j1minivelte`  
Platform family: Spreadtrum SC9830I / SCX35L  
Target: **LineageOS 16.0 (Android 9 Pie)**

> Active bring-up tree. This is not yet a claim of a bootable ROM.

## Source repositories

| Component | Repository | Local path |
| --- | --- | --- |
| Device | `lasania32198/android_device_samsung_j1minivelte` | `device/samsung/j1minivelte` |
| Kernel | `lasania32198/android_kernel_samsung_j1minivelte` | `kernel/samsung/j1minivelte` |
| Vendor | `lasania32198/android_vendor_samsung_j1minivelte` | `vendor/samsung` (device files under `j1minivelte/`) |

The `lineage.dependencies` file tracks the Samsung J106F kernel and the
J106F vendor repository. The vendor repository intentionally checks out at
`vendor/samsung` because it contains both the root blob makefile and the
`j1minivelte/` device directory. The Samsung kernel source (Linux 3.10.65) and its
`j1minivelte_defconfig` remain the primary kernel baseline.

The Samsung J3 `j3xnlte` / SHARKLS tree is reference material only. It is
not a drop-in device configuration.

## Current state

- [x] Register a LineageOS product and lunch targets.
- [x] Add the initial phone product makefile.
- [x] Point the board configuration at the J106F Samsung kernel source.
- [x] Match the device-tree Binder setting to the kernel's
      `CONFIG_ANDROID_BINDER_IPC_32BIT=y`.
- [x] Add repo dependencies for the J106F kernel and vendor projects.
- [x] Document the two Samsung J106F DTB revisions and board identity in
      [DTB_BRINGUP.md](DTB_BRINGUP.md).
- [x] Fix vendor blob source paths to match the actual
      `proprietary/` directory layout.
- [x] Fix the vendor wrapper's include path.
- [x] Remove an unused stale vendor makefile that referenced OMAP4 /
      PowerVR SGX540 files rather than the J106F Spreadtrum platform.
- [x] Add GitHub Actions checks for shell syntax, kernel/device agreement,
      dependency JSON, and proprietary blob source paths.
- [ ] Recover or rebuild a J106F-correct `proprietary-files.txt`.
- [ ] Validate all proprietary blobs against stock J106F firmware.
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
- The board file retains the existing separated DT image and boot geometry
  as provisional values. Verify them against stock firmware before flashing.
- The vendor repo's current blob list now points into its committed
  `proprietary/` directory. The old OMAP4/SGX540 blob list was stale and
  has been removed from the bring-up branch.
- The extraction helper still needs a J106F-correct `proprietary-files.txt`.
  Do not regenerate proprietary files from the J3 donor list or assume
  that a copied vendor makefile proves the blobs came from this exact model.
- Do not copy J320F/J320FN-specific NFC, camera, display, radio, or
  partition settings into this tree without J106F evidence.

## Build outline

Sync a LineageOS 16.0 source tree and let the device's
`lineage.dependencies` file fetch the kernel and vendor repositories.
From the Android source root:

```bash
source build/envsetup.sh
lunch lineage_j1minivelte-userdebug
mka bacon
```

The first build is expected to expose missing device configuration and
legacy vendor-interface issues. Treat those errors as bring-up work;
do not work around them with global `ALLOW_MISSING_DEPENDENCIES := true`.
