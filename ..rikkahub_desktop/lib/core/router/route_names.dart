class AppRoutes {
  AppRoutes._();

  static const String home = '/';

  static const String chat = '/chat';
  static const String chatNew = '$chat/new';
  static const String chatDetail = '$chat/:id';

  static const String assistant = '/assistants';
  static const String assistantDetail = '$assistant/:id';

  static const String settings = '/settings';
  static const String settingsGeneral = '$settings/general';
  static const String settingsModels = '$settings/models';
  static const String settingsProviders = '$settings/providers';
  static const String settingsAssistants = '$settings/assistants';
  static const String settingsSearch = '$settings/search';
  static const String settingsTts = '$settings/tts';
  static const String settingsMcp = '$settings/mcp';
  static const String settingsWebServer = '$settings/web-server';
  static const String settingsBackup = '$settings/backup';
  static const String settingsAbout = '$settings/about';
}
