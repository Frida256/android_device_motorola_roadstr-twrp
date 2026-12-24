#
# Copyright (C) 2026 The Android Open Source Project
# Copyright (C) 2026 SebaUbuntu's TWRP device tree generator
#
# SPDX-License-Identifier: Apache-2.0
#

DEVICE_PATH := device/motorola/roadstr

# Architecture
TARGET_ARCH := arm64
TARGET_ARCH_VARIANT := armv8-2a-dotprod
TARGET_CPU_ABI := arm64-v8a
TARGET_CPU_ABI2 :=
TARGET_CPU_VARIANT := generic
TARGET_CPU_VARIANT_RUNTIME := oryon

# Display wake support
TW_NO_SCREEN_BLANK := true
FOX_NO_BLANK_DT2W := 1

# Platform
TARGET_BOARD_PLATFORM := sun
BOARD_USES_QCOM_HARDWARE := true

# Bootloader
TARGET_BOOTLOADER_BOARD_NAME := roadstr
TARGET_NO_BOOTLOADER := true
TARGET_USES_UEFI := true

# Display
TARGET_SCREEN_DENSITY := 480

# Kernel
TARGET_KERNEL_ARCH := arm64
TARGET_KERNEL_SOURCE := kernel/motorola/sm8750
TARGET_KERNEL_HEADERS_SOURCE := kernel/motorola/sm8750
TARGET_KERNEL_HEADER_ARCH := arm64
TARGET_KERNEL_VERSION := 6.6
TARGET_KERNEL_CLANG_VERSION := r547379
TARGET_FORCE_PREBUILT_KERNEL := true
TARGET_PREBUILT_KERNEL := $(DEVICE_PATH)/prebuilt/kernel

BOARD_KERNEL_IMAGE_NAME := Image
BOARD_KERNEL_BASE := 0x00000000
BOARD_KERNEL_PAGESIZE := 4096
BOARD_BOOT_HEADER_VERSION := 4
BOARD_MKBOOTIMG_ARGS += --header_version $(BOARD_BOOT_HEADER_VERSION)
BOARD_RAMDISK_USE_LZ4 := true
BOARD_USES_GENERIC_KERNEL_IMAGE := true

# Dedicated recovery partition
BOARD_EXCLUDE_KERNEL_FROM_RECOVERY_IMAGE := true

# A/B
AB_OTA_UPDATER := true
AB_OTA_PARTITIONS += \
    boot \
    dtbo \
    init_boot \
    product \
    pvmfw \
    recovery \
    system \
    system_dlkm \
    system_ext \
    vbmeta \
    vbmeta_system \
    vendor \
    vendor_boot \
    vendor_dlkm

# Physical partitions
BOARD_FLASH_BLOCK_SIZE := 131072
BOARD_BOOTIMAGE_PARTITION_SIZE := 100663296
BOARD_DTBOIMG_PARTITION_SIZE := 25165824
BOARD_INIT_BOOT_IMAGE_PARTITION_SIZE := 8388608
BOARD_RECOVERYIMAGE_PARTITION_SIZE := 134217728
BOARD_VENDOR_BOOTIMAGE_PARTITION_SIZE := 100663296

# Dynamic partitions
BOARD_SUPER_PARTITION_SIZE := 21541945344
BOARD_SUPER_PARTITION_GROUPS := mot_dp_group
BOARD_MOT_DP_GROUP_SIZE := 21537751040
BOARD_MOT_DP_GROUP_PARTITION_LIST := \
    product \
    system \
    system_dlkm \
    system_ext \
    vendor \
    vendor_dlkm

# Filesystems
TARGET_USERIMAGES_USE_EXT4 := true
TARGET_USERIMAGES_USE_F2FS := true
BOARD_HAS_LARGE_FILESYSTEM := true
BOARD_USERDATAIMAGE_FILE_SYSTEM_TYPE := f2fs

