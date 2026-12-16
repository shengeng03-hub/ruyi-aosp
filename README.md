# Xiaomi MIX Flip (ruyi) 类原生 Android 适配工程

> 状态：**移植工程骨架，尚不能编译出可刷入的 ROM，更不能直接刷机。**
> 本仓库用于长期 bring-up：整理设备信息、提取官方驱动、搭建 device tree、记录外屏/折叠屏问题，并逐步向可启动的 LineageOS/AOSP 构建推进。

## 设备

| 项目 | 内容 |
| --- | --- |
| 机型 | Xiaomi MIX Flip（一代） |
| 代号 | `ruyi` |
| SoC | Qualcomm Snapdragon 8 Gen 3 (SM8650, pineapple) |
| 型号 | 2405CPX3DC（国行）/ 2405CPX3DG（全球） |
| 出厂系统 | HyperOS / Android 14 |
| 官方最新（2026-12 核对） | 国行 HyperOS 4 / Android 17：`OS4.0.3.0.XNICNXM`；全球/欧版仍为 HyperOS 3 / Android 16 |
| 内核 | 6.1 GKI（android14-6.1 分支） |
| 分区 | Virtual A/B，动态分区（super） |

## 为什么没有现成类原生

- LineageOS 官方未支持 `ruyi`，社区也没有成熟的 device tree。
- 外屏小部件、折叠状态检测、双屏窗口管理深度依赖小米闭源框架；Xiaomi.eu 亦未维护该机型。
- 因此本工程的第一目标不是“功能完整”，而是**能启动到桌面并保留基本通信**，外屏作为独立课题攻关。

## 路线图

- [ ] 阶段 0：收集真机信息（`scripts/collect-device-info.sh` 输出归档到 `docs/device-info/`）
- [ ] 阶段 1：从官方固件提取 vendor/odm 驱动清单，生成 `proprietary-files.txt`
- [ ] 阶段 2：补齐 BoardConfig（分区大小、AVB、内核 cmdline）并与官方 `super` 布局核对
- [ ] 阶段 3：以同平台（SM8650）已适配机型的 device tree 为参考，移植 HAL 清单
- [ ] 阶段 4：首次编译 recovery / boot，fastboot 临时启动验证（不刷入）
- [ ] 阶段 5：启动到桌面，逐项修复 Wi-Fi / 蓝牙 / 相机 / 指纹 / NFC / 5G
- [ ] 阶段 6：外屏与折叠状态（见 `docs/outer-screen.md`）
- [ ] 阶段 7：OTA 卡刷包签名与发布流程

## 目录

```
device/xiaomi/ruyi/   device tree 骨架（BoardConfig、产品定义、overlay）
docs/                 bring-up、提取驱动、编译、刷机与救砖、外屏研究
scripts/              真机信息收集等脚本
tools/                辅助工具
```

## 安全红线

1. 未验证的镜像**不要刷入**，优先 `fastboot boot` 临时启动。
2. 刷机前必须备好对应地区官方线刷包并确认能救砖。
3. 解 BL 会清除数据并可能影响保修与支付类应用的完整性校验。
4. 官方 Recovery 不接受无小米签名的第三方 zip；卡刷包需配合第三方 Recovery 或 fastbootd。

## 参考

- 官方固件索引：https://xiaomifirmware.com/firmware/ruyi/
- 内核源码：MiCode/Xiaomi_Kernel_OpenSource（按 codename 找分支）
- GSI（临时体验类原生）：https://developer.android.com/about/versions/17/qpr3/gsi-release-notes

## 许可

工程脚本与文档以 MIT 许可发布；小米专有驱动文件不随仓库分发，需按 `docs/extract-blobs.md` 自行从官方固件提取。
