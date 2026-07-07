import 'dart:async';

import '../domain/app_user.dart';
import 'auth_repository.dart';

const _devUser = AppUser(
  uid: 'dev-user',
  displayName: '개발용 사용자',
  email: 'dev@routinelog.local',
);

/// 실제 인증 백엔드 없이 앱을 실행/테스트하기 위한 인메모리 인증 구현.
/// [AuthRepository]의 앱 기본 구현이며, 위젯 테스트에서도 그대로 쓴다.
class FakeAuthRepository implements AuthRepository {
  FakeAuthRepository({bool startSignedIn = true})
    : _currentUser = startSignedIn ? _devUser : null;

  AppUser? _currentUser;
  final _controller = StreamController<AppUser?>.broadcast();

  @override
  Stream<AppUser?> authStateChanges() {
    // broadcast stream은 새 구독자에게 과거 이벤트를 다시 보내주지 않으므로,
    // Stream.multi로 구독 시점의 현재 로그인 상태를 동기적으로 먼저 내보낸다.
    // 그렇지 않으면 AuthGate가 초기 상태를 영영 못 받아 스플래시 화면에 멈춘다.
    return Stream.multi((controller) {
      controller.add(_currentUser);
      final subscription = _controller.stream.listen(
        controller.add,
        onError: controller.addError,
        onDone: controller.close,
      );
      controller.onCancel = subscription.cancel;
    });
  }

  @override
  Future<AppUser?> signInWithGoogle() async {
    _currentUser = _devUser;
    _controller.add(_currentUser);
    return _currentUser;
  }

  @override
  Future<void> signOut() async {
    _currentUser = null;
    _controller.add(null);
  }
}
