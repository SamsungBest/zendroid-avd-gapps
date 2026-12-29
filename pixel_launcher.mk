# Pixel Launcher is enabled on pvhk4 and zendroid_tablet. These products
# also inherit gapps.mk for the product privapp allowlist and sysconfig.
PRODUCT_PACKAGES += \
    NexusLauncherRelease \
    DevicePersonalizationPrebuilt \
    DeviceIntelligenceNetworkPrebuilt

# Start SearchUiManagerService with the Android System Intelligence provider,
# and use the round adaptive icon mask for products that select this launcher.
PRODUCT_PACKAGE_OVERLAYS += vendor/google/gapps/overlay-pixel-launcher

PRODUCT_COPY_FILES += \
    vendor/google/gapps/permissions/privapp-permissions-nexuslauncher.xml:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/permissions/privapp-permissions-nexuslauncher.xml
