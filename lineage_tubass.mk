#
# LineageOS 16.0 (Android 9.0 Pie) - Sony Xperia XA (tubass / F3111)
# MT6755 (Helio P10), non-Treble legacy layout (no /vendor partition)
#

# Inherit core_64_bit before the phone stack so core_minimal does not pin ro.zygote=zygote32.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/product_launched_with_m.mk)

# Inherit common Lineage stuff.
$(call inherit-product, vendor/lineage/config/common_full.mk)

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

# common_full_phone.mk normally adds these; add manually for a no-telephony build.
PRODUCT_PACKAGES += \
    LatinIME

PRODUCT_PACKAGE_OVERLAYS += vendor/lineage/overlay/dictionaries

# No-telephony target: remove inherited telephony/call/SMS stack where present.
PRODUCT_PACKAGES := $(filter-out \
    messaging \
    Stk \
    CellBroadcastReceiver \
    CarrierConfig \
    CarrierDefaultApp \
    Dialer \
    CallLogBackup \
    EmergencyInfo \
    rild \
    ImsService \
    MmsService \
    Telecom \
    TeleService \
    TelephonyProvider \
    BlockedNumberProvider \
    SimAppDialog \
    apns-conf.xml \
    bootanimation.zip,\
    $(PRODUCT_PACKAGES))

PRODUCT_SYSTEM_SERVER_APPS := $(filter-out \
    Telecom,\
    $(PRODUCT_SYSTEM_SERVER_APPS))

PRODUCT_COPY_FILES := $(filter-out \
    %android.hardware.telephony.gsm.xml \
    %android.hardware.telephony.cdma.xml \
    %sensitive_pn.xml \
    %apns-conf.xml,\
    $(PRODUCT_COPY_FILES))

PRODUCT_SYSTEM_DEFAULT_PROPERTIES += \
    ro.radio.noril=true

# Vendor blobs
$(call inherit-product-if-exists, vendor/sony/tubass/tubass-vendor.mk)
