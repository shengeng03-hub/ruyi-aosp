# MIX Flip 一代（ruyi）GSI 试刷方案

> 目标：在不等待完整 device tree 的情况下，先用 Android 17 GSI 体验类原生，
> 并把真机反馈（外屏、相机、指纹等）回填到适配工程。
> 风险：解 BL 清空数据；GSI 功能不完整；操作不当可能变砖。先读完再动手。

## 0. 先确认三件事

1. **机型与版本**：设置 → 我的设备，确认是 MIX Flip 一代，
   记录完整版本号（结尾 `CNXM`=国行，`MIXM`=全球，`EUXM`=欧版）。
2. **能否解 BL**：这是最大门槛。国行 HyperOS 机型解锁资格审核严格
   （小米社区 App 申请、等级/答题、有效期、等待期，规则以 App 当前说明为准）；
   全球版相对容易但也有账号与等待限制。**解不了 BL 就停在这里**，
   不要用付费“秒解”服务。
3. **救砖包就绪**：下载与你地区一致的官方线刷包并校验，
   确认电脑能识别 Fastboot。没有救砖包不要刷。

## 1. 选哪个 GSI

| 选择 | 说明 | 适合 |
| --- | --- | --- |
| LineageOS 24 GSI by Aizner（Android 17） | 2026-12-10 构建，设置向导可选 Vanilla/microG/GApps，并可选高通 IMS；社区非官方构建 | 想要带谷歌服务的 Android 17，首选试刷 |
| ProjectInfinity-X 4.2 GSI（Android 17，GApps 版） | 内置 MindTheGapps；实验性预发布，偏向联发科兼容，主测机型非 ruyi | 备选，谨慎 |
| RestlessOS（Android 17，GrapheneOS 派生） | 目前少数持续更新的 Android 17 社区 GSI，带 TrebleDroid 兼容层；无谷歌服务 | 想长期用、能接受无 GMS |
| Google 官方 Android 17 GSI（ARM64+GMS） | 官方镜像，面向应用测试，设备兼容修复少 | 只想快速验证能否启动 |
| Android 16 类原生 GSI（LineageOS/crDroid 等） | 选择多、相对成熟，但不是 Android 17 | 稳定优先 |

ruyi 需要 **ARM64、A/B（system-as-root）** 镜像；不要选 VNDK Lite 版本。
下载只从项目官方发布页，并校验 SHA 校验和。

## 2. 刷前检查（不解 BL 也能做）

安装 Treble Info 类应用或用 adb 确认：

```bash
adb shell getprop ro.treble.enabled        # 应为 true
adb shell getprop ro.product.cpu.abi       # 应为 arm64-v8a
adb shell getprop ro.virtual_ab.enabled    # 记录结果
adb shell getprop ro.vndk.version          # 记录结果
```

同时运行仓库的 `scripts/collect-device-info.sh` 归档一份。

## 3. 推荐顺序：先 DSU 试启动，再正式刷

1. **DSU 试启动（可选，低风险）**：用 DSU Sideloader 临时启动 GSI，
   不改现有系统分区。能进桌面再考虑正式刷；进不去就重启回官方，
   说明当前 vendor 与该 GSI 兼容性差，换一个 GSI 或停手。
   注意：部分机型 DSU 也要求已解 BL，以实际提示为准。
2. **正式刷入**见下一节。

## 4. 正式刷入（已解 BL）

准备：官方固件里提取的 `vbmeta.img`、解压后的 GSI `system.img`、
platform-tools（adb/fastboot 最新版）。

```bash
adb reboot fastboot          # 进入 fastbootd（动态分区在此操作）
fastboot devices             # 确认能识别
fastboot --disable-verity --disable-verification flash vbmeta vbmeta.img
fastboot erase system
fastboot flash system system.img
fastboot -w                  # 清空数据，首次刷入必须
fastboot reboot
```

要点：

- `vbmeta.img` 必须来自**你当前官方固件版本**，不要混用其他地区/版本。
- 刷 system 报空间不足时，先确认镜像是 A/B 版且未选错架构；
  不要随意删除其他动态分区腾空间。
- 首次启动可能较慢；超过 10 分钟仍卡开机动画，按第 6 节救砖。

## 5. 预期功能状态（刷完逐项验证并回填 status.md）

| 功能 | 预期 |
| --- | --- |
| 内屏显示/触控 | 大概率可用，刷新率/亮度曲线可能不准 |
| 外屏 | 高风险：黑屏、镜像或独立显示都有可能 |
| 折叠检测 | 大概率失效，合盖行为异常 |
| Wi-Fi/蓝牙/5G | 多数可用，个别频段/APN 需手动设置 |
| 相机 | 能开但画质/防抖/人像大概率不如官方 |
| 指纹 | 不确定，侧边指纹 HAL 兼容性待验证 |
| NFC/支付 | NFC 可能可用；支付完整性校验大概率不过 |
| 充电/功耗 | 快充协议与功耗调度可能打折 |

## 6. 救砖：回官方系统

1. 关机后按住音量减 + 电源进 Fastboot。
2. 用 Mi Flash 刷对应地区官方线刷包，选 **Clean all**。
3. **不要**在跨区固件上选 Clean all and lock，会变砖。
4. 回官方后如需重新上锁，只在官方固件完整且地区匹配时操作。

## 7. 反馈回填

把以下信息发回工程仓库（删掉序列号）：

- 刷的 GSI 名称、版本、校验和
- 官方底包版本、是否 DSU 先试
- 第 5 节表格逐项结果 + 外屏照片/视频
- 异常日志：`adb logcat -d > logcat.txt`（能开机时）
