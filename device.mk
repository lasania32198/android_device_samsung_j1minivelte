#
# Copyright (C) 2026 The J106F LineageOS Bring-up Project
# SPDX-License-Identifier: Apache-2.0
#

LOCAL_PATH := device/samsung/j1minivelte

# Proprietary files extracted for the SM-J106F.
$(call inherit-product-if-exists, vendor/samsung/j1minivelte/j1minivelte-vendor.mk)

# Device identity and basic form factor.
PRODUCT_DEVICE := j1minivelte
PRODUCT_NAME := lineage_j1minivelte
PRODUCT_BRAND := samsung
PRODUCT_MODEL := SM-J106F
PRODUCT_MANUFACTURER := samsung
PRODUCT_CHARACTERISTICS := phone

# The stock firmware identifies this product as j1miniveltejv.
PRODUCT_GMS_CLIENTID_BASE := android-samsung

# Do not add donor J320F/J320FN hardware configuration here without
# confirming it against the J106F kernel, blobs, and stock firmware.
