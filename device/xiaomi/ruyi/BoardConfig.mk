# Board configuration for Xiaomi MIX Flip (ruyi)
# WARNING: skeleton with placeholders. Do NOT build/flash until every
# TODO is replaced with values verified from stock firmware / device info.

DEVICE_PATH := device/xiaomi/ruyi

# Architecture (SM8650)
TARGET_ARCH := arm64
TARGET_ARCH_VARIANT := armv8-a-branchprot
TARGET_CPU_ABI := arm64-v8a
TARGET_CPU_ABI2 :=
TARGET_CPU_VARIANT := generic
TARGET_CPU_VARIANT_RUNTIME := kryo300

TARGET_2ND_ARCH := arm
TARGET_2ND_ARCH_VARIANT := armv8-a
TARGET_2ND_CPU_ABI := armeabi-v7a
TARGET_2ND_CPU_ABI2 := armeabi
TARGET_2ND_CPU_VARIANT := generic
TARGET_2ND_CPU_VARIANT_RUNTIME := cortex-a75

# Bootloader / platform
TARGET_BOOTLOADER_BOARD_NAME := pineapple
TARGET_BOARD_PLATFORM := pineapple
TARGET_NO_BOOTLOADER := true

# Kernel
# TODO: point to the verified kernel source branch and defconfig for ruyi.
# BOARD_KERNEL_IMAGE_NAME := Image
# TARGET_KERNEL_SOURCE := kernel/xiaomi/sm8650
# TARGET_KERNEL_CONFIG := ruyi_defconfig

# Partitions
# TODO: fill from stock super layout (lpdump / collect-device-info output).
# BOARD_SUPER_PARTITION_SIZE :=
# BOARD_SUPER_PARTITION_GROUPS := qti_dynamic_partitions
# BOARD_QTI_DYNAMIC_PARTITIONS_PARTITION_LIST := system system_ext product vendor odm
# BOARD_QTI_DYNAMIC_PARTITIONS_SIZE :=

# A/B
AB_OTA_UPDATER := true
AB_OTA_PARTITIONS += \
    boot \
    dtbo \
    init_boot \
    odm \
    product \
    system \
    system_ext \
    vbmeta \
    vbmeta_system \
    vendor \
    vendor_boot \
    vendor_dlkm

# AVB
# TODO: configure vbmeta signing for custom builds; never relock on mismatch.
# BOARD_AVB_ENABLE := true

# Recovery
TARGET_RECOVERY_PIXEL_FORMAT := RGBX_8888
# TODO: TARGET_RECOVERY_FSTAB := $(DEVICE_PATH)/rootdir/etc/fstab.qcom

# Vendor
BOARD_VENDORIMAGE_FILE_SYSTEM_TYPE := ext4
TARGET_COPY_OUT_VENDOR := vendor
BOARD_ODMIMAGE_FILE_SYSTEM_TYPE := ext4
TARGET_COPY_OUT_ODM := odm

# SELinux
# TODO: add device sepolicy once HAL list is known.
# BOARD_VENDOR_SEPOLICY_DIRS += $(DEVICE_PATH)/sepolicy/vendor
