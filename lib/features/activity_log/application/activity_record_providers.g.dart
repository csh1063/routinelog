// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'activity_record_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// 앱 컨셉/기능이 아직 확정되지 않은 단계라 실제 백엔드 없이 인메모리 구현만 쓴다.
/// [FakeActivityRecordRepository]는 폴더 id별 static 저장소를 공유하므로 이 프로바이더가
/// 다시 만들어져도 데이터는 유지된다.

@ProviderFor(activityRecordRepository)
final activityRecordRepositoryProvider = ActivityRecordRepositoryFamily._();

/// 앱 컨셉/기능이 아직 확정되지 않은 단계라 실제 백엔드 없이 인메모리 구현만 쓴다.
/// [FakeActivityRecordRepository]는 폴더 id별 static 저장소를 공유하므로 이 프로바이더가
/// 다시 만들어져도 데이터는 유지된다.

final class ActivityRecordRepositoryProvider
    extends
        $FunctionalProvider<
          ActivityRecordRepository,
          ActivityRecordRepository,
          ActivityRecordRepository
        >
    with $Provider<ActivityRecordRepository> {
  /// 앱 컨셉/기능이 아직 확정되지 않은 단계라 실제 백엔드 없이 인메모리 구현만 쓴다.
  /// [FakeActivityRecordRepository]는 폴더 id별 static 저장소를 공유하므로 이 프로바이더가
  /// 다시 만들어져도 데이터는 유지된다.
  ActivityRecordRepositoryProvider._({
    required ActivityRecordRepositoryFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'activityRecordRepositoryProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$activityRecordRepositoryHash();

  @override
  String toString() {
    return r'activityRecordRepositoryProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<ActivityRecordRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ActivityRecordRepository create(Ref ref) {
    final argument = this.argument as String;
    return activityRecordRepository(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ActivityRecordRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ActivityRecordRepository>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is ActivityRecordRepositoryProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$activityRecordRepositoryHash() =>
    r'6512c472e2aaf26b3bc300a631004bb218794f8d';

/// 앱 컨셉/기능이 아직 확정되지 않은 단계라 실제 백엔드 없이 인메모리 구현만 쓴다.
/// [FakeActivityRecordRepository]는 폴더 id별 static 저장소를 공유하므로 이 프로바이더가
/// 다시 만들어져도 데이터는 유지된다.

final class ActivityRecordRepositoryFamily extends $Family
    with $FunctionalFamilyOverride<ActivityRecordRepository, String> {
  ActivityRecordRepositoryFamily._()
    : super(
        retry: null,
        name: r'activityRecordRepositoryProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// 앱 컨셉/기능이 아직 확정되지 않은 단계라 실제 백엔드 없이 인메모리 구현만 쓴다.
  /// [FakeActivityRecordRepository]는 폴더 id별 static 저장소를 공유하므로 이 프로바이더가
  /// 다시 만들어져도 데이터는 유지된다.

  ActivityRecordRepositoryProvider call(String folderId) =>
      ActivityRecordRepositoryProvider._(argument: folderId, from: this);

  @override
  String toString() => r'activityRecordRepositoryProvider';
}

@ProviderFor(activityRecordsStream)
final activityRecordsStreamProvider = ActivityRecordsStreamFamily._();

final class ActivityRecordsStreamProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<ActivityRecord>>,
          List<ActivityRecord>,
          Stream<List<ActivityRecord>>
        >
    with
        $FutureModifier<List<ActivityRecord>>,
        $StreamProvider<List<ActivityRecord>> {
  ActivityRecordsStreamProvider._({
    required ActivityRecordsStreamFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'activityRecordsStreamProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$activityRecordsStreamHash();

  @override
  String toString() {
    return r'activityRecordsStreamProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<List<ActivityRecord>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<ActivityRecord>> create(Ref ref) {
    final argument = this.argument as String;
    return activityRecordsStream(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ActivityRecordsStreamProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$activityRecordsStreamHash() =>
    r'84cda7b2991e3fbaac371ec1dcaecb3e85f0bec6';

final class ActivityRecordsStreamFamily extends $Family
    with $FunctionalFamilyOverride<Stream<List<ActivityRecord>>, String> {
  ActivityRecordsStreamFamily._()
    : super(
        retry: null,
        name: r'activityRecordsStreamProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ActivityRecordsStreamProvider call(String folderId) =>
      ActivityRecordsStreamProvider._(argument: folderId, from: this);

  @override
  String toString() => r'activityRecordsStreamProvider';
}
