import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ja'),
    Locale('ko'),
    Locale('zh'),
  ];

  /// 应用名称
  ///
  /// In zh, this message translates to:
  /// **'RikkaHub'**
  String get appName;

  /// No description provided for @navHome.
  ///
  /// In zh, this message translates to:
  /// **'首页'**
  String get navHome;

  /// No description provided for @navChat.
  ///
  /// In zh, this message translates to:
  /// **'对话'**
  String get navChat;

  /// No description provided for @navSettings.
  ///
  /// In zh, this message translates to:
  /// **'设置'**
  String get navSettings;

  /// No description provided for @homeWelcome.
  ///
  /// In zh, this message translates to:
  /// **'欢迎使用 RikkaHub'**
  String get homeWelcome;

  /// No description provided for @homeSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'你的 AI 助手平台'**
  String get homeSubtitle;

  /// No description provided for @homeNewChat.
  ///
  /// In zh, this message translates to:
  /// **'新建对话'**
  String get homeNewChat;

  /// No description provided for @homeRecentChats.
  ///
  /// In zh, this message translates to:
  /// **'最近对话'**
  String get homeRecentChats;

  /// No description provided for @homeNoConversations.
  ///
  /// In zh, this message translates to:
  /// **'暂无对话，开始一段新的对话吧！'**
  String get homeNoConversations;

  /// No description provided for @chatTitle.
  ///
  /// In zh, this message translates to:
  /// **'对话'**
  String get chatTitle;

  /// No description provided for @chatNewChat.
  ///
  /// In zh, this message translates to:
  /// **'新对话'**
  String get chatNewChat;

  /// No description provided for @chatSendMessage.
  ///
  /// In zh, this message translates to:
  /// **'发送消息'**
  String get chatSendMessage;

  /// No description provided for @chatPlaceholder.
  ///
  /// In zh, this message translates to:
  /// **'输入消息...'**
  String get chatPlaceholder;

  /// No description provided for @chatRegenerate.
  ///
  /// In zh, this message translates to:
  /// **'重新生成'**
  String get chatRegenerate;

  /// No description provided for @chatStopGeneration.
  ///
  /// In zh, this message translates to:
  /// **'停止生成'**
  String get chatStopGeneration;

  /// No description provided for @chatCopy.
  ///
  /// In zh, this message translates to:
  /// **'复制'**
  String get chatCopy;

  /// No description provided for @chatDelete.
  ///
  /// In zh, this message translates to:
  /// **'删除'**
  String get chatDelete;

  /// No description provided for @chatEditTitle.
  ///
  /// In zh, this message translates to:
  /// **'编辑标题'**
  String get chatEditTitle;

  /// No description provided for @chatExport.
  ///
  /// In zh, this message translates to:
  /// **'导出对话'**
  String get chatExport;

  /// No description provided for @chatImport.
  ///
  /// In zh, this message translates to:
  /// **'导入对话'**
  String get chatImport;

  /// No description provided for @chatPin.
  ///
  /// In zh, this message translates to:
  /// **'置顶'**
  String get chatPin;

  /// No description provided for @chatUnpin.
  ///
  /// In zh, this message translates to:
  /// **'取消置顶'**
  String get chatUnpin;

  /// No description provided for @chatBranches.
  ///
  /// In zh, this message translates to:
  /// **'分支版本'**
  String get chatBranches;

  /// No description provided for @chatNoMessages.
  ///
  /// In zh, this message translates to:
  /// **'还没有消息，开始聊天吧！'**
  String get chatNoMessages;

  /// No description provided for @chatThinking.
  ///
  /// In zh, this message translates to:
  /// **'思考中...'**
  String get chatThinking;

  /// No description provided for @chatGenerating.
  ///
  /// In zh, this message translates to:
  /// **'正在生成...'**
  String get chatGenerating;

  /// No description provided for @chatToolCall.
  ///
  /// In zh, this message translates to:
  /// **'工具调用'**
  String get chatToolCall;

  /// No description provided for @chatTokenUsage.
  ///
  /// In zh, this message translates to:
  /// **'Token 使用量'**
  String get chatTokenUsage;

  /// No description provided for @chatInputTokens.
  ///
  /// In zh, this message translates to:
  /// **'输入 Token'**
  String get chatInputTokens;

  /// No description provided for @chatOutputTokens.
  ///
  /// In zh, this message translates to:
  /// **'输出 Token'**
  String get chatOutputTokens;

  /// No description provided for @settingsTitle.
  ///
  /// In zh, this message translates to:
  /// **'设置'**
  String get settingsTitle;

  /// No description provided for @settingsGeneral.
  ///
  /// In zh, this message translates to:
  /// **'通用设置'**
  String get settingsGeneral;

  /// No description provided for @settingsModels.
  ///
  /// In zh, this message translates to:
  /// **'模型管理'**
  String get settingsModels;

  /// No description provided for @settingsProviders.
  ///
  /// In zh, this message translates to:
  /// **'供应商管理'**
  String get settingsProviders;

  /// No description provided for @settingsAssistants.
  ///
  /// In zh, this message translates to:
  /// **'智能体管理'**
  String get settingsAssistants;

  /// No description provided for @settingsSearch.
  ///
  /// In zh, this message translates to:
  /// **'搜索服务'**
  String get settingsSearch;

  /// No description provided for @settingsTts.
  ///
  /// In zh, this message translates to:
  /// **'语音合成'**
  String get settingsTts;

  /// No description provided for @settingsMcp.
  ///
  /// In zh, this message translates to:
  /// **'MCP 服务'**
  String get settingsMcp;

  /// No description provided for @settingsWebServer.
  ///
  /// In zh, this message translates to:
  /// **'Web 服务器'**
  String get settingsWebServer;

  /// No description provided for @settingsBackup.
  ///
  /// In zh, this message translates to:
  /// **'备份与同步'**
  String get settingsBackup;

  /// No description provided for @settingsAbout.
  ///
  /// In zh, this message translates to:
  /// **'关于'**
  String get settingsAbout;

  /// No description provided for @generalThemeMode.
  ///
  /// In zh, this message translates to:
  /// **'主题模式'**
  String get generalThemeMode;

  /// No description provided for @generalLight.
  ///
  /// In zh, this message translates to:
  /// **'浅色'**
  String get generalLight;

  /// No description provided for @generalDark.
  ///
  /// In zh, this message translates to:
  /// **'深色'**
  String get generalDark;

  /// No description provided for @generalSystem.
  ///
  /// In zh, this message translates to:
  /// **'跟随系统'**
  String get generalSystem;

  /// No description provided for @generalLanguage.
  ///
  /// In zh, this message translates to:
  /// **'语言'**
  String get generalLanguage;

  /// No description provided for @generalFontSize.
  ///
  /// In zh, this message translates to:
  /// **'字体大小'**
  String get generalFontSize;

  /// No description provided for @generalStreamOutput.
  ///
  /// In zh, this message translates to:
  /// **'流式输出'**
  String get generalStreamOutput;

  /// No description provided for @generalDynamicColor.
  ///
  /// In zh, this message translates to:
  /// **'动态颜色'**
  String get generalDynamicColor;

  /// No description provided for @modelsTitle.
  ///
  /// In zh, this message translates to:
  /// **'模型列表'**
  String get modelsTitle;

  /// No description provided for @modelsDefaultModel.
  ///
  /// In zh, this message translates to:
  /// **'默认模型'**
  String get modelsDefaultModel;

  /// No description provided for @modelsNoModels.
  ///
  /// In zh, this message translates to:
  /// **'暂无可用模型，请先配置供应商'**
  String get modelsNoModels;

  /// No description provided for @modelsRefresh.
  ///
  /// In zh, this message translates to:
  /// **'刷新模型列表'**
  String get modelsRefresh;

  /// No description provided for @providersTitle.
  ///
  /// In zh, this message translates to:
  /// **'AI 供应商'**
  String get providersTitle;

  /// No description provided for @providersAdd.
  ///
  /// In zh, this message translates to:
  /// **'添加供应商'**
  String get providersAdd;

  /// No description provided for @providersEdit.
  ///
  /// In zh, this message translates to:
  /// **'编辑供应商'**
  String get providersEdit;

  /// No description provided for @providersDelete.
  ///
  /// In zh, this message translates to:
  /// **'删除供应商'**
  String get providersDelete;

  /// No description provided for @providersTestConnection.
  ///
  /// In zh, this message translates to:
  /// **'测试连接'**
  String get providersTestConnection;

  /// No description provided for @providersTypeOpenAI.
  ///
  /// In zh, this message translates to:
  /// **'OpenAI 兼容'**
  String get providersTypeOpenAI;

  /// No description provided for @providersTypeGoogle.
  ///
  /// In zh, this message translates to:
  /// **'Google Gemini'**
  String get providersTypeGoogle;

  /// No description provided for @providersTypeClaude.
  ///
  /// In zh, this message translates to:
  /// **'Anthropic Claude'**
  String get providersTypeClaude;

  /// No description provided for @providersApiUrl.
  ///
  /// In zh, this message translates to:
  /// **'API 地址'**
  String get providersApiUrl;

  /// No description provided for @providersApiKey.
  ///
  /// In zh, this message translates to:
  /// **'API Key'**
  String get providersApiKey;

  /// No description provided for @providersAddApiKey.
  ///
  /// In zh, this message translates to:
  /// **'添加 API Key'**
  String get providersAddApiKey;

  /// No description provided for @providersKeyRoulette.
  ///
  /// In zh, this message translates to:
  /// **'轮询使用多个 Key'**
  String get providersKeyRoulette;

  /// No description provided for @assistantsTitle.
  ///
  /// In zh, this message translates to:
  /// **'智能体'**
  String get assistantsTitle;

  /// No description provided for @assistantsCreate.
  ///
  /// In zh, this message translates to:
  /// **'创建智能体'**
  String get assistantsCreate;

  /// No description provided for @assistantsEdit.
  ///
  /// In zh, this message translates to:
  /// **'编辑智能体'**
  String get assistantsEdit;

  /// No description provided for @assistantsDelete.
  ///
  /// In zh, this message translates to:
  /// **'删除智能体'**
  String get assistantsDelete;

  /// No description provided for @assistantsName.
  ///
  /// In zh, this message translates to:
  /// **'名称'**
  String get assistantsName;

  /// No description provided for @assistantsDescription.
  ///
  /// In zh, this message translates to:
  /// **'描述'**
  String get assistantsDescription;

  /// No description provided for @assistantsSystemPrompt.
  ///
  /// In zh, this message translates to:
  /// **'系统提示词'**
  String get assistantsSystemPrompt;

  /// No description provided for @assistantsTemperature.
  ///
  /// In zh, this message translates to:
  /// **'温度'**
  String get assistantsTemperature;

  /// No description provided for @assistantsMaxTokens.
  ///
  /// In zh, this message translates to:
  /// **'最大 Token 数'**
  String get assistantsMaxTokens;

  /// No description provided for @assistantsContextSize.
  ///
  /// In zh, this message translates to:
  /// **'上下文大小'**
  String get assistantsContextSize;

  /// No description provided for @assistantsStreamOutput.
  ///
  /// In zh, this message translates to:
  /// **'流式输出'**
  String get assistantsStreamOutput;

  /// No description provided for @searchTitle.
  ///
  /// In zh, this message translates to:
  /// **'搜索服务'**
  String get searchTitle;

  /// No description provided for @searchEnabled.
  ///
  /// In zh, this message translates to:
  /// **'启用搜索'**
  String get searchEnabled;

  /// No description provided for @searchServiceName.
  ///
  /// In zh, this message translates to:
  /// **'服务名称'**
  String get searchServiceName;

  /// No description provided for @searchApiKey.
  ///
  /// In zh, this message translates to:
  /// **'API Key'**
  String get searchApiKey;

  /// No description provided for @searchTestSearch.
  ///
  /// In zh, this message translates to:
  /// **'测试搜索'**
  String get searchTestSearch;

  /// No description provided for @ttsTitle.
  ///
  /// In zh, this message translates to:
  /// **'语音合成'**
  String get ttsTitle;

  /// No description provided for @ttsEnabled.
  ///
  /// In zh, this message translates to:
  /// **'启用 TTS'**
  String get ttsEnabled;

  /// No description provided for @ttsProvider.
  ///
  /// In zh, this message translates to:
  /// **'TTS 供应商'**
  String get ttsProvider;

  /// No description provided for @ttsVoice.
  ///
  /// In zh, this message translates to:
  /// **'语音'**
  String get ttsVoice;

  /// No description provided for @ttsSpeed.
  ///
  /// In zh, this message translates to:
  /// **'语速'**
  String get ttsSpeed;

  /// No description provided for @ttsTest.
  ///
  /// In zh, this message translates to:
  /// **'测试播放'**
  String get ttsTest;

  /// No description provided for @mcpTitle.
  ///
  /// In zh, this message translates to:
  /// **'MCP 服务'**
  String get mcpTitle;

  /// No description provided for @mcpEnabled.
  ///
  /// In zh, this message translates to:
  /// **'启用 MCP'**
  String get mcpEnabled;

  /// No description provided for @mcpServerName.
  ///
  /// In zh, this message translates to:
  /// **'服务器名称'**
  String get mcpServerName;

  /// No description provided for @mcpCommand.
  ///
  /// In zh, this message translates to:
  /// **'命令'**
  String get mcpCommand;

  /// No description provided for @mcpArgs.
  ///
  /// In zh, this message translates to:
  /// **'参数'**
  String get mcpArgs;

  /// No description provided for @mcpEnv.
  ///
  /// In zh, this message translates to:
  /// **'环境变量'**
  String get mcpEnv;

  /// No description provided for @mcpAddServer.
  ///
  /// In zh, this message translates to:
  /// **'添加服务器'**
  String get mcpAddServer;

  /// No description provided for @webServerTitle.
  ///
  /// In zh, this message translates to:
  /// **'Web 服务器'**
  String get webServerTitle;

  /// No description provided for @webServerEnabled.
  ///
  /// In zh, this message translates to:
  /// **'启用 Web 服务器'**
  String get webServerEnabled;

  /// No description provided for @webServerPort.
  ///
  /// In zh, this message translates to:
  /// **'端口'**
  String get webServerPort;

  /// No description provided for @webServerPassword.
  ///
  /// In zh, this message translates to:
  /// **'密码保护'**
  String get webServerPassword;

  /// No description provided for @webServerStart.
  ///
  /// In zh, this message translates to:
  /// **'启动服务器'**
  String get webServerStart;

  /// No description provided for @webServerStop.
  ///
  /// In zh, this message translates to:
  /// **'停止服务器'**
  String get webServerStop;

  /// No description provided for @webServerAddress.
  ///
  /// In zh, this message translates to:
  /// **'访问地址'**
  String get webServerAddress;

  /// No description provided for @backupTitle.
  ///
  /// In zh, this message translates to:
  /// **'备份与同步'**
  String get backupTitle;

  /// No description provided for @backupManual.
  ///
  /// In zh, this message translates to:
  /// **'手动备份'**
  String get backupManual;

  /// No description provided for @backupRestore.
  ///
  /// In zh, this message translates to:
  /// **'恢复备份'**
  String get backupRestore;

  /// No description provided for @backupAutoSync.
  ///
  /// In zh, this message translates to:
  /// **'自动同步'**
  String get backupAutoSync;

  /// No description provided for @backupWebDAV.
  ///
  /// In zh, this message translates to:
  /// **'WebDAV 同步'**
  String get backupWebDAV;

  /// No description provided for @backupS3.
  ///
  /// In zh, this message translates to:
  /// **'S3 兼容存储'**
  String get backupS3;

  /// No description provided for @backupLastBackup.
  ///
  /// In zh, this message translates to:
  /// **'上次备份时间'**
  String get backupLastBackup;

  /// No description provided for @backupNever.
  ///
  /// In zh, this message translates to:
  /// **'从未备份'**
  String get backupNever;

  /// No description provided for @aboutTitle.
  ///
  /// In zh, this message translates to:
  /// **'关于 RikkaHub'**
  String get aboutTitle;

  /// No description provided for @aboutVersion.
  ///
  /// In zh, this message translates to:
  /// **'版本'**
  String get aboutVersion;

  /// No description provided for @aboutWebsite.
  ///
  /// In zh, this message translates to:
  /// **'官方网站'**
  String get aboutWebsite;

  /// No description provided for @aboutGitHub.
  ///
  /// In zh, this message translates to:
  /// **'GitHub 仓库'**
  String get aboutGitHub;

  /// No description provided for @aboutLicense.
  ///
  /// In zh, this message translates to:
  /// **'许可证'**
  String get aboutLicense;

  /// No description provided for @btnSave.
  ///
  /// In zh, this message translates to:
  /// **'保存'**
  String get btnSave;

  /// No description provided for @btnCancel.
  ///
  /// In zh, this message translates to:
  /// **'取消'**
  String get btnCancel;

  /// No description provided for @btnConfirm.
  ///
  /// In zh, this message translates to:
  /// **'确认'**
  String get btnConfirm;

  /// No description provided for @btnDelete.
  ///
  /// In zh, this message translates to:
  /// **'删除'**
  String get btnDelete;

  /// No description provided for @btnEdit.
  ///
  /// In zh, this message translates to:
  /// **'编辑'**
  String get btnEdit;

  /// No description provided for @btnClose.
  ///
  /// In zh, this message translates to:
  /// **'关闭'**
  String get btnClose;

  /// No description provided for @btnCopy.
  ///
  /// In zh, this message translates to:
  /// **'复制'**
  String get btnCopy;

  /// No description provided for @btnRetry.
  ///
  /// In zh, this message translates to:
  /// **'重试'**
  String get btnRetry;

  /// No description provided for @btnNext.
  ///
  /// In zh, this message translates to:
  /// **'下一步'**
  String get btnNext;

  /// No description provided for @btnBack.
  ///
  /// In zh, this message translates to:
  /// **'上一步'**
  String get btnBack;

  /// No description provided for @btnFinish.
  ///
  /// In zh, this message translates to:
  /// **'完成'**
  String get btnFinish;

  /// No description provided for @btnOk.
  ///
  /// In zh, this message translates to:
  /// **'确定'**
  String get btnOk;

  /// No description provided for @btnYes.
  ///
  /// In zh, this message translates to:
  /// **'是'**
  String get btnYes;

  /// No description provided for @btnNo.
  ///
  /// In zh, this message translates to:
  /// **'否'**
  String get btnNo;

  /// No description provided for @errorNetwork.
  ///
  /// In zh, this message translates to:
  /// **'网络错误'**
  String get errorNetwork;

  /// No description provided for @errorAuthFailed.
  ///
  /// In zh, this message translates to:
  /// **'认证失败'**
  String get errorAuthFailed;

  /// No description provided for @errorUnknown.
  ///
  /// In zh, this message translates to:
  /// **'未知错误'**
  String get errorUnknown;

  /// No description provided for @errorFileNotFound.
  ///
  /// In zh, this message translates to:
  /// **'文件未找到'**
  String get errorFileNotFound;

  /// No description provided for @errorInvalidFormat.
  ///
  /// In zh, this message translates to:
  /// **'格式无效'**
  String get errorInvalidFormat;

  /// No description provided for @errorDatabase.
  ///
  /// In zh, this message translates to:
  /// **'数据库错误'**
  String get errorDatabase;

  /// No description provided for @successSaved.
  ///
  /// In zh, this message translates to:
  /// **'保存成功'**
  String get successSaved;

  /// No description provided for @successDeleted.
  ///
  /// In zh, this message translates to:
  /// **'删除成功'**
  String get successDeleted;

  /// No description provided for @successCopied.
  ///
  /// In zh, this message translates to:
  /// **'已复制到剪贴板'**
  String get successCopied;

  /// No description provided for @successConnected.
  ///
  /// In zh, this message translates to:
  /// **'连接成功'**
  String get successConnected;

  /// No description provided for @successExported.
  ///
  /// In zh, this message translates to:
  /// **'导出成功'**
  String get successExported;

  /// No description provided for @successImported.
  ///
  /// In zh, this message translates to:
  /// **'导入成功'**
  String get successImported;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'ja', 'ko', 'zh'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
