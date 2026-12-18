# Copyright (C) 2019 The LineageOS Project
# Adapted for NusantaraProject-ROM 10 LTS (Pure Vanilla)

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base.mk)

# Inherit from dreamlte device
$(call inherit-product, device/samsung/dreamlte/device.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit Nusantara common phone configuration (Pure Vanilla: USE_GAPPS/USE_MICROG unset)
$(call inherit-product, vendor/nusantara/config/common_full_phone.mk)

# Device identifier. This must come after all inclusions
PRODUCT_DEVICE := dreamlte
PRODUCT_NAME := nad_dreamlte
PRODUCT_BRAND := samsung
PRODUCT_MODEL := SM-G950F
PRODUCT_MANUFACTURER := samsung

PRODUCT_GMS_CLIENTID_BASE := android-samsung

# Coherent Android 10 SM-G950F identifiers
PRODUCT_BUILD_PROP_OVERRIDES += \
    PRODUCT_NAME=dreamltexx \
    PRIVATE_BUILD_DESC="dreamltexx-user 9 PPR1.180610.011 G950FXXUCDUD1 release-keys"

BUILD_FINGERPRINT := samsung/dreamltexx/dreamlte:9/PPR1.180610.011/G950FXXUCDUD1:user/release-keys

# Boot animation resolution supported by vendor/themes
TARGET_BOOT_ANIMATION_RES := 1440

# Maintainer identity & curated changelog
PRODUCT_SYSTEM_DEFAULT_PROPERTIES += \
    ro.nad.maintainer=@admsoloraya

PRODUCT_COPY_FILES += \
    device/samsung/dreamlte/Changelog.txt:$(TARGET_COPY_OUT_SYSTEM)/etc/Changelog.txt
