# WARNING: Automatically generated file using BAF (Build system Agnostic File) tooling (version v2.39.3)
# WARNING: You should contribute changes to https://gitlab.com/prpl-foundation/components/utilities/initramfs-generator/-/blob/main/baf.yml instead
include $(TOPDIR)/rules.mk

PKG_NAME:=initramfs-generator
PKG_VERSION:=v0.3.0
SHORT_DESCRIPTION:=Provide tools to build a pivoting initramfs

PKG_SOURCE:=initramfs-generator-v0.3.0.tar.gz
PKG_SOURCE_URL:=https://gitlab.com/prpl-foundation/components/utilities/initramfs-generator/-/archive/v0.3.0
PKG_HASH:=0c1785c4009a7f5c37bc181467462b6d5510f9fdc58a1b63b870d6c34afcc33a
PKG_BUILD_DIR:=$(BUILD_DIR)/initramfs-generator-v0.3.0
PKG_MAINTAINER:=Soft At Home <support.opensource@softathome.com>
PKG_LICENSE:=BSD-2-Clause-Patent
PKG_LICENSE_FILES:=LICENSE


PKG_RELEASE:=1

include $(INCLUDE_DIR)/package.mk

define Package/$(PKG_NAME)
  CATEGORY:=prpl Foundation
  SUBMENU:=Utilities
  TITLE:=$(SHORT_DESCRIPTION)
  URL:=https://gitlab.com/prpl-foundation/components/utilities/initramfs-generator
  DEPENDS += +openssl-util
  DEPENDS += +kmod-dm
  DEPENDS += +blkid
  DEPENDS += +lvm2
  MENU:=1
endef

define Package/$(PKG_NAME)/description
	Provide tools to build a pivoting initramfs
endef

define Build/Compile
	$(call Build/Compile/Default, STAGINGDIR=$(STAGING_DIR) CONFIGDIR=$(STAGING_DIR) PKG_CONFIG_PATH=$(STAGING_DIR)/usr/lib/pkgconfig LIBDIR=/usr/lib INSTALL_LIB_DIR=/lib INSTALL_BIN_DIR=/bin RAW_VERSION=$(PKG_VERSION) HARDCO_HAL_DIR=$(STAGING_DIR)/usr/include PKG_CONFIG=$(PKG_CONFIG) CONFIG_INITRAMFS_GENERATOR_DEBUG=$(CONFIG_INITRAMFS_GENERATOR_DEBUG) CONFIG_INITRAMFS_GENERATOR_ROOTFS_SIG_PRELOAD=$(CONFIG_INITRAMFS_GENERATOR_ROOTFS_SIG_PRELOAD) CONFIG_INITRAMFS_GENERATOR_ROOTFS_SIG_PRELOAD_MANDATORY=$(CONFIG_INITRAMFS_GENERATOR_ROOTFS_SIG_PRELOAD_MANDATORY))
endef

define Build/Install
	$(call Build/Install/Default, install INSTALL=install D=$(PKG_INSTALL_DIR) DEST=$(PKG_INSTALL_DIR) STAGINGDIR=$(STAGING_DIR) CONFIGDIR=$(STAGING_DIR) PV=$(PKG_VERSION) PKG_CONFIG_LIBDIR=$(STAGING_DIR)/usr/lib/pkgconfig LIBDIR=/usr/lib INSTALL_LIB_DIR=/lib INSTALL_BIN_DIR=/bin RAW_VERSION=$(PKG_VERSION) HARDCO_HAL_DIR=$(STAGING_DIR)/usr/include PKG_CONFIG=$(PKG_CONFIG) CONFIG_INITRAMFS_GENERATOR_DEBUG=$(CONFIG_INITRAMFS_GENERATOR_DEBUG) CONFIG_INITRAMFS_GENERATOR_ROOTFS_SIG_PRELOAD=$(CONFIG_INITRAMFS_GENERATOR_ROOTFS_SIG_PRELOAD) CONFIG_INITRAMFS_GENERATOR_ROOTFS_SIG_PRELOAD_MANDATORY=$(CONFIG_INITRAMFS_GENERATOR_ROOTFS_SIG_PRELOAD_MANDATORY))
endef

define Build/InstallDev
	$(call Build/Install/Default, install INSTALL=install D=$(STAGING_DIR) DEST=$(STAGING_DIR) STAGINGDIR=$(STAGING_DIR) CONFIGDIR=$(STAGING_DIR) PV=$(PKG_VERSION) PKG_CONFIG_LIBDIR=$(STAGING_DIR)/usr/lib/pkgconfig LIBDIR=/usr/lib INSTALL_LIB_DIR=/lib INSTALL_BIN_DIR=/bin RAW_VERSION=$(PKG_VERSION) HARDCO_HAL_DIR=$(STAGING_DIR)/usr/include PKG_CONFIG=$(PKG_CONFIG) CONFIG_INITRAMFS_GENERATOR_DEBUG=$(CONFIG_INITRAMFS_GENERATOR_DEBUG) CONFIG_INITRAMFS_GENERATOR_ROOTFS_SIG_PRELOAD=$(CONFIG_INITRAMFS_GENERATOR_ROOTFS_SIG_PRELOAD) CONFIG_INITRAMFS_GENERATOR_ROOTFS_SIG_PRELOAD_MANDATORY=$(CONFIG_INITRAMFS_GENERATOR_ROOTFS_SIG_PRELOAD_MANDATORY))
endef

define Package/$(PKG_NAME)/install
	$(CP) $(PKG_INSTALL_DIR)/* $(1)/
	if [ -d ./files ]; then \
		$(CP) ./files/* $(1)/; \
	fi
	find $(1) -name *.a -exec rm {} +;
	find $(1) -name *.h -exec rm {} +;
	find $(1) -name *.pc -exec rm {} +;
endef

define Package/$(PKG_NAME)/config
	source "$(SOURCE)/Config.in"
endef

$(eval $(call BuildPackage,$(PKG_NAME)))
