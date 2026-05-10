// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appName => 'RikkaHub';

  @override
  String get navHome => 'ホーム';

  @override
  String get navChat => 'チャット';

  @override
  String get navSettings => '設定';

  @override
  String get homeWelcome => 'RikkaHubへようこそ';

  @override
  String get homeSubtitle => 'あなたのAIアシスタントプラットフォーム';

  @override
  String get homeNewChat => '新しいチャット';

  @override
  String get homeRecentChats => '最近のチャット';

  @override
  String get homeNoConversations => 'チャットがありません。新しいチャットを始めましょう！';

  @override
  String get chatTitle => 'チャット';

  @override
  String get chatNewChat => '新しいチャット';

  @override
  String get chatSendMessage => 'メッセージを送信';

  @override
  String get chatPlaceholder => 'メッセージを入力...';

  @override
  String get chatRegenerate => '再生成';

  @override
  String get chatStopGeneration => '生成を停止';

  @override
  String get chatCopy => 'コピー';

  @override
  String get chatDelete => '削除';

  @override
  String get chatEditTitle => 'タイトルを編集';

  @override
  String get chatExport => 'チャットをエクスポート';

  @override
  String get chatImport => 'チャットをインポート';

  @override
  String get chatPin => 'ピン留め';

  @override
  String get chatUnpin => 'ピン留め解除';

  @override
  String get chatBranches => 'ブランチバージョン';

  @override
  String get chatNoMessages => 'メッセージがありません。チャットを始めましょう！';

  @override
  String get chatThinking => '思考中...';

  @override
  String get chatGenerating => '生成中...';

  @override
  String get chatToolCall => 'ツール呼び出し';

  @override
  String get chatTokenUsage => 'トークン使用量';

  @override
  String get chatInputTokens => '入力トークン';

  @override
  String get chatOutputTokens => '出力トークン';

  @override
  String get settingsTitle => '設定';

  @override
  String get settingsGeneral => '一般設定';

  @override
  String get settingsModels => 'モデル管理';

  @override
  String get settingsProviders => 'プロバイダー管理';

  @override
  String get settingsAssistants => 'アシスタント管理';

  @override
  String get settingsSearch => '検索サービス';

  @override
  String get settingsTts => '音声合成';

  @override
  String get settingsMcp => 'MCPサービス';

  @override
  String get settingsWebServer => 'Webサーバー';

  @override
  String get settingsBackup => 'バックアップと同期';

  @override
  String get settingsAbout => 'について';

  @override
  String get generalThemeMode => 'テーマモード';

  @override
  String get generalLight => 'ライト';

  @override
  String get generalDark => 'ダーク';

  @override
  String get generalSystem => 'システムに従う';

  @override
  String get generalLanguage => '言語';

  @override
  String get generalFontSize => 'フォントサイズ';

  @override
  String get generalStreamOutput => 'ストリーム出力';

  @override
  String get generalDynamicColor => 'ダイナミックカラー';

  @override
  String get modelsTitle => 'モデル一覧';

  @override
  String get modelsDefaultModel => 'デフォルトモデル';

  @override
  String get modelsNoModels => '利用可能なモデルがありません。プロバイダーを設定してください';

  @override
  String get modelsRefresh => 'モデル一覧を更新';

  @override
  String get providersTitle => 'AIプロバイダー';

  @override
  String get providersAdd => 'プロバイダーを追加';

  @override
  String get providersEdit => 'プロバイダーを編集';

  @override
  String get providersDelete => 'プロバイダーを削除';

  @override
  String get providersTestConnection => '接続テスト';

  @override
  String get providersTypeOpenAI => 'OpenAI互換';

  @override
  String get providersTypeGoogle => 'Google Gemini';

  @override
  String get providersTypeClaude => 'Anthropic Claude';

  @override
  String get providersApiUrl => 'API URL';

  @override
  String get providersApiKey => 'APIキー';

  @override
  String get providersAddApiKey => 'APIキーを追加';

  @override
  String get providersKeyRoulette => '複数のキーをローテーション';

  @override
  String get assistantsTitle => 'アシスタント';

  @override
  String get assistantsCreate => 'アシスタントを作成';

  @override
  String get assistantsEdit => 'アシスタントを編集';

  @override
  String get assistantsDelete => 'アシスタントを削除';

  @override
  String get assistantsName => '名前';

  @override
  String get assistantsDescription => '説明';

  @override
  String get assistantsSystemPrompt => 'システムプロンプト';

  @override
  String get assistantsTemperature => '温度';

  @override
  String get assistantsMaxTokens => '最大トークン数';

  @override
  String get assistantsContextSize => 'コンテキストサイズ';

  @override
  String get assistantsStreamOutput => 'ストリーム出力';

  @override
  String get searchTitle => '検索サービス';

  @override
  String get searchEnabled => '検索を有効化';

  @override
  String get searchServiceName => 'サービス名';

  @override
  String get searchApiKey => 'APIキー';

  @override
  String get searchTestSearch => '検索テスト';

  @override
  String get ttsTitle => '音声合成';

  @override
  String get ttsEnabled => 'TTSを有効化';

  @override
  String get ttsProvider => 'TTSプロバイダー';

  @override
  String get ttsVoice => '音声';

  @override
  String get ttsSpeed => '読み上げ速度';

  @override
  String get ttsTest => '再生テスト';

  @override
  String get mcpTitle => 'MCPサービス';

  @override
  String get mcpEnabled => 'MCPを有効化';

  @override
  String get mcpServerName => 'サーバー名';

  @override
  String get mcpCommand => 'コマンド';

  @override
  String get mcpArgs => '引数';

  @override
  String get mcpEnv => '環境変数';

  @override
  String get mcpAddServer => 'サーバーを追加';

  @override
  String get webServerTitle => 'Webサーバー';

  @override
  String get webServerEnabled => 'Webサーバーを有効化';

  @override
  String get webServerPort => 'ポート';

  @override
  String get webServerPassword => 'パスワード保護';

  @override
  String get webServerStart => 'サーバーを起動';

  @override
  String get webServerStop => 'サーバーを停止';

  @override
  String get webServerAddress => 'アクセスアドレス';

  @override
  String get backupTitle => 'バックアップと同期';

  @override
  String get backupManual => '手動バックアップ';

  @override
  String get backupRestore => 'バックアップから復元';

  @override
  String get backupAutoSync => '自動同期';

  @override
  String get backupWebDAV => 'WebDAV同期';

  @override
  String get backupS3 => 'S3互換ストレージ';

  @override
  String get backupLastBackup => '前回バックアップ日時';

  @override
  String get backupNever => 'バックアップなし';

  @override
  String get aboutTitle => 'RikkaHubについて';

  @override
  String get aboutVersion => 'バージョン';

  @override
  String get aboutWebsite => '公式ウェブサイト';

  @override
  String get aboutGitHub => 'GitHubリポジトリ';

  @override
  String get aboutLicense => 'ライセンス';

  @override
  String get btnSave => '保存';

  @override
  String get btnCancel => 'キャンセル';

  @override
  String get btnConfirm => '確認';

  @override
  String get btnDelete => '削除';

  @override
  String get btnEdit => '編集';

  @override
  String get btnClose => '閉じる';

  @override
  String get btnCopy => 'コピー';

  @override
  String get btnRetry => '再試行';

  @override
  String get btnNext => '次へ';

  @override
  String get btnBack => '戻る';

  @override
  String get btnFinish => '完了';

  @override
  String get btnOk => 'OK';

  @override
  String get btnYes => 'はい';

  @override
  String get btnNo => 'いいえ';

  @override
  String get errorNetwork => 'ネットワークエラー';

  @override
  String get errorAuthFailed => '認証に失敗しました';

  @override
  String get errorUnknown => '不明なエラー';

  @override
  String get errorFileNotFound => 'ファイルが見つかりません';

  @override
  String get errorInvalidFormat => '無効な形式';

  @override
  String get errorDatabase => 'データベースエラー';

  @override
  String get successSaved => '保存しました';

  @override
  String get successDeleted => '削除しました';

  @override
  String get successCopied => 'クリップボードにコピーしました';

  @override
  String get successConnected => '接続に成功しました';

  @override
  String get successExported => 'エクスポートしました';

  @override
  String get successImported => 'インポートしました';
}
