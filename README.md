# Aurora Tap Garden

一个真正使用 Godot 4.4.1 与 GDScript 构建的离线 Android 点击成长应用，不是 Android 原生工程换名。点击收集光能，每 5 次成长一个阶段，最高达到 Aurora；支持重置、本地保存和最高记录。

- 应用名称：Aurora Tap Garden
- 仓库：aurora-tap-garden-godot
- Android 包名：com.changwenting.auroratapgarden
- 版本：1.0.1；versionCode：2
- 引擎：Godot 4.4.1-stable（标准版，非 .NET）
- 脚本：GDScript
- 渲染：GL Compatibility
- Android 架构：ARMv7 和 ARM64
- 不包含 PICO XR / Spatial SDK；不请求网络权限

## 运行与测试

使用 Godot 4.4.1 打开 `project.godot`，按 F6/F5 运行。

```sh
godot --headless --path . --editor --import
godot --headless --path . --script tests/test_garden.gd
godot --headless --path . --quit-after 5
```

## 导出 Android APK

1. 安装 Godot 4.4.1 官方 Android 导出模板。
2. 安装 OpenJDK 17 和 Android SDK，在 Godot 编辑器设置中配置对应路径。
3. Android 预设已配置应用名称、独立包名、版本和 CPU 架构。
4. 通过环境变量提供签名：`GODOT_ANDROID_KEYSTORE_RELEASE_PATH`、`GODOT_ANDROID_KEYSTORE_RELEASE_USER`、`GODOT_ANDROID_KEYSTORE_RELEASE_PASSWORD`。不要把私钥或密码提交到仓库。
5. 执行：

```sh
mkdir -p build
godot --headless --path . --export-release Android build/aurora-tap-garden-1.0.1.apk
```

本次 GitHub Release APK 为 Godot release 模板导出、使用 Android 默认测试证书签名，便于安装验证，**仅用于测试，不用于正式上架**。仓库不包含任何签名私钥或账号凭据。不同构建机器的测试证书可能不同，覆盖安装前须检查签名。

## Release 对应关系

Tag、Release 标题和 APK versionName 均为 `1.0.1`；版本说明见 `RELEASE_NOTES.md`。Release 资产含 APK、`SHA256SUMS.txt` 和 `build-provenance.json`，后者记录导出源码的完整 Commit ID 与 APK SHA256。

## 手动验证

- 安装后名称为 Aurora Tap Garden，打开显示版本 1.0.1。
- 点击 COLLECT LIGHT，光能和最高记录增加，每 5 次成长一阶段。
- START A NEW GARDEN 重置当前光能，但保留最高记录。
- 关闭并重新启动，进度和最高记录保留。

自动测试覆盖状态与存储；设备安装验证需要真实 Android 设备。本项目不修改其他仓库，不创建或提交 PICO VibeLab 草稿。
