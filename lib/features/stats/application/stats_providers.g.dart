// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stats_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(StatsFilterController)
final statsFilterControllerProvider = StatsFilterControllerFamily._();

final class StatsFilterControllerProvider
    extends $NotifierProvider<StatsFilterController, StatsFilter> {
  StatsFilterControllerProvider._({
    required StatsFilterControllerFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'statsFilterControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$statsFilterControllerHash();

  @override
  String toString() {
    return r'statsFilterControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  StatsFilterController create() => StatsFilterController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(StatsFilter value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<StatsFilter>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is StatsFilterControllerProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$statsFilterControllerHash() =>
    r'6301ffbbc2649c0ac3b79c6e45b43af3d39109b2';

final class StatsFilterControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          StatsFilterController,
          StatsFilter,
          StatsFilter,
          StatsFilter,
          String
        > {
  StatsFilterControllerFamily._()
    : super(
        retry: null,
        name: r'statsFilterControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  StatsFilterControllerProvider call(String folderId) =>
      StatsFilterControllerProvider._(argument: folderId, from: this);

  @override
  String toString() => r'statsFilterControllerProvider';
}

abstract class _$StatsFilterController extends $Notifier<StatsFilter> {
  late final _$args = ref.$arg as String;
  String get folderId => _$args;

  StatsFilter build(String folderId);
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<StatsFilter, StatsFilter>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<StatsFilter, StatsFilter>,
              StatsFilter,
              Object?,
              Object?
            >;
    element.handleCreate(ref, () => build(_$args));
  }
}

@ProviderFor(statsResult)
final statsResultProvider = StatsResultFamily._();

final class StatsResultProvider
    extends $FunctionalProvider<StatsResult, StatsResult, StatsResult>
    with $Provider<StatsResult> {
  StatsResultProvider._({
    required StatsResultFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'statsResultProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$statsResultHash();

  @override
  String toString() {
    return r'statsResultProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<StatsResult> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  StatsResult create(Ref ref) {
    final argument = this.argument as String;
    return statsResult(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(StatsResult value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<StatsResult>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is StatsResultProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$statsResultHash() => r'6edefaa9a0cacff4f7b77269b50f54c262c9265d';

final class StatsResultFamily extends $Family
    with $FunctionalFamilyOverride<StatsResult, String> {
  StatsResultFamily._()
    : super(
        retry: null,
        name: r'statsResultProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  StatsResultProvider call(String folderId) =>
      StatsResultProvider._(argument: folderId, from: this);

  @override
  String toString() => r'statsResultProvider';
}

/// "베스트" 카드용 계산. [dayOfWeek]를 넘기면 그 요일 기록만으로 좁혀서 계산한다
/// (폴더 리스트 카드는 오늘 요일로 좁혀서, 폴더 상세 화면은 필터의 요일 선택을 그대로 따른다 —
/// 선택 안 했으면 null이라 전체 기록으로 계산된다).

@ProviderFor(bestPatternResult)
final bestPatternResultProvider = BestPatternResultFamily._();

/// "베스트" 카드용 계산. [dayOfWeek]를 넘기면 그 요일 기록만으로 좁혀서 계산한다
/// (폴더 리스트 카드는 오늘 요일로 좁혀서, 폴더 상세 화면은 필터의 요일 선택을 그대로 따른다 —
/// 선택 안 했으면 null이라 전체 기록으로 계산된다).

final class BestPatternResultProvider
    extends $FunctionalProvider<BestPattern?, BestPattern?, BestPattern?>
    with $Provider<BestPattern?> {
  /// "베스트" 카드용 계산. [dayOfWeek]를 넘기면 그 요일 기록만으로 좁혀서 계산한다
  /// (폴더 리스트 카드는 오늘 요일로 좁혀서, 폴더 상세 화면은 필터의 요일 선택을 그대로 따른다 —
  /// 선택 안 했으면 null이라 전체 기록으로 계산된다).
  BestPatternResultProvider._({
    required BestPatternResultFamily super.from,
    required (String, {int? dayOfWeek}) super.argument,
  }) : super(
         retry: null,
         name: r'bestPatternResultProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$bestPatternResultHash();

  @override
  String toString() {
    return r'bestPatternResultProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $ProviderElement<BestPattern?> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  BestPattern? create(Ref ref) {
    final argument = this.argument as (String, {int? dayOfWeek});
    return bestPatternResult(ref, argument.$1, dayOfWeek: argument.dayOfWeek);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BestPattern? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BestPattern?>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is BestPatternResultProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$bestPatternResultHash() => r'59e55af456953243c514beb48996da5fc22eba75';

/// "베스트" 카드용 계산. [dayOfWeek]를 넘기면 그 요일 기록만으로 좁혀서 계산한다
/// (폴더 리스트 카드는 오늘 요일로 좁혀서, 폴더 상세 화면은 필터의 요일 선택을 그대로 따른다 —
/// 선택 안 했으면 null이라 전체 기록으로 계산된다).

final class BestPatternResultFamily extends $Family
    with $FunctionalFamilyOverride<BestPattern?, (String, {int? dayOfWeek})> {
  BestPatternResultFamily._()
    : super(
        retry: null,
        name: r'bestPatternResultProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// "베스트" 카드용 계산. [dayOfWeek]를 넘기면 그 요일 기록만으로 좁혀서 계산한다
  /// (폴더 리스트 카드는 오늘 요일로 좁혀서, 폴더 상세 화면은 필터의 요일 선택을 그대로 따른다 —
  /// 선택 안 했으면 null이라 전체 기록으로 계산된다).

  BestPatternResultProvider call(String folderId, {int? dayOfWeek}) =>
      BestPatternResultProvider._(
        argument: (folderId, dayOfWeek: dayOfWeek),
        from: this,
      );

  @override
  String toString() => r'bestPatternResultProvider';
}

/// "어디서 앉을까" — [bestPatternResult]와 같은 조합 정의로 상위 [limit]개를 보여준다.

@ProviderFor(topBestPatterns)
final topBestPatternsProvider = TopBestPatternsFamily._();

/// "어디서 앉을까" — [bestPatternResult]와 같은 조합 정의로 상위 [limit]개를 보여준다.

final class TopBestPatternsProvider
    extends
        $FunctionalProvider<
          List<BestPattern>,
          List<BestPattern>,
          List<BestPattern>
        >
    with $Provider<List<BestPattern>> {
  /// "어디서 앉을까" — [bestPatternResult]와 같은 조합 정의로 상위 [limit]개를 보여준다.
  TopBestPatternsProvider._({
    required TopBestPatternsFamily super.from,
    required (String, {int? dayOfWeek, int limit}) super.argument,
  }) : super(
         retry: null,
         name: r'topBestPatternsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$topBestPatternsHash();

  @override
  String toString() {
    return r'topBestPatternsProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $ProviderElement<List<BestPattern>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  List<BestPattern> create(Ref ref) {
    final argument = this.argument as (String, {int? dayOfWeek, int limit});
    return topBestPatterns(
      ref,
      argument.$1,
      dayOfWeek: argument.dayOfWeek,
      limit: argument.limit,
    );
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<BestPattern> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<BestPattern>>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is TopBestPatternsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$topBestPatternsHash() => r'1fbb8b7741a2d1ce68887dfa417ab374b99d2995';

/// "어디서 앉을까" — [bestPatternResult]와 같은 조합 정의로 상위 [limit]개를 보여준다.

final class TopBestPatternsFamily extends $Family
    with
        $FunctionalFamilyOverride<
          List<BestPattern>,
          (String, {int? dayOfWeek, int limit})
        > {
  TopBestPatternsFamily._()
    : super(
        retry: null,
        name: r'topBestPatternsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// "어디서 앉을까" — [bestPatternResult]와 같은 조합 정의로 상위 [limit]개를 보여준다.

  TopBestPatternsProvider call(
    String folderId, {
    int? dayOfWeek,
    int limit = 3,
  }) => TopBestPatternsProvider._(
    argument: (folderId, dayOfWeek: dayOfWeek, limit: limit),
    from: this,
  );

  @override
  String toString() => r'topBestPatternsProvider';
}

/// 탑승역/앉은 역처럼 [ActivityFieldSchema.includeInRanking]이 false라 기본 랭킹에서
/// 빠진 필드도, "이 필드 하나만"으로는 통계를 보고 싶을 때 쓰는 범용 프로바이더.

@ProviderFor(fieldBreakdown)
final fieldBreakdownProvider = FieldBreakdownFamily._();

/// 탑승역/앉은 역처럼 [ActivityFieldSchema.includeInRanking]이 false라 기본 랭킹에서
/// 빠진 필드도, "이 필드 하나만"으로는 통계를 보고 싶을 때 쓰는 범용 프로바이더.

final class FieldBreakdownProvider
    extends
        $FunctionalProvider<
          List<RankingEntry>,
          List<RankingEntry>,
          List<RankingEntry>
        >
    with $Provider<List<RankingEntry>> {
  /// 탑승역/앉은 역처럼 [ActivityFieldSchema.includeInRanking]이 false라 기본 랭킹에서
  /// 빠진 필드도, "이 필드 하나만"으로는 통계를 보고 싶을 때 쓰는 범용 프로바이더.
  FieldBreakdownProvider._({
    required FieldBreakdownFamily super.from,
    required (String, String, {int minSampleSize}) super.argument,
  }) : super(
         retry: null,
         name: r'fieldBreakdownProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$fieldBreakdownHash();

  @override
  String toString() {
    return r'fieldBreakdownProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $ProviderElement<List<RankingEntry>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  List<RankingEntry> create(Ref ref) {
    final argument = this.argument as (String, String, {int minSampleSize});
    return fieldBreakdown(
      ref,
      argument.$1,
      argument.$2,
      minSampleSize: argument.minSampleSize,
    );
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<RankingEntry> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<RankingEntry>>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is FieldBreakdownProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$fieldBreakdownHash() => r'd6e3b3b517d67965edd6fb940c6a415f01fe423b';

/// 탑승역/앉은 역처럼 [ActivityFieldSchema.includeInRanking]이 false라 기본 랭킹에서
/// 빠진 필드도, "이 필드 하나만"으로는 통계를 보고 싶을 때 쓰는 범용 프로바이더.

final class FieldBreakdownFamily extends $Family
    with
        $FunctionalFamilyOverride<
          List<RankingEntry>,
          (String, String, {int minSampleSize})
        > {
  FieldBreakdownFamily._()
    : super(
        retry: null,
        name: r'fieldBreakdownProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// 탑승역/앉은 역처럼 [ActivityFieldSchema.includeInRanking]이 false라 기본 랭킹에서
  /// 빠진 필드도, "이 필드 하나만"으로는 통계를 보고 싶을 때 쓰는 범용 프로바이더.

  FieldBreakdownProvider call(
    String folderId,
    String fieldKey, {
    int minSampleSize = 2,
  }) => FieldBreakdownProvider._(
    argument: (folderId, fieldKey, minSampleSize: minSampleSize),
    from: this,
  );

  @override
  String toString() => r'fieldBreakdownProvider';
}
