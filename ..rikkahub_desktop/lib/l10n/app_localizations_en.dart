// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'RikkaHub';

  @override
  String get navHome => 'Home';

  @override
  String get navChat => 'Chat';

  @override
  String get navSettings => 'Settings';

  @override
  String get homeWelcome => 'Welcome to RikkaHub';

  @override
  String get homeSubtitle => 'Your AI Assistant Platform';

  @override
  String get homeNewChat => 'New Chat';

  @override
  String get homeRecentChats => 'Recent Chats';

  @override
  String get homeNoConversations => 'No conversations yet, start a new one!';

  @override
  String get chatTitle => 'Chat';

  @override
  String get chatNewChat => 'New Chat';

  @override
  String get chatSendMessage => 'Send Message';

  @override
  String get chatPlaceholder => 'Type a message...';

  @override
  String get chatRegenerate => 'Regenerate';

  @override
  String get chatStopGeneration => 'Stop Generation';

  @override
  String get chatCopy => 'Copy';

  @override
  String get chatDelete => 'Delete';

  @override
  String get chatEditTitle => 'Edit Title';

  @override
  String get chatExport => 'Export Chat';

  @override
  String get chatImport => 'Import Chat';

  @override
  String get chatPin => 'Pin';

  @override
  String get chatUnpin => 'Unpin';

  @override
  String get chatBranches => 'Branch Versions';

  @override
  String get chatNoMessages => 'No messages yet, start chatting!';

  @override
  String get chatThinking => 'Thinking...';

  @override
  String get chatGenerating => 'Generating...';

  @override
  String get chatToolCall => 'Tool Call';

  @override
  String get chatTokenUsage => 'Token Usage';

  @override
  String get chatInputTokens => 'Input Tokens';

  @override
  String get chatOutputTokens => 'Output Tokens';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsGeneral => 'General';

  @override
  String get settingsModels => 'Model Management';

  @override
  String get settingsProviders => 'Provider Management';

  @override
  String get settingsAssistants => 'Assistant Management';

  @override
  String get settingsSearch => 'Search Services';

  @override
  String get settingsTts => 'Text-to-Speech';

  @override
  String get settingsMcp => 'MCP Services';

  @override
  String get settingsWebServer => 'Web Server';

  @override
  String get settingsBackup => 'Backup & Sync';

  @override
  String get settingsAbout => 'About';

  @override
  String get generalThemeMode => 'Theme Mode';

  @override
  String get generalLight => 'Light';

  @override
  String get generalDark => 'Dark';

  @override
  String get generalSystem => 'Follow System';

  @override
  String get generalLanguage => 'Language';

  @override
  String get generalFontSize => 'Font Size';

  @override
  String get generalStreamOutput => 'Stream Output';

  @override
  String get generalDynamicColor => 'Dynamic Color';

  @override
  String get modelsTitle => 'Model List';

  @override
  String get modelsDefaultModel => 'Default Model';

  @override
  String get modelsNoModels =>
      'No models available, please configure a provider first';

  @override
  String get modelsRefresh => 'Refresh Model List';

  @override
  String get providersTitle => 'AI Providers';

  @override
  String get providersAdd => 'Add Provider';

  @override
  String get providersEdit => 'Edit Provider';

  @override
  String get providersDelete => 'Delete Provider';

  @override
  String get providersTestConnection => 'Test Connection';

  @override
  String get providersTypeOpenAI => 'OpenAI Compatible';

  @override
  String get providersTypeGoogle => 'Google Gemini';

  @override
  String get providersTypeClaude => 'Anthropic Claude';

  @override
  String get providersApiUrl => 'API URL';

  @override
  String get providersApiKey => 'API Key';

  @override
  String get providersAddApiKey => 'Add API Key';

  @override
  String get providersKeyRoulette => 'Rotate Multiple Keys';

  @override
  String get assistantsTitle => 'Assistants';

  @override
  String get assistantsCreate => 'Create Assistant';

  @override
  String get assistantsEdit => 'Edit Assistant';

  @override
  String get assistantsDelete => 'Delete Assistant';

  @override
  String get assistantsName => 'Name';

  @override
  String get assistantsDescription => 'Description';

  @override
  String get assistantsSystemPrompt => 'System Prompt';

  @override
  String get assistantsTemperature => 'Temperature';

  @override
  String get assistantsMaxTokens => 'Max Tokens';

  @override
  String get assistantsContextSize => 'Context Size';

  @override
  String get assistantsStreamOutput => 'Stream Output';

  @override
  String get searchTitle => 'Search Services';

  @override
  String get searchEnabled => 'Enable Search';

  @override
  String get searchServiceName => 'Service Name';

  @override
  String get searchApiKey => 'API Key';

  @override
  String get searchTestSearch => 'Test Search';

  @override
  String get ttsTitle => 'Text-to-Speech';

  @override
  String get ttsEnabled => 'Enable TTS';

  @override
  String get ttsProvider => 'TTS Provider';

  @override
  String get ttsVoice => 'Voice';

  @override
  String get ttsSpeed => 'Speech Rate';

  @override
  String get ttsTest => 'Test Playback';

  @override
  String get mcpTitle => 'MCP Services';

  @override
  String get mcpEnabled => 'Enable MCP';

  @override
  String get mcpServerName => 'Server Name';

  @override
  String get mcpCommand => 'Command';

  @override
  String get mcpArgs => 'Arguments';

  @override
  String get mcpEnv => 'Environment Variables';

  @override
  String get mcpAddServer => 'Add Server';

  @override
  String get webServerTitle => 'Web Server';

  @override
  String get webServerEnabled => 'Enable Web Server';

  @override
  String get webServerPort => 'Port';

  @override
  String get webServerPassword => 'Password Protection';

  @override
  String get webServerStart => 'Start Server';

  @override
  String get webServerStop => 'Stop Server';

  @override
  String get webServerAddress => 'Access Address';

  @override
  String get backupTitle => 'Backup & Sync';

  @override
  String get backupManual => 'Manual Backup';

  @override
  String get backupRestore => 'Restore Backup';

  @override
  String get backupAutoSync => 'Auto Sync';

  @override
  String get backupWebDAV => 'WebDAV Sync';

  @override
  String get backupS3 => 'S3 Compatible Storage';

  @override
  String get backupLastBackup => 'Last Backup Time';

  @override
  String get backupNever => 'Never Backed Up';

  @override
  String get aboutTitle => 'About RikkaHub';

  @override
  String get aboutVersion => 'Version';

  @override
  String get aboutWebsite => 'Official Website';

  @override
  String get aboutGitHub => 'GitHub Repository';

  @override
  String get aboutLicense => 'License';

  @override
  String get btnSave => 'Save';

  @override
  String get btnCancel => 'Cancel';

  @override
  String get btnConfirm => 'Confirm';

  @override
  String get btnDelete => 'Delete';

  @override
  String get btnEdit => 'Edit';

  @override
  String get btnClose => 'Close';

  @override
  String get btnCopy => 'Copy';

  @override
  String get btnRetry => 'Retry';

  @override
  String get btnNext => 'Next';

  @override
  String get btnBack => 'Back';

  @override
  String get btnFinish => 'Finish';

  @override
  String get btnOk => 'OK';

  @override
  String get btnYes => 'Yes';

  @override
  String get btnNo => 'No';

  @override
  String get errorNetwork => 'Network Error';

  @override
  String get errorAuthFailed => 'Authentication Failed';

  @override
  String get errorUnknown => 'Unknown Error';

  @override
  String get errorFileNotFound => 'File Not Found';

  @override
  String get errorInvalidFormat => 'Invalid Format';

  @override
  String get errorDatabase => 'Database Error';

  @override
  String get successSaved => 'Saved Successfully';

  @override
  String get successDeleted => 'Deleted Successfully';

  @override
  String get successCopied => 'Copied to Clipboard';

  @override
  String get successConnected => 'Connected Successfully';

  @override
  String get successExported => 'Exported Successfully';

  @override
  String get successImported => 'Imported Successfully';
}
