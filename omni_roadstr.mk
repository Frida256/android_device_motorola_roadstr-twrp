#
# Copyright (C) 2026 The Android Open Source Project
# Copyright (C) 2026 SebaUbuntu's TWRP device tree generator
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit some common Omni stuff.
$(call inherit-product, vendor/omni/config/common.mk)

# Inherit from roadstr device
$(call inherit-product, device/motorola/roadstr/device.mk)

PRODUCT_DEVICE := roadstr
PRODUCT_NAME := omni_roadstr
PRODUCT_BRAND := motorola
PRODUCT_MODEL := motorola edge 70
PRODUCT_MANUFACTURER := motorola

PRODUCT_GMS_CLIENTID_BASE := android-motorola

PRODUCT_BUILD_PROP_OVERRIDES += \
    PRIVATE_BUILD_DESC="roadstr_g-user 16 W1WRS36.39-115-4 edd95a-8ad0d release-keys"

BUILD_FINGERPRINT := motorola/roadstr_g/roadstr:16/W1WRS36.39-115-4/edd95a-8ad0d:user/release-keys
