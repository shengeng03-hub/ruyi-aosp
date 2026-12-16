# 编译与刷机（规划）

> 当前骨架尚不能编译出可刷镜像。以下为目标流程，待 device tree 补齐后逐项验证。

## 同步源码（示例：LineageOS）

```bash
mkdir -p ~/android/lineage && cd ~/android/lineage
repo init -u https://github.com/LineageOS/android.git -b lineage-23.0 --git-lfs
repo sync -c -j$(nproc)
```

把本仓库的 `device/xiaomi/ruyi` 放到源码树的对应路径，
并准备 `vendor/xiaomi/ruyi`（由提取脚本生成，不入库）。

## 编译

```bash
source build/envsetup.sh
lunch lineage_ruyi-userdebug
mka bacon
```

## 刷机与救砖

1. 刷前备份：官方线刷包、当前分区表、重要数据。
2. 优先 `fastboot boot <recovery.img>` 临时验证。
3. 确认能进 recovery 且 adb 正常后，再考虑 sideload 卡刷包。
4. 变砖救回：进 Fastboot，用 Mi Flash 刷对应地区官方线刷包，
   选 Clean all，**不要**在跨区固件上选 Clean all and lock。

## 卡刷包说明

- 官方 Recovery 只接受小米签名的 zip，第三方包必须走第三方 Recovery。
- 发布卡刷包前必须在真机完成：刷入、首次启动、OTA 增量、回滚官方四项验证。
