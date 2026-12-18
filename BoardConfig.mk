#
# BoardConfig.mk - Sony Xperia XA (tubass / F3111)
# LineageOS 16.0 (Android 9.0 Pie), MT6755, non-Treble (legacy system/vendor)
#

DEVICE_PATH := device/sony/tubass

# Platform
TARGET_BOARD_PLATFORM := mt6755
BOARD_HAS_MTK_HARDWARE := true
MTK_HARDWARE := true
TARGET_NO_BOOTLOADER := true
TARGET_BOOTLOADER_BOARD_NAME := mt6755

# Architecture
TARGET_ARCH := arm64
TARGET_ARCH_VARIANT := armv8-a
TARGET_CPU_ABI := arm64-v8a
TARGET_CPU_ABI2 :=
TARGET_CPU_VARIANT := cortex-a53
TARGET_2ND_ARCH := arm
TARGET_2ND_ARCH_VARIANT := armv8-a
TARGET_2ND_CPU_ABI := armeabi-v7a
TARGET_2ND_CPU_ABI2 := armeabi
TARGET_2ND_CPU_VARIANT := cortex-a53
TARGET_USES_64_BIT_BINDER := true

# Kernel (Sony 3.18 MT6755 base)
BOARD_KERNEL_IMAGE_NAME := Image.gz-dtb
BOARD_KERNEL_BASE := 0x40078000
BOARD_KERNEL_PAGESIZE := 2048
BOARD_RAMDISK_OFFSET := 0x04f88000
BOARD_SECOND_OFFSET := 0x00e88000
BOARD_TAGS_OFFSET := 0x03f88000
BOARD_MKBOOTIMG_ARGS := --board 1465391499 --ramdisk_offset $(BOARD_RAMDISK_OFFSET) --second_offset $(BOARD_SECOND_OFFSET) --tags_offset $(BOARD_TAGS_OFFSET)
BOARD_KERNEL_CMDLINE := bootopt=64S3,32N2,64N2 androidboot.selinux=permissive androidboot.hardware=mt6755
TARGET_KERNEL_ARCH := arm64
TARGET_KERNEL_HEADER_ARCH := arm64
TARGET_KERNEL_SOURCE := kernel/sony/tubass
TARGET_KERNEL_CONFIG := tubass_defconfig
TARGET_KERNEL_CROSS_COMPILE_PREFIX := aarch64-linux-android-
# Sony 3.18 kbuild predates GCC 10's -fno-common default; restore common symbols
# for host tools such as scripts/dtc/dtc on modern build hosts.
TARGET_KERNEL_ADDITIONAL_FLAGS := HOSTCFLAGS=-fcommon
# Kernel has CONFIG_RD_GZIP=y only (no RD_LZMA). Use default gzip ramdisks.
# LZMA_RAMDISK_TARGETS := boot,recovery

# Partitions (Sony Xperia XA F3111, no vendor partition)
BOARD_BOOTIMAGE_PARTITION_SIZE := 16777216
BOARD_RECOVERYIMAGE_PARTITION_SIZE := 16777216
BOARD_CACHEIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_CACHEIMAGE_PARTITION_SIZE := 268435456
BOARD_SYSTEMIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_SYSTEMIMAGE_PARTITION_SIZE := 2793406464
BOARD_USERDATAIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_USERDATAIMAGE_PARTITION_SIZE := 12213813248
BOARD_FLASH_BLOCK_SIZE := 131072
BOARD_HAS_LARGE_FILESYSTEM := true
TARGET_USERIMAGES_USE_EXT4 := true
TARGET_USERIMAGES_USE_F2FS := true

# Non-Treble / legacy vendor-in-system
TARGET_COPY_OUT_VENDOR := system/vendor
PRODUCT_FULL_TREBLE_OVERRIDE := false
# Legacy (non-Treble) layout: keep PRODUCT_DEFAULT_PROPERTY_OVERRIDES in the
# ramdisk /default.prop instead of /vendor/default.prop. Otherwise ro.zygote
# is not set when init expands "import /init.${ro.zygote}.rc".
BOARD_PROPERTY_OVERRIDES_SPLIT_ENABLED := false

