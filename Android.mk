LOCAL_PATH := $(call my-dir)

ifeq ($(TARGET_DEVICE),roadstr)
include $(call all-subdir-makefiles)
endif
