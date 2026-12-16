# Bring-up 步骤

## 0. 前置条件

- 一台 MIX Flip 一代（ruyi）真机，能接受数据清空与变砖风险
- 对应地区官方线刷包（救砖用）与 Mi Flash
- 编译机：建议 64 GB 内存、500 GB 以上 SSD、Ubuntu 22.04/24.04
- BL 已解锁（国行机型受小米社区等级等政策限制，先确认能否解锁再投入）

## 1. 收集真机信息

手机开启 USB 调试后运行：

```bash
bash scripts/collect-device-info.sh
```

把生成的 `device-info-*.txt` 提交到 `docs/device-info/`。重点字段：

- `ro.product.device` 应为 `ruyi`
- `ro.boot.slot_suffix`、`ro.virtual_ab.enabled`
- `ro.treble.enabled`、`ro.vndk.version`
- 分区表：`ls -l /dev/block/by-name`
- 显示信息：`dumpsys display`（内外屏 display id、分辨率、刷新率）

## 2. 提取官方驱动

见 `extract-blobs.md`。原则：只提取清单，不把专有二进制提交进仓库。

## 3. 参考同平台机型

SM8650 平台已有成熟适配的机型可作结构参考，但**不能整包套用**：
分区大小、传感器、相机模组、指纹、充电、显示面板参数均为 ruyi 独有，
必须逐项与官方固件核对。

## 4. 首次启动验证

1. 先编 `boot` / `vendor_boot` / recovery，`fastboot boot` 临时启动；
2. 能进 recovery 且 adb 可用，再考虑刷入 system；
3. 每次只改一个变量，保留串口/ramoops/pstore 日志；
4. 启动失败先看 `last_kmsg` 与 `logcat -b all`，不要盲目换包。

## 5. 功能修复顺序

显示与触控 → Wi-Fi/蓝牙 → 移动网络 → 音频 → 相机 → 指纹 → NFC →
充电与功耗 → 外屏与折叠状态 → OTA。

每修复一项，在 `docs/status.md` 更新状态与验证方法。
