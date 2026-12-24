#
# Copyright (C) 2026 The J106F LineageOS Bring-up Project
# SPDX-License-Identifier: Apache-2.0
#

# Base telephony product.
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# LineageOS common phone configuration.
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

# Device-specific configuration.
$(call inherit-product, device/samsung/j1minivelte/device.mk)

PRODUCT_NAME := lineage_j1minivelte
PRODUCT_DEVICE := j1minivelte
PRODUCT_BRAND := samsung
PRODUCT_MODEL := SM-J106F
PRODUCT_MANUFACTURER := samsung

PRODUCT_BUILD_PROP_OVERRIDES += \
    PRIVATE_BUILD_DESC="j1miniveltejv-user 6.0.1 MMB29Q J106FJVU0ARH1 release-keys"

BUILD_FINGERPRINT := samsung/j1miniveltejv/j1minivelte:6.0.1/MMB29Q/J106FJVU0ARH1:user/release-keys
