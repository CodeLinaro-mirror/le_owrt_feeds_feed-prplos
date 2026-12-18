include $(TOPDIR)/rules.mk

PKG_NAME:=libcami
SHORT_DESCRIPTION:=C Asterisk Manager Interface library
PKG_VERSION:=2026.04.11
PKG_COMMIT:=18941eca6c2a352e92e51f453c3760a056c2a71d
PKG_RELEASE:=1

PKG_SOURCE:=$(PKG_NAME)-$(PKG_COMMIT).tar.gz
PKG_SOURCE_URL:=https://codeload.github.com/InterLinked1/cami/tar.gz/$(PKG_COMMIT)?
PKG_HASH:=770c815b0e517246846a7a19332d17ab5c5e26035902254817b36a097d892267

PKG_LICENSE:=MPL-2.0
PKG_LICENSE_FILES:=LICENSE

PKG_BUILD_DIR:=$(BUILD_DIR)/cami-$(PKG_COMMIT)

include $(INCLUDE_DIR)/package.mk

define Package/libcami
  SECTION:=libs
  CATEGORY:=Libraries
  TITLE:=$(SHORT_DESCRIPTION)
  URL:=https://github.com/InterLinked1/cami
endef

define Package/libcami/description
  $(SHORT_DESCRIPTION), for the Asterisk Manager Interface (AMI).
endef

# Build only the library. TLS is not used: asterisk-manager connects to the
# local Asterisk over plain AMI.
define Build/Compile
	$(MAKE) -C $(PKG_BUILD_DIR) $(TARGET_CONFIGURE_OPTS) HAVE_OPENSSL=0 libcami.so
endef

define Build/InstallDev
	$(INSTALL_DIR) $(1)/usr/include $(1)/usr/lib
	$(CP) $(PKG_BUILD_DIR)/include/*.h $(1)/usr/include/
	$(CP) $(PKG_BUILD_DIR)/libcami.so $(1)/usr/lib/
endef

define Package/libcami/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_BUILD_DIR)/libcami.so $(1)/usr/lib/
endef

$(eval $(call BuildPackage,libcami))
