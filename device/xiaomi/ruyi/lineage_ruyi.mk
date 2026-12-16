# Product definition for Xiaomi MIX Flip (ruyi)
# Skeleton only: values must be verified against stock firmware before building.

$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# TODO: inherit the SM8650 common tree once it is selected and verified.
# $(call inherit-product, device/xiaomi/sm8650-common/common.mk)

$(call inherit-product, device/xiaomi/ruyi/device.mk)

PRODUCT_NAME := lineage_ruyi
PRODUCT_DEVICE := ruyi
PRODUCT_MANUFACTURER := Xiaomi
PRODUCT_BRAND := Xiaomi
PRODUCT_MODEL := Xiaomi MIX Flip

PRODUCT_GMS_CLIENTID_BASE := android-xiaomi
