#
# Copyright (C) 2026 Paranoid Android
#
# SPDX-License-Identifier: Apache-2.0
#
# Universal Nothing Camera integration for CMF Phone 1 (Tetris).
# Works across AOSPA, PenguinOS, LineageOS, and other custom ROMs:
#   In device.mk:       $(call inherit-product-if-exists, vendor/nothing/camera/camera.mk)
#   In BoardConfig.mk:  -include vendor/nothing/camera/camera-board.mk
#

PRODUCT_SOONG_NAMESPACES += \
    vendor/nothing/camera

PRODUCT_PACKAGES += \
    NtCamera \
    libcamera_metadata.vendor \
    libexif.vendor \
    android.hardware.graphics.allocator-V1-ndk.vendor \
    android.frameworks.cameraservice.device-V3-ndk.vendor \
    vendor.noth.hardware.camera-service.rc \
    vendor.noth.hardware.camera-service.xml

# VINTF compatibility matrix for vendor.noth.hardware.camera.INtCamService
DEVICE_FRAMEWORK_COMPATIBILITY_MATRIX_FILE += \
    vendor/nothing/camera/vintf/compatibility_matrix.xml

# Camera tuning and feature-config properties
PRODUCT_SYSTEM_EXT_PROPERTIES += \
    com.nothing.camera.supernight.ev.minus=-3 \
    com.nothing.camera.supernight.ev.minusplus=-6 \
    com.nothing.camera.front.supernight.ev.minus=-3 \
    com.nothing.camera.front.supernight.ev.minusplus=-6 \
    com.nothing.camera.singlebokeh.ev.minus=-2 \
    com.nothing.camera.singlebokeh.ev.minusplus=-4 \
    com.nothing.camera.dualbokeh.ev.minus=-2 \
    com.nothing.camera.dualbokeh.ev.minusplus=-4 \
    com.nothing.camera.algo.motion=true \
    com.nothing.camera.blur.processing=true \
    com.nothing.camera.light.spot=true \
    ntcam.cfg.FEATURE_AE_GLOBAL_EXPOSURE_COMPENSATION=true \
    ntcam.cfg.FEATURE_ALL_MODE_SUPPORT_P3_DISPLAY=true \
    ntcam.cfg.FEATURE_NCF_CaptureModeEnable=true \
    ntcam.cfg.FEATURE_SUPPORT_TETRAS_FILTER=true \
    ntcam.cfg.FEATURE_FILTER_ON_HDR=true \
    ntcam.cfg.FEATURE_MEDIA_CAMERA_NIGHTSHOT_SUPPORTED=true \
    ntcam.cfg.FEATURE_CAMERA_SUPER_NIGHT_LITE=true \
    ntcam.cfg.FEATURE_SUPER_NIGHT_LITE_SHOW_ANIM=true \
    ntcam.cfg.REAR_BEAUTY=true \
    ntcam.cfg.FEATURE_CAMERA_VIDEO_1080P_BITRATE=30000000 \
    ntcam.cfg.FEATURE_CAMERA_VIDEO_4K_BITRATE=80000000 \
    ntcam.cfg.FEATURE_AIMOON_SUPPORT=true \
    ntcam.cfg.FEATURE_CAMERA_AI_MOON=2 \
    ntcam.cfg.FEATURE_MOON_ZOOM_THRESHOLD=10 \
    ntcam.cfg.FEATURE_AI_MOON_TUNING_MODE=22

# Copy deduplicated camera HAL binary, algorithm nodes, libraries, configs, and AI models
$(call inherit-product, vendor/nothing/camera/camera-vendor.mk)
