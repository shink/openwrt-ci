#!/bin/bash

# import ssr-plus feeds
sed -i "/helloworld/d" feeds.conf.default
echo "src-git helloworld https://github.com/fw876/helloworld.git" >> feeds.conf.default

# import passwall2 feeds (repo moved from xiaorouji to Openwrt-Passwall org, 2026-01)
sed -i "/passwall2 /d" feeds.conf.default
echo "src-git passwall2 https://github.com/Openwrt-Passwall/openwrt-passwall2.git" >> feeds.conf.default

# import passwall feeds (repo moved from xiaorouji to Openwrt-Passwall org, 2026-01)
sed -i "/passwall /d" feeds.conf.default
echo "src-git passwall https://github.com/Openwrt-Passwall/openwrt-passwall.git" >> feeds.conf.default

# import OpenClash feeds
sed -i "/openclash/d" feeds.conf.default
echo "src-git openclash https://github.com/vernesong/OpenClash.git" >> feeds.conf.default
