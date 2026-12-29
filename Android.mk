LOCAL_PATH := $(call my-dir)

# Install a presigned Google APK without touching its bytes.
# Args: module, source APK, partition (PRODUCT|SYSTEM_EXT|SYSTEM),
#       privileged (true|false), overrides, optional uses-libraries, required modules.
define gapps-install-presigned-app
include $(CLEAR_VARS)
LOCAL_MODULE := $(1)
LOCAL_MODULE_CLASS := APPS
LOCAL_MODULE_TAGS := optional
LOCAL_MODULE_STEM := $(notdir $(2))
LOCAL_INSTALLED_MODULE_STEM := $(notdir $(2))
LOCAL_SRC_FILES := $(2)
LOCAL_CERTIFICATE := PRESIGNED
LOCAL_DEX_PREOPT := false
ifeq ($(3),PRODUCT)
LOCAL_PRODUCT_MODULE := true
else ifeq ($(3),SYSTEM_EXT)
LOCAL_SYSTEM_EXT_MODULE := true
endif
ifeq ($(4),true)
LOCAL_PRIVILEGED_MODULE := true
endif
LOCAL_OVERRIDES_PACKAGES := $(5)
LOCAL_REPLACE_PREBUILT_APK_INSTALLED := $$(LOCAL_PATH)/$(2)

LOCAL_OPTIONAL_USES_LIBRARIES := $(strip $(6))
LOCAL_REQUIRED_MODULES := $(strip $(7))
include $(BUILD_PREBUILT)
endef

# ---------------------------------------------------------------------------
# product/app
# ---------------------------------------------------------------------------
$(eval $(call gapps-install-presigned-app,PlayBooksPrebuilt,prebuilts/product/app/PlayBooksPrebuilt/PlayBooksPrebuilt.apk,PRODUCT,false,,org.apache.http.legacy androidx.window.extensions androidx.window.sidecar))
$(eval $(call gapps-install-presigned-app,CalendarGooglePrebuilt,prebuilts/product/app/CalendarGooglePrebuilt/CalendarGooglePrebuilt.apk,PRODUCT,false,Calendar,org.apache.http.legacy androidx.window.extensions androidx.window.sidecar))
$(eval $(call gapps-install-presigned-app,Chrome,prebuilts/product/app/Chrome/Chrome.apk,PRODUCT,false,Browser2))
$(eval $(call gapps-install-presigned-app,Drive,prebuilts/product/app/Drive/Drive.apk,PRODUCT,false,,org.apache.http.legacy androidx.window.extensions androidx.window.sidecar))
$(eval $(call gapps-install-presigned-app,GoogleContacts,prebuilts/product/app/GoogleContacts/GoogleContacts.apk,PRODUCT,false,Contacts,org.apache.http.legacy androidx.window.extensions androidx.window.sidecar))
$(eval $(call gapps-install-presigned-app,GoogleKeepPrebuilt,prebuilts/product/app/GoogleKeepPrebuilt/GoogleKeepPrebuilt.apk,PRODUCT,false,,org.apache.http.legacy androidx.window.extensions androidx.window.sidecar))
$(eval $(call gapps-install-presigned-app,GoogleTTS,prebuilts/product/app/GoogleTTS/GoogleTTS.apk,PRODUCT,false,,androidx.window.extensions androidx.window.sidecar))
$(eval $(call gapps-install-presigned-app,LatinIMEGooglePrebuilt,prebuilts/product/app/LatinIMEGooglePrebuilt/LatinIMEGooglePrebuilt.apk,PRODUCT,false,LatinIME,androidx.window.extensions androidx.window.sidecar))
$(eval $(call gapps-install-presigned-app,MarkupGoogle_v2,prebuilts/product/app/MarkupGoogle_v2/MarkupGoogle_v2.apk,PRODUCT,false,))
$(eval $(call gapps-install-presigned-app,Maps,prebuilts/product/app/Maps/Maps.apk,PRODUCT,false,,org.apache.http.legacy android.ext.adservices androidx.window.extensions androidx.window.sidecar))
$(eval $(call gapps-install-presigned-app,Photos,prebuilts/product/app/Photos/Photos.apk,PRODUCT,false,Gallery2,com.google.android.chromeos org.apache.http.legacy wear-sdk androidx.window.extensions androidx.window.sidecar))
$(eval $(call gapps-install-presigned-app,PrebuiltDeskClockGoogle,prebuilts/product/app/PrebuiltDeskClockGoogle/PrebuiltDeskClockGoogle.apk,PRODUCT,false,DeskClock,org.apache.http.legacy androidx.window.extensions androidx.window.sidecar))
$(eval $(call gapps-install-presigned-app,PrebuiltGmail,prebuilts/product/app/PrebuiltGmail/PrebuiltGmail.apk,PRODUCT,false,,org.apache.http.legacy android.ext.adservices androidx.window.extensions androidx.window.sidecar))
$(eval $(call gapps-install-presigned-app,SoundPickerPrebuilt,prebuilts/product/app/SoundPickerPrebuilt/SoundPickerPrebuilt.apk,PRODUCT,false,SoundPicker,android.ext.adservices androidx.window.extensions androidx.window.sidecar))
$(eval $(call gapps-install-presigned-app,TrichromeLibrary,prebuilts/product/app/TrichromeLibrary/TrichromeLibrary.apk,PRODUCT,false,))
$(eval $(call gapps-install-presigned-app,YouTube,prebuilts/product/app/YouTube/YouTube.apk,PRODUCT,false,,org.apache.http.legacy android.ext.adservices androidx.window.extensions androidx.window.sidecar))
$(eval $(call gapps-install-presigned-app,YouTubeMusicPrebuilt,prebuilts/product/app/YouTubeMusicPrebuilt/YouTubeMusicPrebuilt.apk,PRODUCT,false,Music,org.apache.http.legacy android.ext.adservices androidx.window.extensions androidx.window.sidecar))
$(eval $(call gapps-install-presigned-app,Talkback,prebuilts/product/app/talkback/talkback.apk,PRODUCT,false,,androidx.window.extensions androidx.window.sidecar))

