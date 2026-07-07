// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// 앱 컨셉/기능이 아직 확정되지 않은 단계라 실제 백엔드 없이 인메모리 구현만 쓴다.
/// 나중에 진짜 인증이 필요해지면 이 프로바이더를 실제 구현으로 바꿔 끼우면 된다.

@ProviderFor(authRepository)
final authRepositoryProvider = AuthRepositoryProvider._();

/// 앱 컨셉/기능이 아직 확정되지 않은 단계라 실제 백엔드 없이 인메모리 구현만 쓴다.
/// 나중에 진짜 인증이 필요해지면 이 프로바이더를 실제 구현으로 바꿔 끼우면 된다.

final class AuthRepositoryProvider
    extends $FunctionalProvider<AuthRepository, AuthRepository, AuthRepository>
    with $Provider<AuthRepository> {
  /// 앱 컨셉/기능이 아직 확정되지 않은 단계라 실제 백엔드 없이 인메모리 구현만 쓴다.
  /// 나중에 진짜 인증이 필요해지면 이 프로바이더를 실제 구현으로 바꿔 끼우면 된다.
  AuthRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authRepositoryHash();

  @$internal
  @override
  $ProviderElement<AuthRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AuthRepository create(Ref ref) {
    return authRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AuthRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AuthRepository>(value),
    );
  }
}

String _$authRepositoryHash() => r'7d40bb0d4114f42fe7aed5c54552993bdf244fa3';

/// go_router의 `redirect` 콜백은 `ref.read`로만 이 프로바이더를 들여다본다(watch가 아님).
/// 기본 autoDispose였다면 그 사이 구독자가 없어 매번 새로 만들어지며 영원히
/// AsyncLoading 상태에 머무르게 된다 — keepAlive로 앱 생명주기 내내 하나의 구독을 유지한다.

@ProviderFor(authStateChanges)
final authStateChangesProvider = AuthStateChangesProvider._();

/// go_router의 `redirect` 콜백은 `ref.read`로만 이 프로바이더를 들여다본다(watch가 아님).
/// 기본 autoDispose였다면 그 사이 구독자가 없어 매번 새로 만들어지며 영원히
/// AsyncLoading 상태에 머무르게 된다 — keepAlive로 앱 생명주기 내내 하나의 구독을 유지한다.

final class AuthStateChangesProvider
    extends
        $FunctionalProvider<AsyncValue<AppUser?>, AppUser?, Stream<AppUser?>>
    with $FutureModifier<AppUser?>, $StreamProvider<AppUser?> {
  /// go_router의 `redirect` 콜백은 `ref.read`로만 이 프로바이더를 들여다본다(watch가 아님).
  /// 기본 autoDispose였다면 그 사이 구독자가 없어 매번 새로 만들어지며 영원히
  /// AsyncLoading 상태에 머무르게 된다 — keepAlive로 앱 생명주기 내내 하나의 구독을 유지한다.
  AuthStateChangesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authStateChangesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authStateChangesHash();

  @$internal
  @override
  $StreamProviderElement<AppUser?> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<AppUser?> create(Ref ref) {
    return authStateChanges(ref);
  }
}

String _$authStateChangesHash() => r'09dbb394c77428a6619a365c2a7424038970625f';
