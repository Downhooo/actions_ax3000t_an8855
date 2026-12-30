#!/bin/bash
#
# https://github.com/P3TERX/Actions-OpenWrt
# File name: diy-part2.sh
# Description: OpenWrt DIY script part 2 (After Update feeds)
#
# Copyright (c) 2019-2024 P3TERX <https://p3terx.com>
#
# This is free software, licensed under the MIT License.
# See /LICENSE for more information.
#

# Switch target from an8855-stock (34MB) to an8855 (immortalwrt-112m, 112MB)
# Required for Xiaomi AX3000T with AN8855 switch + hanwckf multi-layout U-Boot (112m)
sed -i 's/^CONFIG_TARGET_mediatek_mt7981_DEVICE_xiaomi_mi-router-ax3000t-an8855-stock=y$/# CONFIG_TARGET_mediatek_mt7981_DEVICE_xiaomi_mi-router-ax3000t-an8855-stock is not set/' .config
sed -i 's/^# CONFIG_TARGET_mediatek_mt7981_DEVICE_xiaomi_mi-router-ax3000t-an8855 is not set$/CONFIG_TARGET_mediatek_mt7981_DEVICE_xiaomi_mi-router-ax3000t-an8855=y/' .config
sed -i 's/^CONFIG_TARGET_PROFILE="DEVICE_xiaomi_mi-router-ax3000t-an8855-stock"$/CONFIG_TARGET_PROFILE="DEVICE_xiaomi_mi-router-ax3000t-an8855"/' .config
echo "=== .config device target after patch ==="
grep -E 'DEVICE_xiaomi_mi-router-ax3000t-an8855|CONFIG_TARGET_PROFILE' .config

# Modify default IP
sed -i 's/192.168.1.1/192.168.5.1/g' package/base-files/files/bin/config_generate

# Modify default theme
#sed -i 's/luci-theme-bootstrap/luci-theme-argon/g' feeds/luci/collections/luci/Makefile

# Modify hostname


#sed -i "s/option start.*/option start \'2\'/g" package/network/services/dnsmasq/files/dhcp.conf
#sed -i "s/option limit.*/option limit \'55\'/g" package/network/services/dnsmasq/files/dhcp.conf