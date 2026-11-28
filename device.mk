# AOSP device product integration; hardware recipes remain in the shared
# Samsung klte/MSM8974 source tree because those describe the physical device.
$(call inherit-product, $(SRC_TARGET_DIR)/product/languages_full.mk)
$(call inherit-product, device/samsung/klte/device.mk)

LOCAL_PATH := device/samsung/kltetmo
DEVICE_PACKAGE_OVERLAYS += $(LOCAL_PATH)/overlay

PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/media/bootanimation.zip:system/media/bootanimation.zip

