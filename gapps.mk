# Google apps and services preinstalled as presigned APKs.

# Settings' Emergency dashboard queries com.android.emergency.gesture, but the
# non-telephony pvhk4 product does not pull in EmergencyInfo by default.
# EmergencyInfo is platform-signed and installs its own system_ext allowlist.

# Products selecting Pixel Launcher also inherit pixel_launcher.mk.

PRODUCT_PACKAGE_OVERLAYS += vendor/google/gapps/overlay

PRODUCT_COPY_FILES += \
    vendor/google/gapps/fonts_customization.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/fonts_customization.xml \
    external/robolectric/nativeruntime/src/main/resources/fonts/GoogleSansClock-Regular.ttf:$(TARGET_COPY_OUT_PRODUCT)/fonts/GoogleSansClock-Regular.ttf

# Play Store uses this to identify the client.
PRODUCT_PROPERTY_OVERRIDES += ro.com.google.clientidbase=android-zendroid
PRODUCT_SOONG_NAMESPACES += vendor/google/gapps

PRODUCT_PACKAGES += \
    PlayBooksPrebuilt \
    CalendarGooglePrebuilt \
    Chrome \
    Drive \
    GoogleContacts \
    GoogleKeepPrebuilt \
    GoogleTTS \
    LatinIMEGooglePrebuilt \
    MarkupGoogle_v2 \
    Maps \
    Photos \
    PrebuiltDeskClockGoogle \
    PrebuiltGmail \
    SoundPickerPrebuilt \
    TrichromeLibrary \
    YouTube \
    YouTubeMusicPrebuilt \
    Talkback \
    ConfigUpdater \
    GoogleHomePrebuilt \
    GoogleOneTimeInitializer \
    GoogleRestorePrebuilt \
    PartnerSetupPrebuilt \
    Phonesky \
    PrebuiltGmsCore \
    Velvet \
    WellbeingPrebuilt \
    GoogleFeedback \
    GoogleServicesFramework \
    WallpaperPickerGoogleRelease \
    TagGoogle \
    EmergencyInfo \
    Provision

# JNI sidecars extracted from the APKs above.
PRODUCT_PACKAGES += \
    GappsNative_GoogleContacts_libandroidx_graphics_path \
    GappsNative_GoogleContacts_libdatastore_shared_counter \
    GappsNative_GoogleHomePrebuilt_libWeaveDeviceManager \
    GappsNative_GoogleHomePrebuilt_libandroidx_graphics_path \
    GappsNative_GoogleHomePrebuilt_libaudioplayer \
    GappsNative_GoogleHomePrebuilt_libframesequence \
    GappsNative_GoogleHomePrebuilt_libgha_shared_native \
    GappsNative_GoogleHomePrebuilt_libopuscodec \
    GappsNative_GoogleHomePrebuilt_libspeexcodec \
    GappsNative_GoogleKeepPrebuilt_libsketchology_native \
    GappsNative_MarkupGoogle_v2_libgraphics_core \
    GappsNative_MarkupGoogle_v2_libsdf_generator_jni \
    GappsNative_MarkupGoogle_v2_libsketchology_native \
    GappsNative_PrebuiltGmail_libandroidx_graphics_path \
    GappsNative_PrebuiltGmail_libfilterframework_jni \
    GappsNative_PrebuiltGmail_libframesequence \
    GappsNative_PrebuiltGmail_libimage_processing_util_jni \
    GappsNative_PrebuiltGmail_libnative_crash_handler_jni \
    GappsNative_PrebuiltGmail_libsurface_util_jni \
    GappsNative_PrebuiltGmail_libvideochat_jni \
    GappsNative_YouTube_libGfxPluginCardboard_only_gles2 \
    GappsNative_YouTube_libaffinityconfigurator \
    GappsNative_YouTube_libannexbtoavcc \
    GappsNative_YouTube_libavif_android \
    GappsNative_YouTube_libcardboard_sdk_jni \
    GappsNative_YouTube_libcronet_134_0_6986_0 \
    GappsNative_YouTube_libdav1dJNI \
    GappsNative_YouTube_libdrishti_jni_native \
    GappsNative_YouTube_libelements \
    GappsNative_YouTube_libelements2 \
    GappsNative_YouTube_libenvoy_jni \
    GappsNative_YouTube_libfaceviewer_jni_native \
    GappsNative_YouTube_libfilterframework_jni \
    GappsNative_YouTube_libframesequence \
    GappsNative_YouTube_libgoogle3 \
    GappsNative_YouTube_libgvr_audio \
    GappsNative_YouTube_libimage_processing_util_jni \
    GappsNative_YouTube_libjingle_peerconnection_so \
    GappsNative_YouTube_libmemorymappedbufferjni \
    GappsNative_YouTube_libnative_crash_handler_jni \
    GappsNative_YouTube_libnative_deps \
    GappsNative_YouTube_libnativecrashdetectorutil \
    GappsNative_YouTube_libopusV2JNI \
    GappsNative_YouTube_libresampler \
    GappsNative_YouTube_libsurface_util_jni \
    GappsNative_YouTube_libvpx \
    GappsNative_YouTube_libvpxV2JNI

# Privileged-permission allowlists. Each file must live on the same
# partition as the privileged APKs it covers.
PRODUCT_COPY_FILES += \
    vendor/google/gapps/permissions/privapp-permissions-google-p.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/permissions/privapp-permissions-google-p.xml \
    vendor/google/gapps/permissions/privapp-permissions-google-se.xml:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/permissions/privapp-permissions-google-se.xml \
    vendor/google/gapps/permissions/privapp-permissions-google.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/permissions/privapp-permissions-google.xml \
    vendor/google/gapps/permissions/split-permissions-google.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/permissions/split-permissions-google.xml

# Runtime configuration normally shipped with GMS.
PRODUCT_COPY_FILES += \
    vendor/google/gapps/permissions/google.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/sysconfig/google.xml \
    vendor/google/gapps/permissions/google-hiddenapi-package-whitelist.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/sysconfig/google-hiddenapi-package-whitelist.xml \
    vendor/google/gapps/permissions/default-permissions.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/default-permissions/default-permissions.xml \
    vendor/google/gapps/permissions/default-permissions-sdk-google.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/default-permissions/default-permissions-sdk-google.xml
