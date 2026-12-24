#
# Copyright (C) 2025 The Android Open Source Project
# SPDX-License-Identifier: Apache-2.0
#

DEVICE_PATH := device/samsung/j1minivelte

# Architecture: the J106F Samsung kernel defconfig is ARM32 with
# CONFIG_ANDROID_BINDER_IPC_32BIT=y. Do not enable 64-bit Binder here.
TARGET_ARCH := arm
TARGET_ARCH_VARIANT := armv7-a-neon
TARGET_CPU_ABI := armeabi-v7a
TARGET_CPU_ABI2 := armeabi
TARGET_CPU_VARIANT := cortex-a7
TARGET_CPU_SMP := true

# APEX
OVERRIDE_TARGET_FLATTEN_APEX := true

# Bootloader / platform
TARGET_BOOTLOADER_BOARD_NAME := SC9830I
TARGET_NO_BOOTLOADER := true
TARGET_BOARD_PLATFORM := sc8830

# Display
TARGET_SCREEN_DENSITY := 240

# Kernel: build from Samsung's J106F-specific source tree.
TARGET_KERNEL_SOURCE := kernel/samsung/j1minivelte
TARGET_KERNEL_CONFIG := j1minivelte_defconfig
TARGET_KERNEL_ARCH := arm
TARGET_KERNEL_HEADER_ARCH := arm
BOARD_KERNEL_IMAGE_NAME := zImage

# The existing separated DT image and boot-image geometry are retained
# provisionally from the recovery tree. Verify against stock boot.img.
BOARD_KERNEL_BASE := 0x00000000
BOARD_KERNEL_CMDLINE := console=ttyS1,115200n8
BOARD_KERNEL_PAGESIZE := 2048
BOARD_RAMDISK_OFFSET := 0x01000000
BOARD_KERNEL_TAGS_OFFSET := 0x00000100
BOARD_MKBOOTIMG_ARGS += --ramdisk_offset $(BOARD_RAMDISK_OFFSET)
BOARD_MKBOOTIMG_ARGS += --tags_offset $(BOARD_KERNEL_TAGS_OFFSET)
BOARD_KERNEL_SEPARATED_DT := true
TARGET_PREBUILT_DT := $(DEVICE_PATH)/prebuilt/dt.img
BOARD_MKBOOTIMG_ARGS += --dt $(TARGET_PREBUILT_DT)

# Partitions: values below originate from the existing device tree and
# still require confirmation against the SM-J106F partition table.
BOARD_FLASH_BLOCK_SIZE := 131072
BOARD_BOOTIMAGE_PARTITION_SIZE := 10978320
BOARD_RECOVERYIMAGE_PARTITION_SIZE := 10978320
BOARD_HAS_LARGE_FILESYSTEM := true
BOARD_SYSTEMIMAGE_PARTITION_TYPE := ext4
BOARD_USERDATAIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_VENDORIMAGE_FILE_SYSTEM_TYPE := ext4
# Legacy non-Treble layout: no separate vendor partition has been confirmed.
# Vendor-targeted files should remain under system/vendor for this device.
TARGET_COPY_OUT_VENDOR := vendor

# Filesystems
TARGET_USERIMAGES_USE_EXT4 := true
TARGET_USERIMAGES_USE_F2FS := true

# Optional vendor-side board settings, if generated.
-include vendor/samsung/j1minivelte/BoardConfigVendor.mk
