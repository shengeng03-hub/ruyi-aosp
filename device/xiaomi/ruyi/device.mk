# Device configuration for Xiaomi MIX Flip (ruyi)
# Skeleton only. Every entry below needs stock-firmware verification.

DEVICE_PATH := device/xiaomi/ruyi

# Virtual A/B
$(call inherit-product, $(SRC_TARGET_DIR)/product/virtual_ab_ota.mk)

PRODUCT_PACKAGES += \
    update_engine \
    update_engine_sideload \
    update_verifier

# Overlay
DEVICE_PACKAGE_OVERLAYS += $(DEVICE_PATH)/overlay

# TODO: add HAL packages after proprietary-files.txt is populated
# (display, audio, camera, sensors, fingerprint, NFC, power, thermal).

# TODO: copy rootdir files (fstab, init scripts) once extracted from stock.
# PRODUCT_COPY_FILES += \
#     $(DEVICE_PATH)/rootdir/etc/fstab.qcom:$(TARGET_COPY_OUT_VENDOR)/etc/fstab.qcom

# Vendor blobs (generated, not committed)
$(call inherit-product-if-exists, vendor/xiaomi/ruyi/ruyi-vendor.mk)
