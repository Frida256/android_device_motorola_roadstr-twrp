# SPDX-License-Identifier: Apache-2.0

DEVICE_PATH := device/motorola/roadstr

# Base product
$(call inherit-product, $(SRC_TARGET_DIR)/product/base.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)

# Virtual A/B
$(call inherit-product, $(SRC_TARGET_DIR)/product/virtual_ab_ota.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/virtual_ab_ota/compression_with_xor.mk)

# GSI
$(call inherit-product, $(SRC_TARGET_DIR)/product/developer_gsi_keys.mk)

# Storage
$(call inherit-product, $(SRC_TARGET_DIR)/product/emulated_storage.mk)

# Recovery
$(call inherit-product, vendor/twrp/config/common.mk)

# OrangeFox
$(call inherit-product, $(DEVICE_PATH)/fox.mk)

# Dynamic partitions
PRODUCT_USE_DYNAMIC_PARTITIONS := true

# Soong
PRODUCT_SOONG_NAMESPACES += $(DEVICE_PATH)
