include $(TOPDIR)/rules.mk

PKG_NAME:=luci-app-cddns
PKG_VERSION:=1.0.2
PKG_RELEASE:=5
PKG_PO_VERSION:=$(PKG_VERSION)-r$(PKG_RELEASE)

PKG_LICENSE:=GPL-3.0-or-later
PKG_MAINTAINER:=CDDNS

LUCI_TITLE:=CDDNS - Tencent, Alibaba, Huawei Cloud & Cloudflare DDNS client
LUCI_DESCRIPTION:=Lightweight DDNS client for Tencent Cloud (DNSPod), Alibaba Cloud (Alidns), Huawei Cloud (DNS), and Cloudflare. \
	Pure JS LuCI frontend, ucode backend.
LUCI_DEPENDS:=+luci-base +curl
LUCI_PKGARCH:=all

define Package/$(PKG_NAME)/conffiles
/etc/config/cddns
endef

define Package/$(PKG_NAME)/prerm
#!/bin/sh
[ -x /etc/init.d/cddns ] && /etc/init.d/cddns stop >/dev/null 2>&1
exit 0
endef

define Package/$(PKG_NAME)/postinst
#!/bin/sh
[ -z "$$IPKG_INSTROOT" ] || exit 0
[ -x /etc/init.d/cddns ] && /etc/init.d/cddns start >/dev/null 2>&1
exit 0
endef

include $(TOPDIR)/feeds/luci/luci.mk

# call BuildPackage - OpenWrt buildroot signature
