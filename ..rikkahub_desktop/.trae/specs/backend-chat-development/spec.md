# 后端聊天功能开发 Spec

## Why
当前Flutter Desktop项目已有UI框架和数据模型定义，但聊天服务（ChatService）的核心功能（消息保存、AI调用、流式响应）尚未实现。需要实现完整的后端功能，使应用具备基本的对话能力。

## What Changes

### 核心功能
- **多提供商AI服务支持**：基于OpenAI Chat Completions API格式，支持OpenAI、Anthropic Claude、Google Gemini等主流AI服务
- **流式响应**：支持SSE流式输出，实时显示AI回复内容
- **SQLite持久化**：使用Drift/SQLite存储对话历史、助手配置、提供商设置
- **基础聊天流程**：发送消息→保存用户消息→调用AI API→流式接收回复→保存助手消息→更新UI

### 数据模型完善
- 完善 `ProviderSetting` 模型，支持多种API配置
- 实现 `ConversationRepository` 和 `MessageNodeRepository` 的CRUD操作
- 实现设置持久化（当前助手、默认模型、API Key等）

### 状态管理集成
- 连接 `ChatNotifier` 与 `ChatService`，实现完整的状态流转
- 支持加载状态、错误处理、停止生成等功能

## Impact
- Affected specs: 无现有spec
- Affected code:
  - `lib/services/ai/chat_service.dart` - 补充完整实现
  - `lib/services/ai/provider/` - 新建AI提供商适配器
  - `lib/data/repositories/` - 实现数据仓库层
  - `lib/data/database/` - 新建数据库层（Drift）
  - `lib/features/chat/providers/chat_provider.dart` - 集成真实服务
  - `lib/features/chat/widgets/chat_content.dart` - 接入真实数据

## ADDED Requirements

### Requirement: AI Provider System
系统应提供统一的AI服务接口，支持多种AI提供商。

#### Scenario: 发送消息并获取流式响应
- **WHEN** 用户在聊天界面输入消息并发送
- **THEN** 系统将消息保存到数据库，调用配置的AI提供商API，并以流式方式返回AI回复

#### Scenario: 多提供商切换
- **WHEN** 用户在设置中配置了多个AI提供商（如OpenAI、Claude）
- **THEN** 用户可以在聊天时选择使用哪个提供商和模型

### Requirement: Data Persistence
系统应使用SQLite持久化存储所有关键数据。

#### Scenario: 对话历史持久化
- **WHEN** 用户发送或接收消息
- **THEN** 消息被自动保存到本地SQLite数据库，重启应用后仍可查看

#### Scenario: 助手配置持久化
- **WHEN** 用户创建或修改助手配置
- **THEN** 配置信息被保存到数据库，下次启动时自动加载

### Requirement: Streaming Response
系统应支持Server-Sent Events (SSE)格式的流式响应。

#### Scenario: 实时显示AI回复
- **WHEN** AI正在生成回复
- **THEN** 回复内容逐字/逐块显示在界面上，而非等待完成后一次性展示

## MODIFIED Requirements

### Requirement: ChatService Implementation
现有的 `ChatService` 类需要补充完整实现：
- `_saveUserMessage()` - 保存用户消息到数据库
- `_saveAssistantMessage()` - 保存助手回复到数据库
- `_getMessageHistory()` - 从数据库获取对话历史
- `sendMessage()` - 完整的消息发送和AI调用流程

### Requirement: ChatState Management
现有的 `ChatNotifier` 需要与真实的 `ChatService` 集成：
- 正确处理流式响应状态
- 错误状态的展示和恢复
- 停止生成的功能
