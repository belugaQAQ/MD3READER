// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get appName => 'RikkaHub';

  @override
  String get navHome => '홈';

  @override
  String get navChat => '대화';

  @override
  String get navSettings => '설정';

  @override
  String get homeWelcome => 'RikkaHub에 오신 것을 환영합니다';

  @override
  String get homeSubtitle => '당신의 AI 어시스턴트 플랫폼';

  @override
  String get homeNewChat => '새 대화';

  @override
  String get homeRecentChats => '최근 대화';

  @override
  String get homeNoConversations => '대화가 없습니다. 새 대화를 시작해보세요!';

  @override
  String get chatTitle => '대화';

  @override
  String get chatNewChat => '새 대화';

  @override
  String get chatSendMessage => '메시지 보내기';

  @override
  String get chatPlaceholder => '메시지를 입력하세요...';

  @override
  String get chatRegenerate => '다시 생성';

  @override
  String get chatStopGeneration => '생성 중지';

  @override
  String get chatCopy => '복사';

  @override
  String get chatDelete => '삭제';

  @override
  String get chatEditTitle => '제목 편집';

  @override
  String get chatExport => '대화 내보내기';

  @override
  String get chatImport => '대화 가져오기';

  @override
  String get chatPin => '고정';

  @override
  String get chatUnpin => '고정 해제';

  @override
  String get chatBranches => '브랜치 버전';

  @override
  String get chatNoMessages => '아직 메시지가 없습니다. 대화를 시작해보세요!';

  @override
  String get chatThinking => '생각 중...';

  @override
  String get chatGenerating => '생성 중...';

  @override
  String get chatToolCall => '도구 호출';

  @override
  String get chatTokenUsage => '토큰 사용량';

  @override
  String get chatInputTokens => '입력 토큰';

  @override
  String get chatOutputTokens => '출력 토큰';

  @override
  String get settingsTitle => '설정';

  @override
  String get settingsGeneral => '일반 설정';

  @override
  String get settingsModels => '모델 관리';

  @override
  String get settingsProviders => '공급자 관리';

  @override
  String get settingsAssistants => '어시스턴트 관리';

  @override
  String get settingsSearch => '검색 서비스';

  @override
  String get settingsTts => '음성 합성';

  @override
  String get settingsMcp => 'MCP 서비스';

  @override
  String get settingsWebServer => '웹 서버';

  @override
  String get settingsBackup => '백업 및 동기화';

  @override
  String get settingsAbout => '정보';

  @override
  String get generalThemeMode => '테마 모드';

  @override
  String get generalLight => '라이트';

  @override
  String get generalDark => '다크';

  @override
  String get generalSystem => '시스템 따르기';

  @override
  String get generalLanguage => '언어';

  @override
  String get generalFontSize => '글꼴 크기';

  @override
  String get generalStreamOutput => '스트림 출력';

  @override
  String get generalDynamicColor => '동적 색상';

  @override
  String get modelsTitle => '모델 목록';

  @override
  String get modelsDefaultModel => '기본 모델';

  @override
  String get modelsNoModels => '사용 가능한 모델이 없습니다. 공급자를 먼저 설정해주세요';

  @override
  String get modelsRefresh => '모델 목록 새로고침';

  @override
  String get providersTitle => 'AI 공급자';

  @override
  String get providersAdd => '공급자 추가';

  @override
  String get providersEdit => '공급자 편집';

  @override
  String get providersDelete => '공급자 삭제';

  @override
  String get providersTestConnection => '연결 테스트';

  @override
  String get providersTypeOpenAI => 'OpenAI 호환';

  @override
  String get providersTypeGoogle => 'Google Gemini';

  @override
  String get providersTypeClaude => 'Anthropic Claude';

  @override
  String get providersApiUrl => 'API 주소';

  @override
  String get providersApiKey => 'API 키';

  @override
  String get providersAddApiKey => 'API 키 추가';

  @override
  String get providersKeyRoulette => '여러 키 순환 사용';

  @override
  String get assistantsTitle => '어시스턴트';

  @override
  String get assistantsCreate => '어시스턴트 생성';

  @override
  String get assistantsEdit => '어시스턴트 편집';

  @override
  String get assistantsDelete => '어시스턴트 삭제';

  @override
  String get assistantsName => '이름';

  @override
  String get assistantsDescription => '설명';

  @override
  String get assistantsSystemPrompt => '시스템 프롬프트';

  @override
  String get assistantsTemperature => '온도';

  @override
  String get assistantsMaxTokens => '최대 토큰 수';

  @override
  String get assistantsContextSize => '컨텍스트 크기';

  @override
  String get assistantsStreamOutput => '스트림 출력';

  @override
  String get searchTitle => '검색 서비스';

  @override
  String get searchEnabled => '검색 사용';

  @override
  String get searchServiceName => '서비스 이름';

  @override
  String get searchApiKey => 'API 키';

  @override
  String get searchTestSearch => '검색 테스트';

  @override
  String get ttsTitle => '음성 합성';

  @override
  String get ttsEnabled => 'TTS 사용';

  @override
  String get ttsProvider => 'TTS 공급자';

  @override
  String get ttsVoice => '목소리';

  @override
  String get ttsSpeed => '속도';

  @override
  String get ttsTest => '재생 테스트';

  @override
  String get mcpTitle => 'MCP 서비스';

  @override
  String get mcpEnabled => 'MCP 사용';

  @override
  String get mcpServerName => '서버 이름';

  @override
  String get mcpCommand => '명령어';

  @override
  String get mcpArgs => '인수';

  @override
  String get mcpEnv => '환경 변수';

  @override
  String get mcpAddServer => '서버 추가';

  @override
  String get webServerTitle => '웹 서버';

  @override
  String get webServerEnabled => '웹 서버 사용';

  @override
  String get webServerPort => '포트';

  @override
  String get webServerPassword => '비밀번호 보호';

  @override
  String get webServerStart => '서버 시작';

  @override
  String get webServerStop => '서버 중지';

  @override
  String get webServerAddress => '접속 주소';

  @override
  String get backupTitle => '백업 및 동기화';

  @override
  String get backupManual => '수동 백업';

  @override
  String get backupRestore => '백업 복원';

  @override
  String get backupAutoSync => '자동 동기화';

  @override
  String get backupWebDAV => 'WebDAV 동기화';

  @override
  String get backupS3 => 'S3 호환 스토리지';

  @override
  String get backupLastBackup => '마지막 백업 시간';

  @override
  String get backupNever => '백업 기록 없음';

  @override
  String get aboutTitle => 'RikkaHub 정보';

  @override
  String get aboutVersion => '버전';

  @override
  String get aboutWebsite => '공식 웹사이트';

  @override
  String get aboutGitHub => 'GitHub 저장소';

  @override
  String get aboutLicense => '라이선스';

  @override
  String get btnSave => '저장';

  @override
  String get btnCancel => '취소';

  @override
  String get btnConfirm => '확인';

  @override
  String get btnDelete => '삭제';

  @override
  String get btnEdit => '편집';

  @override
  String get btnClose => '닫기';

  @override
  String get btnCopy => '복사';

  @override
  String get btnRetry => '재시도';

  @override
  String get btnNext => '다음';

  @override
  String get btnBack => '이전';

  @override
  String get btnFinish => '완료';

  @override
  String get btnOk => '확인';

  @override
  String get btnYes => '예';

  @override
  String get btnNo => '아니오';

  @override
  String get errorNetwork => '네트워크 오류';

  @override
  String get errorAuthFailed => '인증 실패';

  @override
  String get errorUnknown => '알 수 없는 오류';

  @override
  String get errorFileNotFound => '파일을 찾을 수 없습니다';

  @override
  String get errorInvalidFormat => '잘못된 형식';

  @override
  String get errorDatabase => '데이터베이스 오류';

  @override
  String get successSaved => '저장되었습니다';

  @override
  String get successDeleted => '삭제되었습니다';

  @override
  String get successCopied => '클립보드에 복사되었습니다';

  @override
  String get successConnected => '연결되었습니다';

  @override
  String get successExported => '내보내기 완료';

  @override
  String get successImported => '가져오기 완료';
}
