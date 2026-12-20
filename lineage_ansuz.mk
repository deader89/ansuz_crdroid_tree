#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit from device makefile.
$(call inherit-product, device/volla/ansuz/device.mk)

# Inherit some common crDroid/LineageOS stuff.
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

# MicroG (disabled to allow flashing real GApps without signature conflicts)
# $(call inherit-product-if-exists, vendor/partner_gms/products/gms.mk)

TARGET_BOOT_ANIMATION_RES := 1080
TARGET_FACE_UNLOCK_SUPPORTED := true
TARGET_BUILD_DEVICE_AS_WEBCAM := true

PRODUCT_NAME := lineage_ansuz
PRODUCT_DEVICE := ansuz
PRODUCT_MANUFACTURER := Volla
PRODUCT_BRAND := Volla
PRODUCT_MODEL := Volla Phone Plinius Plus

PRODUCT_GMS_CLIENTID_BASE := android-volla

TARGET_AVB_DISABLE_DM_VERITY := true

PRODUCT_BUILD_PROP_OVERRIDES += \
    DeviceName=ansuz \
    BuildDesc="shiba-user 16 BP4A.251205.006 14401865 release-keys" \
    BuildFingerprint=google/shiba/shiba:16/BP4A.251205.006/14401865:user/release-keys
