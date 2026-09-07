include $(TOPDIR)/rules.mk

PKG_NAME:=mod-vrrp-keepalived
PKG_VERSION:=PCF-2772
PKG_RELEASE:=1

PKG_SOURCE_PROTO:=git
PKG_SOURCE_URL:=https://gitlab.com/prpl-foundation/components/core/modules/mod-vrrp-keepalived.git
PKG_SOURCE_VERSION:=PCF-2772
PKG_MIRROR_HASH:=skip
PKG_BUILD_DIR:=$(BUILD_DIR)/$(PKG_NAME)-$(PKG_VERSION)

PKG_LICENSE:=BSD-2-Clause-Patent
PKG_LICENSE_FILES:=LICENSE

include $(INCLUDE_DIR)/package.mk
include $(INCLUDE_DIR)/cmake.mk

CMAKE_INSTALL:=1
CMAKE_BINARY_SUBDIR:=build

TARGET_LDFLAGS += -L$(STAGING_DIR)/lib

define Package/$(PKG_NAME)
  CATEGORY:=prpl Foundation
  SUBMENU:=Modules
  TITLE:=Keepalived backend for TR-181 VRRP
  MAINTAINER:=Inango <support@inango-systems.com>
  DEPENDS += +libamxc
  DEPENDS += +libamxp
  DEPENDS += +libamxm
  DEPENDS += +libamxj
  DEPENDS += +libsahtrace
  DEPENDS += +yajl
  DEPENDS += +keepalived
endef

define Package/$(PKG_NAME)/description
  Keepalived backend for IPv4 and IPv6 VRRP configuration, lifecycle,
  state notifications and statistics.
endef

define Package/$(PKG_NAME)/install
	$(CP) $(PKG_INSTALL_DIR)/* $(1)/
endef

$(eval $(call BuildPackage,$(PKG_NAME)))
