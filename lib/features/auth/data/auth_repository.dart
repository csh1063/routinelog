import '../domain/app_user.dart';

/// 인증 방식을 추상화한다. 실제 백엔드 구현과 분리해두면 [FakeAuthRepository]로
/// 앱 전체를 실행/테스트할 수 있다.
abstract class AuthRepository {
  Stream<AppUser?> authStateChanges();

  Future<AppUser?> signInWithGoogle();

  Future<void> signOut();
}
