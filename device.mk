#
# SPDX-License-Identifier: Apache-2.0
#

LOCAL_PATH := device/motorola/roadstr

# Base product configuration
$(call inherit-product, $(SRC_TARGET_DIR)/product/base.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)

# Virtual A/B
$(call inherit-product, $(SRC_TARGET_DIR)/product/virtual_ab_ota.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/virtual_ab_ota/compression_with_xor.mk)

# GSI
$(call inherit-product, $(SRC_TARGET_DIR)/product/developer_gsi_keys.mk)

# Storage
$(call inherit-product, $(SRC_TARGET_DIR)/product/emulated_storage.mk)

# TWRP
$(call inherit-product, vendor/twrp/config/common.mk)

# OrangeFox
$(call inherit-product, device/motorola/roadstr/fox.mk)

# Dynamic partitions
PRODUCT_USE_DYNAMIC_PARTITIONS := true

# Soong namespaces
PRODUCT_SOONG_NAMESPACES += \
    $(LOCAL_PATH)

# Health HAL (AIDL)
PRODUCT_PACKAGES += \
    android.hardware.health-service.example_recovery

# Boot control HAL (AIDL)
PRODUCT_PACKAGES += \
    android.hardware.boot-service.qti.recovery

PRODUCT_SOONG_NAMESPACES += \
    hardware/qcom-caf/bootctrl

# Shipping API level
PRODUCT_SHIPPING_API_LEVEL := 36

# Recovery process scheduling configuration
PRODUCT_COPY_FILES += \
    system/core/libprocessgroup/profiles/task_profiles.json:$(TARGET_COPY_OUT_RECOVERY)/root/system/etc/task_profiles.json

# Recovery haptics kernel module
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/prebuilt/modules/aw_haptic_hv_v1_5.ko:$(TARGET_COPY_OUT_RECOVERY)/root/lib/roadstr_modules/aw_haptic_hv_v1_5.ko

# Awinic RAM firmware for native LED haptics
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/prebuilt/firmware/haptic_ram.bin:$(TARGET_COPY_OUT_RECOVERY)/root/lib/firmware/haptic_ram.bin

# Isolated recovery haptic module metadata
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/prebuilt/modules/modules.dep:$(TARGET_COPY_OUT_RECOVERY)/root/lib/roadstr_modules/modules.dep \
    $(LOCAL_PATH)/prebuilt/modules/modules.alias:$(TARGET_COPY_OUT_RECOVERY)/root/lib/roadstr_modules/modules.alias \
    $(LOCAL_PATH)/prebuilt/modules/modules.softdep:$(TARGET_COPY_OUT_RECOVERY)/root/lib/roadstr_modules/modules.softdep \
    $(LOCAL_PATH)/prebuilt/modules/modules.blocklist:$(TARGET_COPY_OUT_RECOVERY)/root/lib/roadstr_modules/modules.blocklist
