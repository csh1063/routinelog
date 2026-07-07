// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'log_entry_form_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// 기록 입력 폼의 상태. `fields` 값들과 함께 편집 가능한 시각을 [_timestampKey]로 담아둔다.
///
/// [recordId]가 있으면 그 기록을 그대로 불러와 수정 모드로 동작하고, 없으면 새 기록
/// 작성 모드다 — 이때는 착석 관련 필드만 기본값으로 초기화한 채 마지막 기록의 나머지
/// 필드(호선/칸/문 등)를 미리 채워서 반복 입력을 줄인다.

@ProviderFor(LogEntryFormController)
final logEntryFormControllerProvider = LogEntryFormControllerFamily._();

/// 기록 입력 폼의 상태. `fields` 값들과 함께 편집 가능한 시각을 [_timestampKey]로 담아둔다.
///
/// [recordId]가 있으면 그 기록을 그대로 불러와 수정 모드로 동작하고, 없으면 새 기록
/// 작성 모드다 — 이때는 착석 관련 필드만 기본값으로 초기화한 채 마지막 기록의 나머지
/// 필드(호선/칸/문 등)를 미리 채워서 반복 입력을 줄인다.
final class LogEntryFormControllerProvider
    extends $NotifierProvider<LogEntryFormController, Map<String, dynamic>> {
  /// 기록 입력 폼의 상태. `fields` 값들과 함께 편집 가능한 시각을 [_timestampKey]로 담아둔다.
  ///
  /// [recordId]가 있으면 그 기록을 그대로 불러와 수정 모드로 동작하고, 없으면 새 기록
  /// 작성 모드다 — 이때는 착석 관련 필드만 기본값으로 초기화한 채 마지막 기록의 나머지
  /// 필드(호선/칸/문 등)를 미리 채워서 반복 입력을 줄인다.
  LogEntryFormControllerProvider._({
    required LogEntryFormControllerFamily super.from,
    required (String, {String? recordId}) super.argument,
  }) : super(
         retry: null,
         name: r'logEntryFormControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$logEntryFormControllerHash();

  @override
  String toString() {
    return r'logEntryFormControllerProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  LogEntryFormController create() => LogEntryFormController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Map<String, dynamic> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Map<String, dynamic>>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is LogEntryFormControllerProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$logEntryFormControllerHash() =>
    r'1c057fa0500ca0ad7ed5aceeabc3a9d29445521f';

/// 기록 입력 폼의 상태. `fields` 값들과 함께 편집 가능한 시각을 [_timestampKey]로 담아둔다.
///
/// [recordId]가 있으면 그 기록을 그대로 불러와 수정 모드로 동작하고, 없으면 새 기록
/// 작성 모드다 — 이때는 착석 관련 필드만 기본값으로 초기화한 채 마지막 기록의 나머지
/// 필드(호선/칸/문 등)를 미리 채워서 반복 입력을 줄인다.

final class LogEntryFormControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          LogEntryFormController,
          Map<String, dynamic>,
          Map<String, dynamic>,
          Map<String, dynamic>,
          (String, {String? recordId})
        > {
  LogEntryFormControllerFamily._()
    : super(
        retry: null,
        name: r'logEntryFormControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// 기록 입력 폼의 상태. `fields` 값들과 함께 편집 가능한 시각을 [_timestampKey]로 담아둔다.
  ///
  /// [recordId]가 있으면 그 기록을 그대로 불러와 수정 모드로 동작하고, 없으면 새 기록
  /// 작성 모드다 — 이때는 착석 관련 필드만 기본값으로 초기화한 채 마지막 기록의 나머지
  /// 필드(호선/칸/문 등)를 미리 채워서 반복 입력을 줄인다.

  LogEntryFormControllerProvider call(String folderId, {String? recordId}) =>
      LogEntryFormControllerProvider._(
        argument: (folderId, recordId: recordId),
        from: this,
      );

  @override
  String toString() => r'logEntryFormControllerProvider';
}

/// 기록 입력 폼의 상태. `fields` 값들과 함께 편집 가능한 시각을 [_timestampKey]로 담아둔다.
///
/// [recordId]가 있으면 그 기록을 그대로 불러와 수정 모드로 동작하고, 없으면 새 기록
/// 작성 모드다 — 이때는 착석 관련 필드만 기본값으로 초기화한 채 마지막 기록의 나머지
/// 필드(호선/칸/문 등)를 미리 채워서 반복 입력을 줄인다.

abstract class _$LogEntryFormController
    extends $Notifier<Map<String, dynamic>> {
  late final _$args = ref.$arg as (String, {String? recordId});
  String get folderId => _$args.$1;
  String? get recordId => _$args.recordId;

  Map<String, dynamic> build(String folderId, {String? recordId});
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<Map<String, dynamic>, Map<String, dynamic>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<Map<String, dynamic>, Map<String, dynamic>>,
              Map<String, dynamic>,
              Object?,
              Object?
            >;
    element.handleCreate(
      ref,
      () => build(_$args.$1, recordId: _$args.recordId),
    );
  }
}
