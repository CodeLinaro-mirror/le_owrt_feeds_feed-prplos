include $(TOPDIR)/rules.mk
include $(INCLUDE_DIR)/kernel.mk

PKG_NAME:=icp201xx
PKG_RELEASE:=1

PKG_SOURCE_PROTO:=git
PKG_SOURCE_URL:=https://gitlab.com/prpl-foundation/components/core/kmodules/icp201xx.git
PKG_SOURCE_DATE:=2026-12-03
PKG_SOURCE_VERSION:=697513f784525a070ae94234b83557366233175b
PKG_MIRROR_HASH:=7a4507abfdb6a2580ab97c3411def44da06f38a8a2110f3c2b645c182da8a940

PKG_LICENSE:=GPL-2.0-only AND Apache-2.0
PKG_LICENSE_FILES:=LICENSES/GPL-2.0-only.txt LICENSES/Apache-2.0.txt
PKG_EXTMOD_SUBDIRS:=driver/iio/pressure

include $(INCLUDE_DIR)/package.mk

define KernelPackage/iio-icp201xx
  SUBMENU:=Industrial I/O Modules
  TITLE:=TDK ICP-201xx pressure sensor driver
  DEPENDS:=+kmod-iio-core +kmod-industrialio-triggered-buffer +kmod-lib-crc8 +kmod-i2c-core
  FILES:=$(PKG_BUILD_DIR)/driver/iio/pressure/icp201xx.ko
  AUTOLOAD:=$(call AutoProbe,icp201xx)
endef

define KernelPackage/iio-icp201xx/description
  Support for TDK ICP-201xx I2C pressure and temperature sensors.
endef

define Build/Compile
	$(KERNEL_MAKE) M="$(PKG_BUILD_DIR)/driver/iio/pressure" modules
endef

$(eval $(call KernelPackage,iio-icp201xx))
