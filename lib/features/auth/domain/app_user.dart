import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_user.freezed.dart';

/// 특정 인증 백엔드의 사용자 타입을 앱 전역에 직접 노출하지 않기 위한 래퍼.
@freezed
abstract class AppUser with _$AppUser {
  const factory AppUser({
    required String uid,
    String? displayName,
    String? email,
    String? photoUrl,
  }) = _AppUser;
}
