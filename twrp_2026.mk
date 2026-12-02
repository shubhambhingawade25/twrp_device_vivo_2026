#
# Copyright (C) 2026 The TeamWin Recovery Project
#
# SPDX-License-Identifier: Apache-2.0
#

$(call inherit-product, device/vivo/2026/device.mk)
$(call inherit-product, vendor/twrp/config/common.mk)

PRODUCT_DEVICE := 2026
PRODUCT_NAME := twrp_2026
PRODUCT_BRAND := vivo
PRODUCT_MODEL := vivo Y20s
PRODUCT_MANUFACTURER := vivo

PRODUCT_GMS_CLIENTID_BASE := android-vivo

PRODUCT_BUILD_PROP_OVERRIDES += \
    PRIVATE_BUILD_DESC="2026-user 10 QP1A.190711.020 compiler02222049 release-keys"

BUILD_FINGERPRINT := vivo/2026/2026:10/QP1A.190711.020/compiler02222049:user/release-keys
