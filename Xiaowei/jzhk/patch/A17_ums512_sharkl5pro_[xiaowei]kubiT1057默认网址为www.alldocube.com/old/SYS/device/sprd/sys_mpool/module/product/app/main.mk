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

# Wang RuiLong Add For BatterHealth Start
# Wang RuiLong Add For AgingRecord Start
SYSTEM_EXT_PRIVATE_SEPOLICY_DIRS += \
    device/JzhkOS/sepolicy/common/private
# Wang RuiLong Add For AgingRecord End
# Wang RuiLong Add For BatterHealth End

PRODUCT_PACKAGES += JzAgingTest
PRODUCT_PACKAGES += JzhkTorch
PRODUCT_PACKAGES += compass

# xupei add for yunji_thirdAPP Start
PRODUCT_PACKAGES += GameCenter

#Market
PRODUCT_SYSTEM_PROPERTIES += \
    ro.mplanet.patch.version=1.1.1 \
    ro.mplanet.patch.channel=YJ69MK01
PRODUCT_PACKAGES += Market

#TapPic
PRODUCT_PACKAGES += TapPic

#Phone Master
PRODUCT_PACKAGES += phonemanager \
                    phonemaster

#MonitorStandalone(SDK)
PRODUCT_PACKAGES += MonitorStandalone \
                    privapp-permissions-monitor-host \
                    default-permissions-monitor-host \
                    sysconfig-monitor-host

# Facebook && Instagram
# Meta Facebook & Instagram start
PRODUCT_PACKAGES += facebook
PRODUCT_PACKAGES += instagram
PRODUCT_PACKAGES += facebook-appmanager
PRODUCT_PACKAGES += facebook-installer
PRODUCT_PACKAGES += facebook-services
PRODUCT_PACKAGES += appmanager.conf
PRODUCT_PACKAGES += privapp-permissions-meta.xml
PRODUCT_PACKAGES += default-permissions-meta.xml
PRODUCT_PACKAGES += meta-hiddenapi-package-allowlist.xml
# Meta Facebook & Instagram end

# LinkedIn
PRODUCT_PACKAGES += LinkedIn

# BlockBlast
PRODUCT_PACKAGES += BlockBlast
# xupei add for yunji_thirdAPP End
