#
# Copyright (C) 2019-2023 The LineageOS Project
# Copyright (C) 2026 ArrowOS-HK Unofficial (@admsoloraya)
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
# http://www.apache.org/licenses/LICENSE-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit from dreamlte device
$(call inherit-product, device/samsung/dreamlte/device.mk)

# Inherit common ArrowOS-HK configuration
DEVICE_MAINTAINER := @admsoloraya
DEVICE_MAINTAINER_LINK := https://t.me/admsoloraya

# iOS 27 iPhone Duo static overlays (FIRST = highest priority in Soong aapt2 over vendor/arrow overlays; dreamlte-only)
PRODUCT_PACKAGE_OVERLAYS += device/samsung/dreamlte/overlay
PRODUCT_ENFORCE_RRO_EXCLUDED_OVERLAYS += device/samsung/dreamlte/overlay

$(call inherit-product, vendor/arrow/config/common.mk)

# Device identifier
PRODUCT_DEVICE := dreamlte
PRODUCT_NAME := arrow_dreamlte
PRODUCT_BRAND := samsung
PRODUCT_MODEL := SM-G950F
PRODUCT_MANUFACTURER := samsung

PRODUCT_GMS_CLIENTID_BASE := android-samsung

# Certified stock SM-G950F Pie identifiers
PRODUCT_BUILD_PROP_OVERRIDES += \
    PRODUCT_NAME=dreamltexx \
    PRIVATE_BUILD_DESC="dreamltexx-user 9 PPR1.180610.011 G950FXXUCDUD1 release-keys"

BUILD_FINGERPRINT := samsung/dreamltexx/dreamlte:9/PPR1.180610.011/G950FXXUCDUD1:user/release-keys



# Sign user builds with private release keys if present
-include vendor/arrow-priv/keys/keys.mk

