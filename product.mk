EXTRA_PATH := vendor/extra

PRODUCT_ADB_KEYS := $(EXTRA_PATH)/adbkey.pub
PRODUCT_COPY_FILES += $(PRODUCT_ADB_KEYS):$(TARGET_COPY_OUT_RECOVERY)/root/$(TARGET_COPY_OUT_PRODUCT)/etc/security/adb_keys

PRODUCT_SYSTEM_EXT_PROPERTIES += \
    persist.sys.adb.shell=/system_ext/bin/bash \
    ro.setupwizard.ignore_sim_locale=true \
    service.adb.tcp.port=5555 \
    service.adb.root=1

PRODUCT_PACKAGE_OVERLAYS += $(EXTRA_PATH)/overlay

PRODUCT_PACKAGES += \
    sysconfig-mtg.xml \
    iperf3 \
    tinymix
