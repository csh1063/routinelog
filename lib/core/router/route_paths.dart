class RoutePaths {
  const RoutePaths._();

  static const splash = '/splash';
  static const login = '/login';

  /// 홈 = 폴더 목록.
  static const folders = '/folders';

  /// "+" 시트에서 "새 폴더 만들기"를 고르면 오는 페이지.
  static const createFolder = '/folder-create';

  /// "+" 시트에서 "기록 추가하기"를 고르면 오는, 폴더를 먼저 고르는 페이지.
  static const pickFolderForRecord = '/folder-picker';

  /// 이용약관/개인정보처리방침/오픈소스 라이선스 모음.
  static const settings = '/settings';
  static const termsOfService = '/settings/terms';
  static const privacyPolicy = '/settings/privacy';

  static String folderDetail(String folderId) => '$folders/$folderId';

  static String logEntry(String folderId) => '$folders/$folderId/log-entry';

  static String folderRecords(String folderId) => '$folders/$folderId/records';

  static String recordEdit(String folderId, String recordId) =>
      '$folders/$folderId/records/$recordId/edit';
}