# ---------------------------------------------------------------------------
# product/priv-app
# ---------------------------------------------------------------------------
$(eval $(call gapps-install-presigned-app,ConfigUpdater,prebuilts/product/priv-app/ConfigUpdater/ConfigUpdater.apk,PRODUCT,true,))
$(eval $(call gapps-install-presigned-app,GoogleHomePrebuilt,prebuilts/product/priv-app/GoogleHomePrebuilt/GoogleHomePrebuilt.apk,PRODUCT,true,,org.apache.http.legacy android.ext.adservices androidx.window.extensions androidx.window.sidecar))
$(eval $(call gapps-install-presigned-app,GoogleOneTimeInitializer,prebuilts/product/priv-app/GoogleOneTimeInitializer/GoogleOneTimeInitializer.apk,PRODUCT,true,))
$(eval $(call gapps-install-presigned-app,GoogleRestorePrebuilt,prebuilts/product/priv-app/GoogleRestorePrebuilt-v717308/GoogleRestorePrebuilt-v717308.apk,PRODUCT,true,,androidx.window.extensions androidx.window.sidecar))
$(eval $(call gapps-install-presigned-app,PartnerSetupPrebuilt,prebuilts/product/priv-app/PartnerSetupPrebuilt/PartnerSetupPrebuilt.apk,PRODUCT,true,,org.apache.http.legacy))
$(eval $(call gapps-install-presigned-app,Phonesky,prebuilts/product/priv-app/Phonesky/Phonesky.apk,PRODUCT,true,,org.apache.http.legacy android.ext.adservices androidx.window.extensions androidx.window.sidecar))
$(eval $(call gapps-install-presigned-app,PrebuiltGmsCore,prebuilts/product/priv-app/PrebuiltGmsCore/PrebuiltGmsCore.apk,PRODUCT,true,,org.apache.http.legacy android.ext.adservices com.android.media.remotedisplay com.android.location.provider org.carconnectivity.android.digitalkey.rangingintent org.carconnectivity.android.digitalkey.secureelement org.carconnectivity.android.digitalkey.timesync samsung.uwb wear-sdk androidx.window.extensions androidx.window.sidecar com.google.android.wearable))
$(eval $(call gapps-install-presigned-app,Velvet,prebuilts/product/priv-app/Velvet/Velvet.apk,PRODUCT,true,QuickSearchBox,wear-sdk org.apache.http.legacy com.android.extensions.appfunctions android.ext.adservices androidx.window.extensions androidx.window.sidecar com.android.extensions.xr))
$(eval $(call gapps-install-presigned-app,WellbeingPrebuilt,prebuilts/product/priv-app/WellbeingPrebuilt/WellbeingPrebuilt.apk,PRODUCT,true,,org.apache.http.legacy androidx.window.extensions androidx.window.sidecar))

