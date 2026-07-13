include $(TOPDIR)/rules.mk

PKG_NAME:=luci-app-node-red
PKG_VERSION:=1.0
PKG_RELEASE:=1

LUCI_TITLE:=LuCI Manager for Node-RED
# 关键：依赖 node-red 主程序 + 运行库
LUCI_DEPENDS:=+node-red +libuv +libustream-openssl +ca-bundle
LUCI_PKGARCH:=all

include $(TOPDIR)/feeds/luci/luci.mk

define Package/$(PKG_NAME)/install
	$(call LuCI/install,$(1))
	$(CP) ./htdocs/* $(1)/www/
	$(CP) ./root/* $(1)/
endef
