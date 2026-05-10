// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appName => 'RikkaHub';

  @override
  String get navHome => '首页';

  @override
  String get navChat => '对话';

  @override
  String get navSettings => '设置';

  @override
  String get homeWelcome => '欢迎使用 RikkaHub';

  @override
  String get homeSubtitle => '你的 AI 助手平台';

  @override
  String get homeNewChat => '新建对话';

  @override
  String get homeRecentChats => '最近对话';

  @override
  String get homeNoConversations => '暂无对话，开始一段新的对话吧！';

  @override
  String get chatTitle => '对话';

  @override
  String get chatNewChat => '新对话';

  @override
  String get chatSendMessage => '发送消息';

  @override
  String get chatPlaceholder => '输入消息...';

  @override
  String get chatRegenerate => '重新生成';

  @override
  String get chatStopGeneration => '停止生成';

  @override
  String get chatCopy => '复制';

  @override
  String get chatDelete => '删除';

  @override
  String get chatEditTitle => '编辑标题';

  @override
  String get chatExport => '导出对话';

  @override
  String get chatImport => '导入对话';

  @override
  String get chatPin => '置顶';

  @override
  String get chatUnpin => '取消置顶';

  @override
  String get chatBranches => '分支版本';

  @override
  String get chatNoMessages => '还没有消息，开始聊天吧！';

  @override
  String get chatThinking => '思考中...';

  @override
  String get chatGenerating => '正在生成...';

  @override
  String get chatToolCall => '工具调用';

  @override
  String get chatTokenUsage => 'Token 使用量';

  @override
  String get chatInputTokens => '输入 Token';

  @override
  String get chatOutputTokens => '输出 Token';

  @override
  String get settingsTitle => '设置';

  @override
  String get settingsGeneral => '通用设置';

  @override
  String get settingsModels => '模型管理';

  @override
  String get settingsProviders => '供应商管理';

  @override
  String get settingsAssistants => '智能体管理';

  @override
  String get settingsSearch => '搜索服务';

  @override
  String get settingsTts => '语音合成';

  @override
  String get settingsMcp => 'MCP 服务';

  @override
  String get settingsWebServer => 'Web 服务器';

  @override
  String get settingsBackup => '备份与同步';

  @override
  String get settingsAbout => '关于';

  @override
  String get generalThemeMode => '主题模式';

  @override
  String get generalLight => '浅色';

  @override
  String get generalDark => '深色';

  @override
  String get generalSystem => '跟随系统';

  @override
  String get generalLanguage => '语言';

  @override
  String get generalFontSize => '字体大小';

  @override
  String get generalStreamOutput => '流式输出';

  @override
  String get generalDynamicColor => '动态颜色';

  @override
  String get modelsTitle => '模型列表';

  @override
  String get modelsDefaultModel => '默认模型';

  @override
  String get modelsNoModels => '暂无可用模型，请先配置供应商';

  @override
  String get modelsRefresh => '刷新模型列表';

  @override
  String get providersTitle => 'AI 供应商';

  @override
  String get providersAdd => '添加供应商';

  @override
  String get providersEdit => '编辑供应商';

  @override
  String get providersDelete => '删除供应商';

  @override
  String get providersTestConnection => '测试连接';

  @override
  String get providersTypeOpenAI => 'OpenAI 兼容';

  @override
  String get providersTypeGoogle => 'Google Gemini';

  @override
  String get providersTypeClaude => 'Anthropic Claude';

  @override
  String get providersApiUrl => 'API 地址';

  @override
  String get providersApiKey => 'API Key';

  @override
  String get providersAddApiKey => '添加 API Key';

  @override
  String get providersKeyRoulette => '轮询使用多个 Key';

  @override
  String get assistantsTitle => '智能体';

  @override
  String get assistantsCreate => '创建智能体';

  @override
  String get assistantsEdit => '编辑智能体';

  @override
  String get assistantsDelete => '删除智能体';

  @override
  String get assistantsName => '名称';

  @override
  String get assistantsDescription => '描述';

  @override
  String get assistantsSystemPrompt => '系统提示词';

  @override
  String get assistantsTemperature => '温度';

  @override
  String get assistantsMaxTokens => '最大 Token 数';

  @override
  String get assistantsContextSize => '上下文大小';

  @override
  String get assistantsStreamOutput => '流式输出';

  @override
  String get searchTitle => '搜索服务';

  @override
  String get searchEnabled => '启用搜索';

  @override
  String get searchServiceName => '服务名称';

  @override
  String get searchApiKey => 'API Key';

  @override
  String get searchTestSearch => '测试搜索';

  @override
  String get ttsTitle => '语音合成';

  @override
  String get ttsEnabled => '启用 TTS';

  @override
  String get ttsProvider => 'TTS 供应商';

  @override
  String get ttsVoice => '语音';

  @override
  String get ttsSpeed => '语速';

  @override
  String get ttsTest => '测试播放';

  @override
  String get mcpTitle => 'MCP 服务';

  @override
  String get mcpEnabled => '启用 MCP';

  @override
  String get mcpServerName => '服务器名称';

  @override
  String get mcpCommand => '命令';

  @override
  String get mcpArgs => '参数';

  @override
  String get mcpEnv => '环境变量';

  @override
  String get mcpAddServer => '添加服务器';

  @override
  String get webServerTitle => 'Web 服务器';

  @override
  String get webServerEnabled => '启用 Web 服务器';

  @override
  String get webServerPort => '端口';

  @override
  String get webServerPassword => '密码保护';

  @override
  String get webServerStart => '启动服务器';

  @override
  String get webServerStop => '停止服务器';

  @override
  String get webServerAddress => '访问地址';

  @override
  String get backupTitle => '备份与同步';

  @override
  String get backupManual => '手动备份';

  @override
  String get backupRestore => '恢复备份';

  @override
  String get backupAutoSync => '自动同步';

  @override
  String get backupWebDAV => 'WebDAV 同步';

  @override
  String get backupS3 => 'S3 兼容存储';

  @override
  String get backupLastBackup => '上次备份时间';

  @override
  String get backupNever => '从未备份';

  @override
  String get aboutTitle => '关于 RikkaHub';

  @override
  String get aboutVersion => '版本';

  @override
  String get aboutWebsite => '官方网站';

  @override
  String get aboutGitHub => 'GitHub 仓库';

  @override
  String get aboutLicense => '许可证';

  @override
  String get btnSave => '保存';

  @override
  String get btnCancel => '取消';

  @override
  String get btnConfirm => '确认';

  @override
  String get btnDelete => '删除';

  @override
  String get btnEdit => '编辑';

  @override
  String get btnClose => '关闭';

  @override
  String get btnCopy => '复制';

  @override
  String get btnRetry => '重试';

  @override
  String get btnNext => '下一步';

  @override
  String get btnBack => '上一步';

  @override
  String get btnFinish => '完成';

  @override
  String get btnOk => '确定';

  @override
  String get btnYes => '是';

  @override
  String get btnNo => '否';

  @override
  String get errorNetwork => '网络错误';

  @override
  String get errorAuthFailed => '认证失败';

  @override
  String get errorUnknown => '未知错误';

  @override
  String get errorFileNotFound => '文件未找到';

  @override
  String get errorInvalidFormat => '格式无效';

  @override
  String get errorDatabase => '数据库错误';

  @override
  String get successSaved => '保存成功';

  @override
  String get successDeleted => '删除成功';

  @override
  String get successCopied => '已复制到剪贴板';

  @override
  String get successConnected => '连接成功';

  @override
  String get successExported => '导出成功';

  @override
  String get successImported => '导入成功';
}
