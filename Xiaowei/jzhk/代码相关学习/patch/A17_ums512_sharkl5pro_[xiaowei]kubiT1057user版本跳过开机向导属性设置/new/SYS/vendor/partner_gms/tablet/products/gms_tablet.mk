###############################################################################
# GMS home folder location
# Note: we cannot use $(my-dir) in this makefile
ANDROID_PARTNER_GMS_HOME := vendor/partner_gms

include $(ANDROID_PARTNER_GMS_HOME)/products/gms.mk

FEATURES.PRODUCT_PACKAGE_OVERLAYS += $(ANDROID_PARTNER_GMS_HOME)/unisoc_conf/overlay/gms_overlay_unisoc

PRODUCT_PRODUCT_PROPERTIES := $(filter-out ro.setupwizard.rotation_locked=true,$(PRODUCT_PRODUCT_PROPETIES))

PRODUCT_PACKAGES_REMOVE += \
    AndroidAutoStub \
    GmsSampleIntegration \
    GWP\

PRODUCT_PACKAGES += \
    gms_express_feature \
    GmsConfigOverlayVelvet \
    3G_RAM_installable_config\
    privapp_permissions_google_tablet_product

# GMS optional application packages
PRODUCT_PACKAGES += \
    YouTubeKids \
    FindMyDevice \
    Books \
    PlayGames \
    GoogleOne

# SPRD bug 2221324 hide DocumentsUI icon in launcher
PRODUCT_PACKAGES += \
    sysconfig_documentsui \

# GMS sample application packages
PRODUCT_PACKAGES += \
    GmsSampleIntegration_Tablet \
	GmsConfigOverlayCommonUnisoc

# Once we add USCPhotosProvider above, we also have to configure these properties below:
PRODUCT_PRODUCT_PROPERTIES += \
    oem_trusted_authority=com.sprd.android.USCPhotosProvider.providers.SpecialTypesProvider \
    oem_trusted_certificate=27196E386B875E76ADF700E7EA84E4C6EEE33DFA

#GPPS
PRODUCT_PACKAGES += \
    privapp_permissions_google_unisoc_product \
    OdadPrebuilt \
    google_unisoc_config \
    GmsConfigOverlayGPPS

# SPRD Applications
PRODUCT_PACKAGES += \
    USCPhotoEdit

# SPRD bug 2770208 add gms version for table project
include $(ANDROID_PARTNER_GMS_HOME)/products/gms_package_version.mk

PRODUCT_PRODUCT_PROPERTIES += \
    ro.setupwizard.rotation_locked=false \
    ro.setupwizard.enable_bypass=true \
    ro.base_build=noah \
    ro.com.google.acsa=true \
    ro.com.google.gmsversion=$(GMS_PACKAGE_VERSION_ID)
