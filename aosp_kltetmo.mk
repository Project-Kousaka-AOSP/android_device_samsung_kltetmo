# Project Kousaka's AOSP KitKat product for the T-Mobile Galaxy S5.
$(call inherit-product, $(SRC_TARGET_DIR)/product/aosp_base_telephony.mk)
$(call inherit-product, device/samsung/kltetmo/device.mk)

PRODUCT_NAME := aosp_kltetmo
PRODUCT_DEVICE := kltetmo
PRODUCT_BRAND := samsung
PRODUCT_MODEL := SM-G900T
PRODUCT_MANUFACTURER := samsung

PRODUCT_PACKAGES += Launcher3

PRODUCT_PROPERTY_OVERRIDES += \
    ro.kousaka.name=Project_Kousaka \
    ro.kousaka.version=1.0 \
    ro.kousaka.build=KOUSAKA-1.0-build5 \
    ro.telephony.default_network=9 \
    ro.telephony.ril.v3=newDialCode \
    rild.libpath=/system/lib/libsec-ril.so \
    ro.ril.telephony.mqanelements=6 \
    ro.telephony.ril_class=KlteRIL

PRODUCT_DEFAULT_PROPERTY_OVERRIDES += \
    ro.adb.secure=1 \
    persist.sys.usb.config=mtp
