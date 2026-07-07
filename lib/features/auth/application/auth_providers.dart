import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../data/auth_repository.dart';
import '../data/fake_auth_repository.dart';
import '../domain/app_user.dart';

part 'auth_providers.g.dart';

/// 앱 컨셉/기능이 아직 확정되지 않은 단계라 실제 백엔드 없이 인메모리 구현만 쓴다.
/// 나중에 진짜 인증이 필요해지면 이 프로바이더를 실제 구현으로 바꿔 끼우면 된다.
@riverpod
AuthRepository authRepository(Ref ref) {
  return FakeAuthRepository();
}

/// go_router의 `redirect` 콜백은 `ref.read`로만 이 프로바이더를 들여다본다(watch가 아님).
/// 기본 autoDispose였다면 그 사이 구독자가 없어 매번 새로 만들어지며 영원히
/// AsyncLoading 상태에 머무르게 된다 — keepAlive로 앱 생명주기 내내 하나의 구독을 유지한다.
@Riverpod(keepAlive: true)
Stream<AppUser?> authStateChanges(Ref ref) {
  return ref.watch(authRepositoryProvider).authStateChanges();
}
