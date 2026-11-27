# Set Local_path
LOCAL_PATH := $(call my-dir)

# Check if target device is codename scout
ifeq ($(TARGET_DEVICE),scout)
    include $(call all-subdir-makefiles,$(LOCAL_PATH))
endif
