# Inherit some common stuff
# Yes I want microG
WITH_GMS := true
# TARGET_DISABLE_EPPE := true
$(call inherit-product, vendor/lineage/config/common_full_tablet_wifionly.mk)

# WitAqua flags
WITAQUA_MAINTAINER := "HMTheBoy154"

# Inherit device configuration
DEVICE_CODENAME := rpi5
DEVICE_PATH := device/brcm/rpi5
VENDOR_PATH := vendor/brcm/rpi5
$(call inherit-product, $(DEVICE_PATH)/aosp_$(DEVICE_CODENAME).mk)

# Device identifier. This must come after all inclusions
PRODUCT_NAME := lineage_$(DEVICE_CODENAME)
