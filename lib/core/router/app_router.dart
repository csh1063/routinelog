import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../features/activity_log/presentation/log_entry_form_screen.dart';
import '../../features/activity_log/presentation/record_list_screen.dart';
import '../../features/auth/application/auth_providers.dart';
import '../../features/auth/presentation/login_screen.dart';
import '../../features/folders/presentation/create_folder_screen.dart';
import '../../features/folders/presentation/folder_detail_screen.dart';
import '../../features/folders/presentation/folder_list_screen.dart';
import '../../features/folders/presentation/folder_picker_screen.dart';
import '../../features/settings/presentation/legal_html_screen.dart';
import '../../features/settings/presentation/settings_screen.dart';
import '../../features/splash/presentation/splash_screen.dart';
import 'route_paths.dart';

part 'app_router.g.dart';

@riverpod
GoRouter appRouter(Ref ref) {
  // redirect와 refreshListenable이 서로 다른 스트림 구독을 각자 만들면 두 구독의 이벤트 도착
  // 순서가 어긋나 "redirect가 재실행됐지만 authStateChangesProvider 값은 아직 안 바뀜" 같은
  // 경합이 생길 수 있다. 하나의 ValueNotifier에 authStateChangesProvider 값을 그대로 반영해
  // redirect와 refreshListenable이 항상 같은 값을 보도록 만든다.
  final authNotifier = ValueNotifier(ref.read(authStateChangesProvider));
  ref.listen(authStateChangesProvider, (_, next) => authNotifier.value = next);
  ref.onDispose(authNotifier.dispose);

  return GoRouter(
    initialLocation: RoutePaths.splash,
    refreshListenable: authNotifier,
    redirect: (context, state) {
      final authAsync = authNotifier.value;
      if (authAsync.isLoading) return RoutePaths.splash;

      final loggedIn = authAsync.value != null;
      final atLogin = state.matchedLocation == RoutePaths.login;

      if (!loggedIn) return atLogin ? null : RoutePaths.login;
      if (loggedIn && (atLogin || state.matchedLocation == RoutePaths.splash)) {
        return RoutePaths.folders;
      }
      return null;
    },
    routes: [
      GoRoute(
        path: RoutePaths.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: RoutePaths.login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: RoutePaths.folders,
        builder: (context, state) => const FolderListScreen(),
      ),
      GoRoute(
        path: RoutePaths.createFolder,
        builder: (context, state) =>
            CreateFolderScreen(startRecordAfterCreate: state.extra == true),
      ),
      GoRoute(
        path: RoutePaths.pickFolderForRecord,
        builder: (context, state) => const FolderPickerScreen(),
      ),
      GoRoute(
        path: '${RoutePaths.folders}/:folderId',
        builder: (context, state) =>
            FolderDetailScreen(folderId: state.pathParameters['folderId']!),
      ),
      GoRoute(
        path: '${RoutePaths.folders}/:folderId/log-entry',
        builder: (context, state) =>
            LogEntryFormScreen(folderId: state.pathParameters['folderId']!),
      ),
      GoRoute(
        path: '${RoutePaths.folders}/:folderId/records',
        builder: (context, state) =>
            RecordListScreen(folderId: state.pathParameters['folderId']!),
      ),
      GoRoute(
        path: '${RoutePaths.folders}/:folderId/records/:recordId/edit',
        builder: (context, state) => LogEntryFormScreen(
          folderId: state.pathParameters['folderId']!,
          recordId: state.pathParameters['recordId'],
        ),
      ),
      GoRoute(
        path: RoutePaths.settings,
        builder: (context, state) => const SettingsScreen(),
      ),
      GoRoute(
        path: RoutePaths.termsOfService,
        builder: (context, state) => const LegalHtmlScreen(
          title: '이용약관',
          assetPath: 'assets/legal/terms_of_service.html',
        ),
      ),
      GoRoute(
        path: RoutePaths.privacyPolicy,
        builder: (context, state) => const LegalHtmlScreen(
          title: '개인정보처리방침',
          assetPath: 'assets/legal/privacy_policy.html',
        ),
      ),
    ],
  );
}
