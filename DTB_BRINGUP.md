# J106F kernel and DTB bring-up notes

These notes are based on the Samsung J106F-specific kernel repository
(`android_kernel_samsung_j1minivelte`), not the J3 donor tree.

## Board identity from the kernel

- Board source: `arch/arm/mach-sc/board-j1minivelte.c`
- Machine name: `sc8830`
- Device-tree compatible string accepted by the board code:
  `sprd,sp8835eb`
- SoC family: SCX35L / SC9830I
- Kernel configuration selects both `CONFIG_MACH_J1MINIVELTE=y` and
  `CONFIG_MACH_SP9830I=y`.

## Device-tree variants

The kernel contains two J106F-specific DTS files:

| File | `sprd,sc-id` |
| --- | --- |
| `sprd-scx35l_sharkls_j1minivelte_rev00.dts` | `<9830 0 0x20000>` |
| `sprd-scx35l_sharkls_j1minivelte_rev01.dts` | `<9830 1 0x20000>` |

Both describe a four-core Cortex-A7 system and a 1 GiB memory region.
They also reserve memory for modem communication, framebuffer, and ION.
The two revisions differ in at least their board revision ID and SIM-slot
configuration. Do not assume that one DTB fits every J106F revision.

The existing `prebuilt/dt.img` has not yet been proven to match either
DTS revision. Keep it provisional until it can be compared with a stock
boot image or the device's reported board revision.

## Hardware details exposed by the DTS

- Display path: Spreadtrum DSI framebuffer panel.
- Backlight controller: KTD2801.
- Storage: eMMC is represented by the Spreadtrum SDIO host named
  `sdio_emmc`.
- Wi-Fi interface: a separate SDIO host named `sdio_wifi`.
- Battery data is included from
  `sprd-scx35l_batterydata_j1minivelte_r00.dtsi`.
- The board DTS includes Spreadtrum SC2723 regulator and sound data.

These are useful integration clues, not a substitute for validating the
actual hardware revision and stock firmware.

## Bring-up actions

1. Identify whether the target handset reports revision 00 or 01.
2. Compare the matching DTS and DTB with the existing `prebuilt/dt.img`.
3. Determine whether the Android 9 build should compile a fresh DTB image
   using this kernel tree's Spreadtrum DTB tooling.
4. Confirm boot image offsets and partition sizes from stock firmware.
5. Only then replace the provisional DT image or boot-image parameters.

## Files deliberately not copied from the J3 donor

Do not reuse the donor's camera sensor names, NFC stack, Wi-Fi chip,
partition sizes, init scripts, or panel settings just because both devices
belong to the SHARKLS / SC9830I family.
