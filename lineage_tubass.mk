#
# LineageOS 16.0 (Android 9.0 Pie) - Sony Xperia XA (tubass / F3111)
# MT6755 (Helio P10), non-Treble legacy layout (no /vendor partition)
#

# Inherit core_64_bit before the phone stack so core_minimal does not pin ro.zygote=zygote32.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/product_launched_with_m.mk)

# Inherit common Lineage stuff.
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

# Inherit device configuration
$(call inherit-product, device/sony/tubass/device.mk)

PRODUCT_DEVICE := tubass
PRODUCT_NAME := lineage_tubass
PRODUCT_BRAND := Sony
PRODUCT_MODEL := Xperia XA
PRODUCT_MANUFACTURER := Sony

PRODUCT_GMS_CLIENTID_BASE := android-sony

# Shipped API (MM)
PRODUCT_SHIPPING_API_LEVEL := 23

# Non-Treble device (no dedicated vendor partition)
PRODUCT_FULL_TREBLE_OVERRIDE := false
PRODUCT_USE_PROFILE_FOR_BOOT_IMAGE := false

# Dalvik heap (2GB RAM, 720p)
$(call inherit-product-if-exists, frameworks/native/build/phone-xhdpi-2048-dalvik-heap.mk)

# Vendor blobs
$(call inherit-product-if-exists, vendor/sony/tubass/tubass-vendor.mk)
