# X86_64

OpenWrt firmware based on [Lean's OpenWrt](https://github.com/coolsnowwolf/lede) for x86_64 devices

## Package

- [fw876/helloworld](https://github.com/fw876/helloworld)

- [Openwrt-Passwall/openwrt-passwall](https://github.com/Openwrt-Passwall/openwrt-passwall)

- [Openwrt-Passwall/openwrt-passwall2](https://github.com/Openwrt-Passwall/openwrt-passwall2)

- [vernesong/OpenClash](https://github.com/vernesong/OpenClash)

## Theme

- [jerrykuku/luci-theme-argon](https://github.com/jerrykuku/luci-theme-argon)

## Usage

```bash
# 1) 上传并解压镜像到 PVE 宿主机
scp openwrt-x86-64-generic-squashfs-combined.img.gz root@<pve-ip>:/root/
ssh root@<pve-ip>
gunzip /root/openwrt-x86-64-generic-squashfs-combined.img.gz

# 2) 创建虚拟机）
qm create 101 --name OpenWrt --memory 1024 --cores 2 \
  --net0 virtio,bridge=vmbr0 --ostype l26

# 3) 导入磁盘镜像
qm importdisk 101 /root/openwrt-x86-64-generic-squashfs-combined.img local-lvm

# 4) 挂载为 virtio 硬盘 + 设启动顺序 + 开机
qm set 101 --virtio0 local-lvm:vm-101-disk-0
qm set 101 --boot order=virtio0
qm start 101
```

启动后在 PVE 控制台能看到 OpenWrt 日志，然后浏览器访问 **http://192.168.2.2**。

## Config

- Default IP: [192.168.2.2](http://192.168.2.2)
- Default user/password: `root` / `password`