# Boot animation: tiny prebuilt zip avoids host ImageMagick dependency.
TARGET_BOOTANIMATION := $(DEVICE_PATH)/prebuilt/bootanimation.zip

# Display / Graphics (MT6755 / Mali-T860MP2)
USE_OPENGL_RENDERER := true
NUM_FRAMEBUFFER_SURFACE_BUFFERS := 3
TARGET_RUNNING_WITHOUT_SYNC_FRAMEWORK := true
TARGET_FORCE_HWC_FOR_VIRTUAL_DISPLAYS := true
MAX_VIRTUAL_DISPLAY_DIMENSION := 1
PRESENT_TIME_OFFSET_FROM_VSYNC_NS := 0
MTK_HWC_SUPPORT := yes
MTK_HWC_VERSION := 1.5.0
TARGET_USES_HWC2 := false
VSYNC_EVENT_PHASE_OFFSET_NS := 0
SF_VSYNC_EVENT_PHASE_OFFSET_NS := 0

# Audio (MT6351 codec)
USE_XML_AUDIO_POLICY_CONF := 1

# Wi-Fi (MediaTek MT6630 WCN combo via wmtWifi / mt66xx)
WPA_SUPPLICANT_VERSION := VER_0_8_X
BOARD_HOSTAPD_DRIVER := NL80211
BOARD_HOSTAPD_PRIVATE_LIB := lib_driver_cmd_mt66xx
BOARD_WPA_SUPPLICANT_DRIVER := NL80211
BOARD_WPA_SUPPLICANT_PRIVATE_LIB := lib_driver_cmd_mt66xx
WIFI_DRIVER_FW_PATH_PARAM := /dev/wmtWifi
WIFI_DRIVER_FW_PATH_STA := STA
WIFI_DRIVER_FW_PATH_AP := AP
WIFI_DRIVER_FW_PATH_P2P := P2P
WIFI_DRIVER_STATE_CTRL_PARAM := /dev/wmtWifi
WIFI_DRIVER_STATE_ON := 1
WIFI_DRIVER_STATE_OFF := 0
WIFI_HIDL_FEATURE_DISABLE_AP_MAC_RANDOMIZATION := true

# Bluetooth (MT6630 combo)
BOARD_HAVE_BLUETOOTH := true
BOARD_HAVE_BLUETOOTH_MTK := true
BOARD_BLUETOOTH_BDROID_BUILDCFG_INCLUDE_DIR := $(DEVICE_PATH)/bluetooth

# Telephony disabled: no RIL/modem/call/SMS/LTE stack in this build.
BOARD_HAS_NO_TELEPHONY := true
BOARD_PROVIDES_RILD := false
ENABLE_VENDOR_RIL_SERVICE := false

# Recovery
TARGET_RECOVERY_FSTAB := $(DEVICE_PATH)/rootdir/fstab.mt6755

# SELinux
BOARD_SEPOLICY_DIRS += $(DEVICE_PATH)/sepolicy
# Permissive bringup for LOS 16.0 port
SELINUX_IGNORE_NEVERALLOWS := true

# HIDL (Pie-era manifests live in configs/)
DEVICE_MANIFEST_FILE := $(DEVICE_PATH)/configs/manifest.xml
# DEVICE_MATRIX_FILE intentionally left to framework default for bringup

# Shims (legacy MTK blobs) - populate as needed during HAL bringup
# TARGET_LD_SHIM_LIBS +=

# System properties
TARGET_SYSTEM_PROP += $(DEVICE_PATH)/system.prop

# Misc
TARGET_OTA_ASSERT_DEVICE := tubass,tuba,F3111,F3113
BOARD_USES_FULL_RECOVERY_IMAGE := true
