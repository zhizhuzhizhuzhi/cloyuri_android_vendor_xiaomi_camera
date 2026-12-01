#
# Copyright (C) 2023-2026 Paranoid Android / CloyuriOS
# SPDX-License-Identifier: Apache-2.0
#

CAMERA_PACKAGE_NAME := com.android.camera

# Overlays
PRODUCT_PACKAGES += \
    MiuiCameraOverlayLeicaed

# Permissions & Public Libraries
PRODUCT_COPY_FILES += \
    vendor/xiaomi/camera/configs/permissions/default-permissions-miuicamera.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/default-permissions/default-permissions-miuicamera.xml \
    vendor/xiaomi/camera/configs/permissions/miuicamera-hiddenapi-package-whitelist.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/sysconfig/miuicamera-hiddenapi-package-whitelist.xml \
    vendor/xiaomi/camera/configs/permissions/privapp-permissions-miuicamera.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/permissions/privapp-permissions-miuicamera.xml \
    vendor/xiaomi/camera/configs/public.libraries-xiaomi.txt:$(TARGET_COPY_OUT_SYSTEM)/etc/public.libraries-xiaomi.txt

# Properties (AOSPA style for Xiaomi Leica Camera on fuxi)
PRODUCT_SYSTEM_PROPERTIES += \
    persist.vendor.camera.privapp.list=org.codeaurora.snapcam,com.android.camera \
    persist.camera.privapp.list=org.codeaurora.snapcam,com.android.camera \
    vendor.camera.aux.packagelist=org.codeaurora.snapcam,com.android.camera \
    ro.com.google.lens.oem_camera_package=com.android.camera \
    ro.hardware.camera=xiaomi \
    ro.miui.build.region=global \
    ro.miui.notch=1 \
    ro.miui.ui.version.name=V816 \
    ro.miui.ui.version.code=816 \
    ro.product.mod_device=fuxi_global

$(call inherit-product, vendor/xiaomi/camera/camera-vendor.mk)
