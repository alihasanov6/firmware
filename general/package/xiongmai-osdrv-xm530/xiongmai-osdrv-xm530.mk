################################################################################
#
# xiongmai-osdrv-xm530
#
################################################################################

XIONGMAI_OSDRV_XM530_VERSION =
XIONGMAI_OSDRV_XM530_SITE =
XIONGMAI_OSDRV_XM530_LICENSE = MIT
XIONGMAI_OSDRV_XM530_LICENSE_FILES = LICENSE

# XM713 driver files from repository
XM713_DRIVER_DIR = $(XIONGMAI_OSDRV_XM530_PKGDIR)/../../../drivers/xm713

# xiongmai-opensdk builds open_mmz.ko in place of mmz.ko.
ifeq ($(BR2_PACKAGE_XIONGMAI_OPENSDK),y)
define XIONGMAI_OSDRV_XM530_DROP_REPLACED
	$(INSTALL) -D -m 644 $(TARGET_DIR)/lib/modules/3.10.103+/xiongmai/mmz.ko \
		$(TARGET_DIR)/usr/lib/xiongmai/mmz.ko
	rm -f $(TARGET_DIR)/lib/modules/3.10.103+/xiongmai/mmz.ko
endef
endif

define XIONGMAI_OSDRV_XM530_INSTALL_TARGET_CMDS
	$(INSTALL) -m 755 -d $(TARGET_DIR)/etc/sensors

	$(INSTALL) -m 755 -d $(TARGET_DIR)/lib/firmware
	$(INSTALL) -m 644 -t $(TARGET_DIR)/lib/firmware $(XIONGMAI_OSDRV_XM530_PKGDIR)/files/firmware/hevcenc.fwb

	$(INSTALL) -m 755 -d $(TARGET_DIR)/lib/modules/3.10.103+/xiongmai
	$(INSTALL) -m 644 -t $(TARGET_DIR)/lib/modules/3.10.103+/xiongmai $(XIONGMAI_OSDRV_XM530_PKGDIR)/files/kmod/*.ko
	$(XIONGMAI_OSDRV_XM530_DROP_REPLACED)

	# USB host controller modules
	$(INSTALL) -m 644 -t $(TARGET_DIR)/lib/modules/3.10.103+/xiongmai $(XIONGMAI_OSDRV_XM530_PKGDIR)/files/kmod/usb/*.ko

	# XM713 Wi-Fi driver set
	$(INSTALL) -m 644 -t $(TARGET_DIR)/lib/modules/3.10.103+/xiongmai \
		$(XM713_DRIVER_DIR)/compat.ko \
		$(XM713_DRIVER_DIR)/wifi_pdn.ko \
		$(XM713_DRIVER_DIR)/xm713.ko

	# XM713 compatible cfg80211
	$(INSTALL) -m 755 -d $(TARGET_DIR)/lib/modules/3.10.103+/kernel/net/wireless
	$(INSTALL) -m 644 $(XM713_DRIVER_DIR)/cfg80211.ko \
		$(TARGET_DIR)/lib/modules/3.10.103+/kernel/net/wireless/cfg80211.ko

	# Scripts
	$(INSTALL) -m 755 -d $(TARGET_DIR)/usr/bin
	$(INSTALL) -m 755 -t $(TARGET_DIR)/usr/bin $(XIONGMAI_OSDRV_XM530_PKGDIR)/files/script/load*
	$(INSTALL) -m 755 -t $(TARGET_DIR)/usr/bin $(XIONGMAI_OSDRV_XM530_PKGDIR)/files/script/wifi
	$(INSTALL) -m 755 -t $(TARGET_DIR)/usr/bin $(XIONGMAI_OSDRV_XM530_PKGDIR)/files/script/set_allocator

	# Vendor ISP library
	$(INSTALL) -m 755 -d $(TARGET_DIR)/usr/lib
	$(INSTALL) -m 644 -t $(TARGET_DIR)/usr/lib/ $(XIONGMAI_OSDRV_XM530_PKGDIR)/files/lib/libisp_XM530.so
endef

$(eval $(generic-package))
