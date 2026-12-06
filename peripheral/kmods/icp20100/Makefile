include $(TOPDIR)/rules.mk
include $(INCLUDE_DIR)/kernel.mk

PKG_NAME:=icp20100
PKG_RELEASE:=1

PKG_SOURCE_PROTO:=git
PKG_SOURCE_URL:=https://gitlab.com/prpl-foundation/components/core/kmodules/icp20100.git
PKG_SOURCE_DATE:=2026-12-06
PKG_SOURCE_VERSION:=627f2755409b0da4204f48acb6d5780f56d8cc09
PKG_MIRROR_HASH:=6287984807cc5b971a559a4c141a221308780ee96a56b0eabad534b0e9fa80b2

PKG_LICENSE:=GPL-2.0-only
PKG_LICENSE_FILES:=COPYING LICENSES/GPL-2.0-only.txt
PKG_EXTMOD_SUBDIRS:=drivers/iio/pressure

include $(INCLUDE_DIR)/package.mk

define KernelPackage/iio-icp20100
  SUBMENU:=Industrial I/O Modules
  TITLE:=InvenSense ICP-20100 pressure sensor driver
  DEPENDS:=+kmod-iio-core +kmod-regmap-i2c +kmod-i2c-core
  FILES:=$(PKG_BUILD_DIR)/drivers/iio/pressure/icp20100.ko
  AUTOLOAD:=$(call AutoProbe,icp20100)
endef

define KernelPackage/iio-icp20100/description
  Support for InvenSense ICP-20100 I2C pressure and temperature sensors.
endef

define Build/Compile
	$(KERNEL_MAKE) M="$(PKG_BUILD_DIR)/drivers/iio/pressure" modules
endef

$(eval $(call KernelPackage,iio-icp20100))
