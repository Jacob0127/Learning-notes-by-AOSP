# SPDX-FileCopyrightText: 2016-2023 Unisoc (Shanghai) Technologies Co., Ltd
# SPDX-License-Identifier: LicenseRef-Unisoc-General-1.0

$(call md-add, $(call md-path-cur)/logmanager/main.mk)
$(call md-add, $(call md-path-cur)/engineermode/main.mk)
$(call md-add, $(call md-path-cur)/systemui/main.mk)
$(call md-add, $(call md-path-cur)/decoupling/main.mk)
$(call md-add, $(call md-path-cur)/defaultwallpaper/main.mk)
$(call md-add, $(call md-path-cur)/validationtools/main.mk)
$(call md-add, $(call md-path-cur)/sprdautoslt/main.mk)
$(call md-add, $(call md-path-cur)/uasetting/main.mk)
$(call md-add, $(call md-path-cur)/camta/main.mk)
$(call md-add, $(call md-path-cur)/gms_quickstart/main.mk)
$(call md-add, $(call md-path-cur)/audio/main.mk)

# Add for package app overlays
PRODUCT_PACKAGES += packages-app-overlays \
                    UnisocCarrierConfig \
                    DreamSoundRecorder
PRODUCT_PACKAGES_REMOVE += Music

#goodix udfps calibration apk
PRODUCT_PACKAGES += GFDelmarProductTest \
                    UDFPS_installable_config

# Wang RuiLong Add For AgingRecord Start
SYSTEM_EXT_PRIVATE_SEPOLICY_DIRS += \
    device/JzhkOS/sepolicy/common/private
# Wang RuiLong Add For AgingRecord End

PRODUCT_PACKAGES += JzAgingTest
PRODUCT_PACKAGES += PartnerHomepageProvider