BOARD_SYSTEMIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_SYSTEM_EXTIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_PRODUCTIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_VENDORIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_VENDOR_DLKMIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_SYSTEM_DLKMIMAGE_FILE_SYSTEM_TYPE := ext4

TARGET_COPY_OUT_SYSTEM_EXT := system_ext
TARGET_COPY_OUT_PRODUCT := product
TARGET_COPY_OUT_VENDOR := vendor
TARGET_COPY_OUT_VENDOR_DLKM := vendor_dlkm
TARGET_COPY_OUT_SYSTEM_DLKM := system_dlkm

BOARD_USES_METADATA_PARTITION := true

# Verified Boot
BOARD_AVB_ENABLE := true
BOARD_AVB_RECOVERY_ALGORITHM := NONE

# Recovery
TARGET_RECOVERY_FSTAB := $(DEVICE_PATH)/recovery.fstab
TARGET_RECOVERY_PIXEL_FORMAT := RGBX_8888
RECOVERY_SDCARD_ON_DATA := true
BOARD_HAS_NO_REAL_SDCARD := true

# TWRP
TW_THEME := portrait_hdpi
TW_EXTRA_LANGUAGES := true
TW_INPUT_BLACKLIST := "hbtp_vm"
TW_INCLUDE_REPACKTOOLS := true
TW_BRIGHTNESS_PATH := "/sys/class/backlight/panel0-backlight/brightness"
TW_MAX_BRIGHTNESS := 16180
TW_DEFAULT_BRIGHTNESS := 8090


# Encryption
# Compile the full crypto stack, but keep existing userdata access locked
# while the recovery/ROM version mismatch is unresolved.
TW_INCLUDE_CRYPTO := true
OF_ROADSTR_CRYPTO_DIAGNOSTIC := 1

# USB
TW_EXCLUDE_DEFAULT_USB_INIT := true

# USB OTG filesystem support
TW_NO_EXFAT := false
TW_NO_EXFAT_FUSE := false
TW_INCLUDE_NTFS_3G := true

# Initial recovery bring-up
TW_EXCLUDE_MTP := true

# Recovery logging and runtime dependencies
TWRP_INCLUDE_LOGCAT := true
TARGET_USES_LOGD := true

# SELinux
BOARD_VENDOR_SEPOLICY_DIRS += $(DEVICE_PATH)/sepolicy/vendor

# Recovery VINTF preparation
BOARD_RECOVERY_IMAGE_PREPARE = bash $(DEVICE_PATH)/scripts/prepare-recovery.sh \
    $(TARGET_RECOVERY_ROOT_OUT) \
    $(SOONG_OUT_DIR)/.intermediates/system/sepolicy/file_contexts.concat.tmp/android_common/gen/file_contexts.concat.tmp \
    $(PRODUCT_OUT)/obj/ETC/file_contexts.bin_intermediates/file_contexts.bin

# Dependencies for recovery image preparation
BOARD_RECOVERY_IMAGE_PREPARE_DEPS = \
    $(DEVICE_PATH)/scripts/prepare-recovery.sh \
    $(SOONG_OUT_DIR)/.intermediates/system/sepolicy/file_contexts.concat.tmp/android_common/gen/file_contexts.concat.tmp \
    $(PRODUCT_OUT)/obj/ETC/file_contexts.bin_intermediates/file_contexts.bin

# Manually started Qualcomm crypto HAL diagnostic (no FBE activation).
TW_RECOVERY_ADDITIONAL_RELINK_BINARY_FILES += $(TARGET_OUT_EXECUTABLES)/service

# The local ROM files are intentionally excluded from Git.
BOARD_RECOVERY_IMAGE_PREPARE_DEPS += \
    $(DEVICE_PATH)/scripts/stage-crypto-hal.sh \
    $(DEVICE_PATH)/crypto-hal-files.sha256 \
    $(addprefix $(DEVICE_PATH)/prebuilt/crypto-hal-local/,$(shell awk '{print $$2}' $(DEVICE_PATH)/crypto-hal-files.sha256))
