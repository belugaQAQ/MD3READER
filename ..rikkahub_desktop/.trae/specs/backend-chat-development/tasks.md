# Tasks

## Phase 1: 数据层基础设施
- [x] Task 1: 搭建Drift数据库层
  - [x] 1.1 添加Drift依赖到pubspec.yaml
  - [x] 1.2 创建数据库表定义（conversations, messages, assistants, provider_settings）
  - [x] 1.3 实现AppDatabase类和数据库初始化逻辑
  - [x] 1.4 创建DAO（Data Access Object）接口定义

## Phase 2: 数据仓库实现
- [x] Task 2: 实现ConversationRepository
  - [x] 2.1 实现CRUD操作（创建、读取、更新、删除对话）
  - [x] 2.2 实现查询方法（按ID查询、获取对话列表）
- [x] Task 3: 实现MessageNodeRepository
  - [x] 3.1 实现消息节点的保存和查询
  - [x] 3.2 实现按对话ID获取消息历史
- [x] Task 4: 实现AssistantRepository和ProviderSettingRepository
  - [x] 4.1 实现助手配置的CRUD操作
  - [x] 4.2 实现提供商设置的CRUD操作

## Phase 3: AI服务层
- [x] Task 5: 实现AI Provider基类和接口
  - [x] 5.1 定义AiProvider抽象接口（streamText方法签名）
  - [x] 5.2 创建MessageChunk数据模型
  - [x] 5.3 实现OpenAI Provider适配器（支持SSE流式响应）
  - [x] 5.4 实现ProviderManager用于管理多个提供商实例
- [x] Task 6: 完善ChatService实现
  - [x] 6.1 实现_saveUserMessage方法
  - [x] 6.2 实现_saveAssistantMessage方法
  - [x] 6.3 完善_getMessageHistory方法
  - [x] 6.4 完善sendMessage的完整流程
  - [x] 6.5 添加错误处理和状态管理

## Phase 4: UI集成
- [x] Task 7: 集成ChatProvider与ChatService
  - [x] 7.1 更新ChatNotifier使用真实的ChatService
  - [x] 7.2 处理流式响应状态的UI更新
  - [x] 7.3 实现错误状态的展示
- [x] Task 8: 更新ChatContent组件接入真实数据
  - [x] 8.1 从ChatProvider获取消息列表
  - [x] 8.2 实现发送消息功能
  - [x] 8.3 显示流式回复内容
  - [x] 8.4 实现停止生成按钮

## Phase 5: 助手配置
- [x] Task 9: 实现基础助手配置功能
  - [x] 9.1 实现默认助手的创建和加载
  - [x] 9.2 在侧边栏显示当前选择的助手
  - [x] 9.3 实现助手切换功能

# Task Dependencies
- [Task 2] depends on [Task 1]
- [Task 3] depends on [Task 1]
- [Task 4] depends on [Task 1]
- [Task 5] depends on [Task 1] (需要ProviderSetting模型)
- [Task 6] depends on [Task 2], [Task 3], [Task 5]
- [Task 7] depends on [Task 6]
- [Task 8] depends on [Task 7]
- [Task 9] depends on [Task 4], [Task 8]
