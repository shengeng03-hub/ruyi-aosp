# 从官方固件提取驱动清单

目标：生成可复现的 `proprietary-files.txt`，而不是把驱动文件塞进仓库。

## 方法 A：从官方卡刷包提取

1. 下载与你手机地区一致的官方 Recovery 全量包（zip），校验 MD5。
2. 解压得到 `payload.bin`，用 `payload-dumper-go` 解出
   `system`、`system_ext`、`product`、`vendor`、`odm` 镜像。
3. 只读挂载或用 `debugfs` 列出 `vendor` / `odm` 文件清单。
4. 按 HAL 分类整理到 `device/xiaomi/ruyi/proprietary-files.txt`：
   显示、相机、音频、传感器、指纹、NFC、充电、无线、TEE 等。

## 方法 B：从真机提取（需 root 或已解 BL）

```bash
adb shell ls -R /vendor /odm > vendor-odm-list.txt
```

再与方法 A 的清单交叉核对，差异通常来自地区差异与 OTA 增量。

## 注意事项

- 不要提交 `.so`、固件二进制到公开仓库（版权与体积问题）。
- 清单里标注来源固件版本，例如 `# OS4.0.3.0.XNICNXM`，便于升级时对照。
- 同名文件在 vendor 与 odm 同时存在时，记录两处路径与加载顺序。