# ---------------------------------------------------------------------------
# system_ext/priv-app
# ---------------------------------------------------------------------------
$(eval $(call gapps-install-presigned-app,GoogleFeedback,prebuilts/system_ext/priv-app/GoogleFeedback/GoogleFeedback.apk,SYSTEM_EXT,true,,org.apache.http.legacy))
$(eval $(call gapps-install-presigned-app,GoogleServicesFramework,prebuilts/system_ext/priv-app/GoogleServicesFramework/GoogleServicesFramework.apk,SYSTEM_EXT,true,,org.apache.http.legacy androidx.window.extensions androidx.window.sidecar))
$(eval $(call gapps-install-presigned-app,NexusLauncherRelease,prebuilts/system_ext/priv-app/NexusLauncherRelease/NexusLauncherRelease.apk,SYSTEM_EXT,true,Launcher3QuickStep,androidx.window.extensions androidx.window.sidecar))
$(eval $(call gapps-install-presigned-app,WallpaperPickerGoogleRelease,prebuilts/system_ext/priv-app/WallpaperPickerGoogleRelease/WallpaperPickerGoogleRelease.apk,SYSTEM_EXT,true,WallpaperPicker,androidx.window.extensions androidx.window.sidecar org.apache.http.legacy))

# ---------------------------------------------------------------------------
# system/priv-app
# ---------------------------------------------------------------------------
$(eval $(call gapps-install-presigned-app,TagGoogle,prebuilts/system/priv-app/TagGoogle/TagGoogle.apk,SYSTEM,true,Tag))

# ---------------------------------------------------------------------------
# JNI sidecars.
# APKs whose manifest does not set extractNativeLibs="false" need their JNI
# libraries extracted next to the APK; PackageManager does not extract them
# for an un-updated system app.
# Args: module, install subdir, ISA, source APK, ZIP entry.
# ---------------------------------------------------------------------------
define gapps-install-native-lib
include $(CLEAR_VARS)
LOCAL_MODULE := $(1)
LOCAL_MODULE_CLASS := ETC
LOCAL_MODULE_TAGS := optional
LOCAL_PRODUCT_MODULE := true
LOCAL_MODULE_PATH := $$(TARGET_OUT_PRODUCT)/$(2)/lib/$(3)
LOCAL_MODULE_STEM := $(notdir $(5))
LOCAL_PREBUILT_MODULE_FILE := $$(call intermediates-dir-for,ETC,$(1))/extracted/$(notdir $(5))
$$(LOCAL_PREBUILT_MODULE_FILE): PRIVATE_GAPPS_APK := $$(LOCAL_PATH)/$(4)
$$(LOCAL_PREBUILT_MODULE_FILE): PRIVATE_GAPPS_ENTRY := $(5)
$$(LOCAL_PREBUILT_MODULE_FILE): $$(LOCAL_PATH)/$(4)
	@mkdir -p $$(@D)
	unzip -p $$(PRIVATE_GAPPS_APK) $$(PRIVATE_GAPPS_ENTRY) > $$@
