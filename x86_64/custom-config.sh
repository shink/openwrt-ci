#!/bin/bash

# modify default IP
sed -i 's/192.168.1.1/192.168.2.2/g' package/base-files/files/bin/config_generate

# modify default theme
rm -rf package/lean/luci-theme-argon
git clone -b 3.0 https://github.com/jerrykuku/luci-theme-argon.git package/lean/luci-theme-argon
sed -i 's/luci-theme-bootstrap/luci-theme-argon/' feeds/luci/collections/luci/Makefile

# argon theme
rm -rf package/lean/luci-app-argon-config
git clone -b master https://github.com/jerrykuku/luci-app-argon-config.git package/lean/luci-app-argon-config
