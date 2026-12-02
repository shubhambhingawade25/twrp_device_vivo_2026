LOCAL_PATH := $(call my-dir)

ifeq ($(TARGET_DEVICE),2026)
include $(call all-subdir-makefiles,$(LOCAL_PATH))
endif
