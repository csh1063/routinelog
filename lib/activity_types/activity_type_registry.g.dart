// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'activity_type_registry.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// 앱에 등록된 모든 활동 유형. 지하철 외 다른 반복 행동을 추가하려면
/// [ActivityType]을 구현한 뒤 이 목록에 추가하기만 하면 된다.

@ProviderFor(activityTypeRegistry)
final activityTypeRegistryProvider = ActivityTypeRegistryProvider._();

/// 앱에 등록된 모든 활동 유형. 지하철 외 다른 반복 행동을 추가하려면
/// [ActivityType]을 구현한 뒤 이 목록에 추가하기만 하면 된다.

final class ActivityTypeRegistryProvider
    extends
        $FunctionalProvider<
          List<ActivityType>,
          List<ActivityType>,
          List<ActivityType>
        >
    with $Provider<List<ActivityType>> {
  /// 앱에 등록된 모든 활동 유형. 지하철 외 다른 반복 행동을 추가하려면
  /// [ActivityType]을 구현한 뒤 이 목록에 추가하기만 하면 된다.
  ActivityTypeRegistryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'activityTypeRegistryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$activityTypeRegistryHash();

  @$internal
  @override
  $ProviderElement<List<ActivityType>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  List<ActivityType> create(Ref ref) {
    return activityTypeRegistry(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<ActivityType> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<ActivityType>>(value),
    );
  }
}

String _$activityTypeRegistryHash() =>
    r'39677647fb2090e41e3ebd1c71aba95db605417d';

@ProviderFor(activityTypeById)
final activityTypeByIdProvider = ActivityTypeByIdFamily._();

final class ActivityTypeByIdProvider
    extends $FunctionalProvider<ActivityType, ActivityType, ActivityType>
    with $Provider<ActivityType> {
  ActivityTypeByIdProvider._({
    required ActivityTypeByIdFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'activityTypeByIdProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$activityTypeByIdHash();

  @override
  String toString() {
    return r'activityTypeByIdProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<ActivityType> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ActivityType create(Ref ref) {
    final argument = this.argument as String;
    return activityTypeById(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ActivityType value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ActivityType>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is ActivityTypeByIdProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$activityTypeByIdHash() => r'2a5401bc979a9ed383e9a9c77b0dc60059c3905f';

final class ActivityTypeByIdFamily extends $Family
    with $FunctionalFamilyOverride<ActivityType, String> {
  ActivityTypeByIdFamily._()
    : super(
        retry: null,
        name: r'activityTypeByIdProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ActivityTypeByIdProvider call(String id) =>
      ActivityTypeByIdProvider._(argument: id, from: this);

  @override
  String toString() => r'activityTypeByIdProvider';
}