include $(BUILD_PREBUILT)
endef

# Pixel Launcher's search provider and its network companion. The product
# opts into the APKs; their required modules stage the JNI beside each APK.
gapps_asi_apk := prebuilts/product/priv-app/DevicePersonalizationPrebuilt/DevicePersonalizationPrebuilt.apk
gapps_pcs_apk := prebuilts/product/priv-app/DeviceIntelligenceNetworkPrebuilt/DeviceIntelligenceNetworkPrebuilt.apk

gapps_asi_jni := \
    libaiai_native.so \
    libandroidx.graphics.path.so \
    libbarhopper_v2.so \
    libclient_android_jni.so \
    libcpuutils.so \
    libdps_soda_pixel_s_jni.so \
    libim2intent_jni.so \
    libimage_processing_util_jni.so \
    liblang_id_jni_model_less_native.so \
    libmappedcountercacheversionjni.so \
    libmodeleditor-jni.so \
    libparticle-extractor_jni.so \
    libsense.so \
    libsense_nnfp_v3.so \
    libsurface_util_jni.so \
    libtensorflowlite_jni_stable.so \
    libtextclassifier3_jni_aiai.so \
    libtrainingfeatureprocessor_jni_gmscore.so

gapps_pcs_jni := \
    libclient_android_jni.so \
    libpcs_tensorflow_jni.so

gapps_asi_jni_prefix := GappsNative_DevicePersonalizationPrebuilt_
gapps_pcs_jni_prefix := GappsNative_DeviceIntelligenceNetworkPrebuilt_

$(eval $(call gapps-install-presigned-app,DevicePersonalizationPrebuilt,$(gapps_asi_apk),PRODUCT,true,,androidx.window.extensions androidx.window.sidecar,$(addprefix $(gapps_asi_jni_prefix),$(basename $(gapps_asi_jni)))))
$(eval $(call gapps-install-presigned-app,DeviceIntelligenceNetworkPrebuilt,$(gapps_pcs_apk),PRODUCT,true,,androidx.window.extensions androidx.window.sidecar,$(addprefix $(gapps_pcs_jni_prefix),$(basename $(gapps_pcs_jni)))))

$(foreach lib,$(gapps_asi_jni),$(eval $(call gapps-install-native-lib,$(gapps_asi_jni_prefix)$(basename $(lib)),priv-app/DevicePersonalizationPrebuilt,x86_64,$(gapps_asi_apk),lib/x86_64/$(lib))))
$(foreach lib,$(gapps_pcs_jni),$(eval $(call gapps-install-native-lib,$(gapps_pcs_jni_prefix)$(basename $(lib)),priv-app/DeviceIntelligenceNetworkPrebuilt,x86_64,$(gapps_pcs_apk),lib/x86_64/$(lib))))

