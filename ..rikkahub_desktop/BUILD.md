# RikkaHub Desktop 构建指南

本文档介绍如何从源代码构建 RikkaHub Desktop 应用程序。

## 目录

- [系统要求](#系统要求)
- [开发环境设置](#开发环境设置)
- [构建应用](#构建应用)
- [运行测试](#运行测试)
- [打包发布](#打包发布)
- [项目结构](#项目结构)
- [技术栈](#技术栈)

---

## 系统要求

### Windows

- **操作系统**: Windows 10 或更高版本 (64-bit)
- **开发工具**:
  - Visual Studio 2022 或 Build Tools for Visual Studio
  - Windows 10 SDK 或 Windows 11 SDK
  - Git for Windows

### Linux

- **操作系统**: Ubuntu 20.04 LTS 或更高版本 (其他发行版可能也支持)
- **开发工具**:
  - GCC 或 Clang
  - CMake
  - pkg-config
  - GTK 3.0 开发库

```bash
# Ubuntu/Debian
sudo apt-get install clang cmake pkg-config libgtk-3-dev

# Fedora
sudo dnf install clang cmake pkgconfig gtk3-devel

# Arch Linux
sudo pacman -S clang cmake pkgconf gtk3
```

### macOS

- **操作系统**: macOS 10.14 (Mojave) 或更高版本
- **开发工具**:
  - Xcode 14 或更高版本
  - Xcode Command Line Tools

```bash
xcode-select --install
```

---

## 开发环境设置

### 1. 安装 Flutter SDK

```bash
# Windows (PowerShell)
winget install Flutter.Flutter

# macOS/Linux
git clone https://github.com/flutter/flutter.git -b stable ~/flutter
export PATH="$PATH:$HOME/flutter/bin"
```

### 2. 验证 Flutter 安装

```bash
flutter doctor
```

确保所有检查项都通过（✓），特别是：
- Flutter SDK
- Android toolchain (可选，仅用于 Android 开发)
- Chrome (可选，用于 Web 调试)
- Visual Studio / Xcode / Linux toolchain

### 3. 克隆项目

```bash
git clone https://github.com/rikkahub/rikkahub.git
cd rikkahub/flutter_desktop/rikkahub_desktop
```

### 4. 安装依赖

```bash
flutter pub get
```

### 5. 生成代码

项目使用 `build_runner` 生成代码（freezed、json_serializable、drift）：

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

---

## 构建应用

### Windows

```powershell
# Debug 模式
flutter build windows --debug

# Release 模式
flutter build windows --release
```

输出位置: `build\windows\x64\runner\Release\`

### Linux

```bash
# Debug 模式
flutter build linux --debug

# Release 模式
flutter build linux --release
```

输出位置: `build/linux/x64/release/bundle/`

### macOS

```bash
# Debug 模式
flutter build macos --debug

# Release 模式
flutter build macos --release
```

输出位置: `build/macos/Build/Products/Release/rikkahub_desktop.app`

---

## 使用构建脚本

项目提供了自动化构建脚本：

### Windows

```powershell
# Debug 构建
.\build_windows.ps1

# Release 构建
.\build_windows.ps1 -Release

# 清理后构建
.\build_windows.ps1 -Clean -Release
```

### Linux

```bash
# Debug 构建
chmod +x build_linux.sh
./build_linux.sh

# Release 构建
./build_linux.sh --release

# 清理后构建
./build_linux.sh --clean --release
```

### macOS

```bash
# Debug 构建
chmod +x build_macos.sh
./build_macos.sh

# Release 构建
./build_macos.sh --release

# 清理后构建
./build_macos.sh --clean --release
```

---

## 运行测试

### 单元测试

```bash
# 运行所有测试
flutter test

# 运行特定测试文件
flutter test test/services/ai/ai_models_test.dart

# 生成覆盖率报告 (需要 coverage 包)
flutter pub global activate coverage
flutter test --coverage
genhtml coverage/lcov.info -o coverage/html
```

### 集成测试

```bash
# 运行驱动测试 (需要连接设备或模拟器)
flutter drive --target=integration_test/app_test.dart
```

---

## 打包发布

### Windows - 创建安装程序

使用 NSIS 或 Inno Setup 创建安装程序：

```powershell
# 使用 Inno Setup (需要先安装)
iscc installer/setup.iss
```

### Linux - 创建 AppImage

```bash
# 安装 linuxdeploy
wget https://github.com/linuxdeploy/linuxdeploy/releases/download/continuous/linuxdeploy-x86_64.AppImage
chmod +x linuxdeploy-x86_64.AppImage

# 创建 AppImage
./linuxdeploy-x86_64.AppImage --appdir AppDir --executable build/linux/x64/release/bundle/rikkahub_desktop --output appimage
```

### macOS - 创建 DMG

```bash
# 创建 DMG (需要 hdiutil)
hdiutil create -volname "RikkaHub Desktop" -srcfolder build/macos/Build/Products/Release/rikkahub_desktop.app -ov -format UDZO dist/rikkahub-desktop-macos.dmg
```

---

## 项目结构

```
flutter_desktop/rikkahub_desktop/
├── lib/
│   ├── main.dart                 # 应用入口
│   ├── app.dart                  # MaterialApp 配置
│   ├── core/                     # 核心基础层
│   │   ├── constants/            # 常量定义
│   │   ├── theme/                # 主题配置 (MD3)
│   │   ├── router/               # 路由配置
│   │   ├── utils/                # 工具函数
│   │   └── extensions/           # Dart 扩展方法
│   ├── data/                     # 数据层
│   │   ├── models/               # 数据模型 (freezed)
│   │   ├── repositories/         # 仓库模式
│   │   ├── datasources/          # 数据源
│   │   └── providers/            # Provider 设置
│   ├── features/                 # 功能模块
│   │   ├── chat/                 # 聊天模块
│   │   ├── assistant/            # 智能体模块
│   │   ├── conversation/         # 对话管理模块
│   │   ├── settings/             # 设置模块
│   │   ├── search/               # 搜索模块
│   │   ├── tts/                  # TTS 模块
│   │   ├── document/             # 文档模块
│   │   ├── mcp/                  # MCP 协议
│   │   └── web/                  # Web 服务器
│   ├── services/                 # 服务层
│   │   └── ai/                   # AI 服务
│   └── widgets/                  # 通用 UI 组件
├── test/                         # 单元测试
├── assets/                       # 静态资源
│   └── translations/             # 翻译文件
├── windows/                      # Windows 平台配置
├── linux/                        # Linux 平台配置
└── macos/                        # macOS 平台配置
```

---

## 技术栈

| 类别 | 技术 |
|------|------|
| **框架** | Flutter 3.16+ |
| **语言** | Dart 3.0+ |
| **状态管理** | Riverpod 2.4+ |
| **路由** | go_router 13+ |
| **数据库** | Drift (SQLite) |
| **网络** | Dio 5+ |
| **序列化** | freezed + json_serializable |
| **UI 规范** | Material Design 3 |
| **国际化** | intl + flutter_localizations |

---

## 常见问题

### Q: 构建时出现 "CMake Error"

确保已安装所有必要的构建工具：
- Windows: Visual Studio Build Tools
- Linux: cmake, gcc/clang, gtk3-devel
- macOS: Xcode Command Line Tools

### Q: freezed 代码生成失败

```bash
# 清理并重新生成
flutter clean
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
```

### Q: Linux 上缺少 GTK 库

```bash
# Ubuntu/Debian
sudo apt-get install libgtk-3-dev

# Fedora
sudo dnf install gtk3-devel
```

### Q: macOS 签名问题

```bash
# 禁用签名 (仅用于测试)
codesign --deep --force --sign - build/macos/Build/Products/Release/rikkahub_desktop.app
```

---

## 贡献指南

1. Fork 项目
2. 创建功能分支 (`git checkout -b feature/amazing-feature`)
3. 提交更改 (`git commit -m 'Add amazing feature'`)
4. 推送到分支 (`git push origin feature/amazing-feature`)
5. 创建 Pull Request

---

## 许可证

本项目采用 MIT 许可证 - 详见 [LICENSE](../../LICENSE) 文件。
