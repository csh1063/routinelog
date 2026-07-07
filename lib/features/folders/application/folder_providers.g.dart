// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'folder_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// 앱 컨셉/기능이 아직 확정되지 않은 단계라 실제 백엔드 없이 인메모리 구현만 쓴다.
/// keepAlive로 앱 생명주기 내내 같은 인스턴스를 유지해 만든 폴더가 화면 전환 중에
/// 사라지지 않게 한다.

@ProviderFor(folderRepository)
final folderRepositoryProvider = FolderRepositoryProvider._();

/// 앱 컨셉/기능이 아직 확정되지 않은 단계라 실제 백엔드 없이 인메모리 구현만 쓴다.
/// keepAlive로 앱 생명주기 내내 같은 인스턴스를 유지해 만든 폴더가 화면 전환 중에
/// 사라지지 않게 한다.

final class FolderRepositoryProvider
    extends
        $FunctionalProvider<
          FolderRepository,
          FolderRepository,
          FolderRepository
        >
    with $Provider<FolderRepository> {
  /// 앱 컨셉/기능이 아직 확정되지 않은 단계라 실제 백엔드 없이 인메모리 구현만 쓴다.
  /// keepAlive로 앱 생명주기 내내 같은 인스턴스를 유지해 만든 폴더가 화면 전환 중에
  /// 사라지지 않게 한다.
  FolderRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'folderRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$folderRepositoryHash();

  @$internal
  @override
  $ProviderElement<FolderRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  FolderRepository create(Ref ref) {
    return folderRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FolderRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FolderRepository>(value),
    );
  }
}

String _$folderRepositoryHash() => r'833f988058009ea158e713529e157077c4a37548';

@ProviderFor(foldersStream)
final foldersStreamProvider = FoldersStreamProvider._();

final class FoldersStreamProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Folder>>,
          List<Folder>,
          Stream<List<Folder>>
        >
    with $FutureModifier<List<Folder>>, $StreamProvider<List<Folder>> {
  FoldersStreamProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'foldersStreamProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$foldersStreamHash();

  @$internal
  @override
  $StreamProviderElement<List<Folder>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<Folder>> create(Ref ref) {
    return foldersStream(ref);
  }
}

String _$foldersStreamHash() => r'8a9ceb00dd38ac27e70def58952173b31ad35c6e';

@ProviderFor(folderById)
final folderByIdProvider = FolderByIdFamily._();

final class FolderByIdProvider
    extends $FunctionalProvider<Folder, Folder, Folder>
    with $Provider<Folder> {
  FolderByIdProvider._({
    required FolderByIdFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'folderByIdProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$folderByIdHash();

  @override
  String toString() {
    return r'folderByIdProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<Folder> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Folder create(Ref ref) {
    final argument = this.argument as String;
    return folderById(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Folder value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Folder>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is FolderByIdProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$folderByIdHash() => r'8342008690f75134276e508404d4590e6779090b';

final class FolderByIdFamily extends $Family
    with $FunctionalFamilyOverride<Folder, String> {
  FolderByIdFamily._()
    : super(
        retry: null,
        name: r'folderByIdProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  FolderByIdProvider call(String folderId) =>
      FolderByIdProvider._(argument: folderId, from: this);

  @override
  String toString() => r'folderByIdProvider';
}
