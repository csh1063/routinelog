// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'activity_record_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// 기기 로컬 SQLite에 저장하는 구현을 쓴다([SqliteActivityRecordRepository]).
/// 폴더 id별 static 캐시를 공유하므로 이 프로바이더가 다시 만들어져도 데이터는
/// 유지되고, SQLite 덕분에 앱을 완전히 종료해도 남아있다.

@ProviderFor(activityRecordRepository)
final activityRecordRepositoryProvider = ActivityRecordRepositoryFamily._();

/// 기기 로컬 SQLite에 저장하는 구현을 쓴다([SqliteActivityRecordRepository]).
/// 폴더 id별 static 캐시를 공유하므로 이 프로바이더가 다시 만들어져도 데이터는
/// 유지되고, SQLite 덕분에 앱을 완전히 종료해도 남아있다.

final class ActivityRecordRepositoryProvider
    extends
        $FunctionalProvider<
          ActivityRecordRepository,
          ActivityRecordRepository,
          ActivityRecordRepository
        >
    with $Provider<ActivityRecordRepository> {
  /// 기기 로컬 SQLite에 저장하는 구현을 쓴다([SqliteActivityRecordRepository]).
  /// 폴더 id별 static 캐시를 공유하므로 이 프로바이더가 다시 만들어져도 데이터는
  /// 유지되고, SQLite 덕분에 앱을 완전히 종료해도 남아있다.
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
    r'ddfaf4ea297057cd38a329500392338b30f9a1f2';

/// 기기 로컬 SQLite에 저장하는 구현을 쓴다([SqliteActivityRecordRepository]).
/// 폴더 id별 static 캐시를 공유하므로 이 프로바이더가 다시 만들어져도 데이터는
/// 유지되고, SQLite 덕분에 앱을 완전히 종료해도 남아있다.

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

  /// 기기 로컬 SQLite에 저장하는 구현을 쓴다([SqliteActivityRecordRepository]).
  /// 폴더 id별 static 캐시를 공유하므로 이 프로바이더가 다시 만들어져도 데이터는
  /// 유지되고, SQLite 덕분에 앱을 완전히 종료해도 남아있다.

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