$(eval $(call gapps-install-native-lib,GappsNative_GoogleContacts_libandroidx_graphics_path,app/GoogleContacts,x86_64,prebuilts/product/app/GoogleContacts/GoogleContacts.apk,lib/x86_64/libandroidx.graphics.path.so))
$(eval $(call gapps-install-native-lib,GappsNative_GoogleContacts_libdatastore_shared_counter,app/GoogleContacts,x86_64,prebuilts/product/app/GoogleContacts/GoogleContacts.apk,lib/x86_64/libdatastore_shared_counter.so))
$(eval $(call gapps-install-native-lib,GappsNative_GoogleHomePrebuilt_libWeaveDeviceManager,priv-app/GoogleHomePrebuilt,x86_64,prebuilts/product/priv-app/GoogleHomePrebuilt/GoogleHomePrebuilt.apk,lib/x86_64/libWeaveDeviceManager.so))
$(eval $(call gapps-install-native-lib,GappsNative_GoogleHomePrebuilt_libandroidx_graphics_path,priv-app/GoogleHomePrebuilt,x86_64,prebuilts/product/priv-app/GoogleHomePrebuilt/GoogleHomePrebuilt.apk,lib/x86_64/libandroidx.graphics.path.so))
$(eval $(call gapps-install-native-lib,GappsNative_GoogleHomePrebuilt_libaudioplayer,priv-app/GoogleHomePrebuilt,x86_64,prebuilts/product/priv-app/GoogleHomePrebuilt/GoogleHomePrebuilt.apk,lib/x86_64/libaudioplayer.so))
$(eval $(call gapps-install-native-lib,GappsNative_GoogleHomePrebuilt_libframesequence,priv-app/GoogleHomePrebuilt,x86_64,prebuilts/product/priv-app/GoogleHomePrebuilt/GoogleHomePrebuilt.apk,lib/x86_64/libframesequence.so))
$(eval $(call gapps-install-native-lib,GappsNative_GoogleHomePrebuilt_libgha_shared_native,priv-app/GoogleHomePrebuilt,x86_64,prebuilts/product/priv-app/GoogleHomePrebuilt/GoogleHomePrebuilt.apk,lib/x86_64/libgha_shared_native.so))
$(eval $(call gapps-install-native-lib,GappsNative_GoogleHomePrebuilt_libopuscodec,priv-app/GoogleHomePrebuilt,x86_64,prebuilts/product/priv-app/GoogleHomePrebuilt/GoogleHomePrebuilt.apk,lib/x86_64/libopuscodec.so))
$(eval $(call gapps-install-native-lib,GappsNative_GoogleHomePrebuilt_libspeexcodec,priv-app/GoogleHomePrebuilt,x86_64,prebuilts/product/priv-app/GoogleHomePrebuilt/GoogleHomePrebuilt.apk,lib/x86_64/libspeexcodec.so))
$(eval $(call gapps-install-native-lib,GappsNative_GoogleKeepPrebuilt_libsketchology_native,app/GoogleKeepPrebuilt,x86_64,prebuilts/product/app/GoogleKeepPrebuilt/GoogleKeepPrebuilt.apk,lib/x86_64/libsketchology_native.so))
$(eval $(call gapps-install-native-lib,GappsNative_MarkupGoogle_v2_libgraphics_core,app/MarkupGoogle_v2,x86_64,prebuilts/product/app/MarkupGoogle_v2/MarkupGoogle_v2.apk,lib/x86_64/libgraphics-core.so))
$(eval $(call gapps-install-native-lib,GappsNative_MarkupGoogle_v2_libsdf_generator_jni,app/MarkupGoogle_v2,x86_64,prebuilts/product/app/MarkupGoogle_v2/MarkupGoogle_v2.apk,lib/x86_64/libsdf_generator_jni.so))
$(eval $(call gapps-install-native-lib,GappsNative_MarkupGoogle_v2_libsketchology_native,app/MarkupGoogle_v2,x86_64,prebuilts/product/app/MarkupGoogle_v2/MarkupGoogle_v2.apk,lib/x86_64/libsketchology_native.so))
$(eval $(call gapps-install-native-lib,GappsNative_PrebuiltGmail_libandroidx_graphics_path,app/PrebuiltGmail,x86_64,prebuilts/product/app/PrebuiltGmail/PrebuiltGmail.apk,lib/x86_64/libandroidx.graphics.path.so))
$(eval $(call gapps-install-native-lib,GappsNative_PrebuiltGmail_libfilterframework_jni,app/PrebuiltGmail,x86_64,prebuilts/product/app/PrebuiltGmail/PrebuiltGmail.apk,lib/x86_64/libfilterframework_jni.so))
$(eval $(call gapps-install-native-lib,GappsNative_PrebuiltGmail_libframesequence,app/PrebuiltGmail,x86_64,prebuilts/product/app/PrebuiltGmail/PrebuiltGmail.apk,lib/x86_64/libframesequence.so))
$(eval $(call gapps-install-native-lib,GappsNative_PrebuiltGmail_libimage_processing_util_jni,app/PrebuiltGmail,x86_64,prebuilts/product/app/PrebuiltGmail/PrebuiltGmail.apk,lib/x86_64/libimage_processing_util_jni.so))
$(eval $(call gapps-install-native-lib,GappsNative_PrebuiltGmail_libnative_crash_handler_jni,app/PrebuiltGmail,x86_64,prebuilts/product/app/PrebuiltGmail/PrebuiltGmail.apk,lib/x86_64/libnative_crash_handler_jni.so))
$(eval $(call gapps-install-native-lib,GappsNative_PrebuiltGmail_libsurface_util_jni,app/PrebuiltGmail,x86_64,prebuilts/product/app/PrebuiltGmail/PrebuiltGmail.apk,lib/x86_64/libsurface_util_jni.so))
$(eval $(call gapps-install-native-lib,GappsNative_PrebuiltGmail_libvideochat_jni,app/PrebuiltGmail,x86_64,prebuilts/product/app/PrebuiltGmail/PrebuiltGmail.apk,lib/x86_64/libvideochat_jni.so))
$(eval $(call gapps-install-native-lib,GappsNative_YouTube_libGfxPluginCardboard_only_gles2,app/YouTube,x86_64,prebuilts/product/app/YouTube/YouTube.apk,lib/x86_64/libGfxPluginCardboard_only_gles2.so))
$(eval $(call gapps-install-native-lib,GappsNative_YouTube_libaffinityconfigurator,app/YouTube,x86_64,prebuilts/product/app/YouTube/YouTube.apk,lib/x86_64/libaffinityconfigurator.so))
$(eval $(call gapps-install-native-lib,GappsNative_YouTube_libannexbtoavcc,app/YouTube,x86_64,prebuilts/product/app/YouTube/YouTube.apk,lib/x86_64/libannexbtoavcc.so))
$(eval $(call gapps-install-native-lib,GappsNative_YouTube_libavif_android,app/YouTube,x86_64,prebuilts/product/app/YouTube/YouTube.apk,lib/x86_64/libavif_android.so))
$(eval $(call gapps-install-native-lib,GappsNative_YouTube_libcardboard_sdk_jni,app/YouTube,x86_64,prebuilts/product/app/YouTube/YouTube.apk,lib/x86_64/libcardboard_sdk_jni.so))
$(eval $(call gapps-install-native-lib,GappsNative_YouTube_libcronet_134_0_6986_0,app/YouTube,x86_64,prebuilts/product/app/YouTube/YouTube.apk,lib/x86_64/libcronet.134.0.6986.0.so))
$(eval $(call gapps-install-native-lib,GappsNative_YouTube_libdav1dJNI,app/YouTube,x86_64,prebuilts/product/app/YouTube/YouTube.apk,lib/x86_64/libdav1dJNI.so))
$(eval $(call gapps-install-native-lib,GappsNative_YouTube_libdrishti_jni_native,app/YouTube,x86_64,prebuilts/product/app/YouTube/YouTube.apk,lib/x86_64/libdrishti_jni_native.so))
$(eval $(call gapps-install-native-lib,GappsNative_YouTube_libelements,app/YouTube,x86_64,prebuilts/product/app/YouTube/YouTube.apk,lib/x86_64/libelements.so))
$(eval $(call gapps-install-native-lib,GappsNative_YouTube_libelements2,app/YouTube,x86_64,prebuilts/product/app/YouTube/YouTube.apk,lib/x86_64/libelements2.so))
$(eval $(call gapps-install-native-lib,GappsNative_YouTube_libenvoy_jni,app/YouTube,x86_64,prebuilts/product/app/YouTube/YouTube.apk,lib/x86_64/libenvoy_jni.so))
$(eval $(call gapps-install-native-lib,GappsNative_YouTube_libfaceviewer_jni_native,app/YouTube,x86_64,prebuilts/product/app/YouTube/YouTube.apk,lib/x86_64/libfaceviewer_jni_native.so))
$(eval $(call gapps-install-native-lib,GappsNative_YouTube_libfilterframework_jni,app/YouTube,x86_64,prebuilts/product/app/YouTube/YouTube.apk,lib/x86_64/libfilterframework_jni.so))
$(eval $(call gapps-install-native-lib,GappsNative_YouTube_libframesequence,app/YouTube,x86_64,prebuilts/product/app/YouTube/YouTube.apk,lib/x86_64/libframesequence.so))
$(eval $(call gapps-install-native-lib,GappsNative_YouTube_libgoogle3,app/YouTube,x86_64,prebuilts/product/app/YouTube/YouTube.apk,lib/x86_64/libgoogle3.so))
$(eval $(call gapps-install-native-lib,GappsNative_YouTube_libgvr_audio,app/YouTube,x86_64,prebuilts/product/app/YouTube/YouTube.apk,lib/x86_64/libgvr_audio.so))
$(eval $(call gapps-install-native-lib,GappsNative_YouTube_libimage_processing_util_jni,app/YouTube,x86_64,prebuilts/product/app/YouTube/YouTube.apk,lib/x86_64/libimage_processing_util_jni.so))
$(eval $(call gapps-install-native-lib,GappsNative_YouTube_libjingle_peerconnection_so,app/YouTube,x86_64,prebuilts/product/app/YouTube/YouTube.apk,lib/x86_64/libjingle_peerconnection_so.so))
$(eval $(call gapps-install-native-lib,GappsNative_YouTube_libmemorymappedbufferjni,app/YouTube,x86_64,prebuilts/product/app/YouTube/YouTube.apk,lib/x86_64/libmemorymappedbufferjni.so))
$(eval $(call gapps-install-native-lib,GappsNative_YouTube_libnative_crash_handler_jni,app/YouTube,x86_64,prebuilts/product/app/YouTube/YouTube.apk,lib/x86_64/libnative_crash_handler_jni.so))
$(eval $(call gapps-install-native-lib,GappsNative_YouTube_libnative_deps,app/YouTube,x86_64,prebuilts/product/app/YouTube/YouTube.apk,lib/x86_64/libnative_deps.so))
$(eval $(call gapps-install-native-lib,GappsNative_YouTube_libnativecrashdetectorutil,app/YouTube,x86_64,prebuilts/product/app/YouTube/YouTube.apk,lib/x86_64/libnativecrashdetectorutil.so))
$(eval $(call gapps-install-native-lib,GappsNative_YouTube_libopusV2JNI,app/YouTube,x86_64,prebuilts/product/app/YouTube/YouTube.apk,lib/x86_64/libopusV2JNI.so))
$(eval $(call gapps-install-native-lib,GappsNative_YouTube_libresampler,app/YouTube,x86_64,prebuilts/product/app/YouTube/YouTube.apk,lib/x86_64/libresampler.so))
$(eval $(call gapps-install-native-lib,GappsNative_YouTube_libsurface_util_jni,app/YouTube,x86_64,prebuilts/product/app/YouTube/YouTube.apk,lib/x86_64/libsurface_util_jni.so))
$(eval $(call gapps-install-native-lib,GappsNative_YouTube_libvpx,app/YouTube,x86_64,prebuilts/product/app/YouTube/YouTube.apk,lib/x86_64/libvpx.so))
$(eval $(call gapps-install-native-lib,GappsNative_YouTube_libvpxV2JNI,app/YouTube,x86_64,prebuilts/product/app/YouTube/YouTube.apk,lib/x86_64/libvpxV2JNI.so))
