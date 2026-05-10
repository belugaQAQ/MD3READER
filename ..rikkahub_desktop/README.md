# RikkaHub Desktop

<p align="center">
  <img src="assets/icons/app_icon.png" alt="RikkaHub Logo" width="128" height="128">
</p>

<p align="center">
  <strong>跨平台 AI 聊天助手桌面应用</strong>
</p>

<p align="center">
  <a href="#特性">特性</a> •
  <a href="#截图">截图</a> •
  <a href="#安装">安装</a> •
  <a href="#开发">开发</a> •
  <a href="#技术栈">技术栈</a>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-3.16+-02569B?style=flat-square&logo=flutter" alt="Flutter">
  <img src="https://img.shields.io/badge/Dart-3.0+-0175C2?style=flat-square&logo=dart" alt="Dart">
  <img src="https://img.shields.io/badge/Platform-Windows%20|%20Linux%20|%20macOS-blue?style=flat-square" alt="Platform">
  <img src="https://img.shields.io/badge/License-MIT-green?style=flat-square" alt="License">
</p>

---

## 特性

### 🤖 多模型支持
- **OpenAI**: GPT-4, GPT-4o, GPT-3.5 及兼容 API
- **Google**: Gemini Pro, Gemini Ultra
- **Anthropic**: Claude 3.5 Sonnet, Claude 3 Opus
- **自定义**: 支持任何 OpenAI 兼容 API

### 💬 智能对话
- 流式输出 (SSE) 实时响应
- 多模态支持 (文本、图片、文档)
- 消息分支与版本管理
- 上下文长度智能控制
- 对话导出/导入 (JSON/Markdown)

### 🎨 Material Design 3
- 现代化 Material You 设计
- 动态配色方案
- 明暗主题切换
- 响应式布局 (移动/平板/桌面)

### 🔧 高级功能
- **智能体系统**: 自定义 AI 人格、系统提示词、参数配置
- **世界书 (Lorebook)**: 关键词触发提示词注入
- **消息转换器**: 时间提醒、模板变量、思考标签提取
- **工具调用**: MCP 协议支持、工具审批流程

### 🔍 搜索集成
- Tavily、Exa、Brave、SearXNG 等 15+ 搜索引擎
- AI 自动调用搜索工具

### 🔊 语音合成 (TTS)
- OpenAI TTS、Google TTS、系统 TTS
- 文本分块、播放控制、语速调节

### 📄 文档解析
- PDF、DOCX、PPTX 文档内容提取
- 自动转换为提示词

### 🌐 Web 服务器
- 内嵌 HTTP 服务器
- RESTful API
- 密码保护

---

## 截图

<p align="center">
  <img src="docs/screenshots/chat.png" alt="聊天界面" width="400">
  <img src="docs/screenshots/settings.png" alt="设置界面" width="400">
</p>

---

## 安装

### 下载预编译版本

从 [Releases](https://github.com/rikkahub/rikkahub/releases) 页面下载：

| 平台 | 文件 |
|------|------|
| Windows | `rikkahub-desktop-windows.zip` |
| Linux | `rikkahub-desktop-linux.AppImage` |
| macOS | `rikkahub-desktop-macos.dmg` |

### 从源代码构建

```bash
# 克隆仓库
git clone https://github.com/rikkahub/rikkahub.git
cd rikkahub/flutter_desktop/rikkahub_desktop

# 安装依赖
flutter pub get

# 生成代码
flutter pub run build_runner build --delete-conflicting-outputs

# 构建
flutter build windows --release  # Windows
flutter build linux --release    # Linux
flutter build macos --release    # macOS
```

详细构建说明请参阅 [BUILD.md](BUILD.md)。

---

## 开发

### 环境要求

- Flutter SDK 3.16+
- Dart SDK 3.0+
- Visual Studio / Xcode / GCC (根据平台)

### 运行开发版本

```bash
flutter run -d windows  # Windows
flutter run -d linux    # Linux
flutter run -d macos    # macOS
```

### 运行测试

```bash
flutter test
```

---

## 技术栈

| 类别 | 技术 |
|------|------|
| **框架** | Flutter 3.16+ |
| **语言** | Dart 3.0+ |
| **状态管理** | Riverpod |
| **路由** | go_router |
| **数据库** | Drift (SQLite) |
| **网络** | Dio |
| **序列化** | freezed + json_serializable |
| **UI 规范** | Material Design 3 |
| **国际化** | intl |

---

## 项目结构

```
lib/
├── main.dart                 # 应用入口
├── app.dart                  # MaterialApp 配置
├── core/                     # 核心基础层
│   ├── constants/            # 常量定义
│   ├── theme/                # 主题配置 (MD3)
│   ├── router/               # 路由配置
│   └── utils/                # 工具函数
├── data/                     # 数据层
│   ├── models/               # 数据模型 (freezed)
│   ├── repositories/         # 仓库模式
│   └── datasources/          # 数据源
├── features/                 # 功能模块
│   ├── chat/                 # 聊天模块
│   ├── assistant/            # 智能体模块
│   ├── conversation/         # 对话管理
│   ├── settings/             # 设置模块
│   ├── search/               # 搜索服务
│   ├── tts/                  # TTS 语音
│   ├── document/             # 文档解析
│   ├── mcp/                  # MCP 协议
│   └── web/                  # Web 服务器
├── services/                 # 服务层
│   └── ai/                   # AI 服务
└── widgets/                  # 通用 UI 组件
```

---

## 与 Android 版本的对应关系

| Android (Kotlin) | Desktop (Flutter) |
|------------------|-------------------|
| Jetpack Compose | Flutter Widgets |
| ViewModel + StateFlow | Riverpod StateNotifier |
| Room (SQLite) | Drift (SQLite) |
| DataStore | SharedPreferences |
| OkHttp + Ktor | Dio |
| kotlinx.serialization | freezed + json_serializable |
| Navigation Compose | go_router |
| Koin | Riverpod DI |

---

## 贡献

欢迎贡献！请查看 [贡献指南](../../CONTRIBUTING.md)。

1. Fork 项目
2. 创建功能分支 (`git checkout -b feature/amazing-feature`)
3. 提交更改 (`git commit -m 'Add amazing feature'`)
4. 推送到分支 (`git push origin feature/amazing-feature`)
5. 创建 Pull Request

---

## 许可证

本项目采用 MIT 许可证 - 详见 [LICENSE](../../LICENSE) 文件。

---

## 致谢

- [Flutter](https://flutter.dev/) - UI 框架
- [Riverpod](https://riverpod.dev/) - 状态管理
- [Material Design 3](https://m3.material.io/) - 设计规范
- 所有开源贡献者

---

<p align="center">
  Made with ❤️ by RikkaHub Team
</p>
