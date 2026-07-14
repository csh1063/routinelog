/// "베스트" 카드 하나의 계산 결과.
///
/// 전체 기록 중 착석한 기록만 모아 가장 큰 조합(예: 시간대+호선+행선지+칸-문)을 찾고,
/// 그 조합 안에서 [ActivityFieldSchema.visibleOnlyWhenOutcomeTrue] 필드(예: 앉은 역)가
/// 어떻게 나뉘는지를 [stationBreakdown]에 담는다. [headlineProbability]는
/// "이 조합으로 탔을 때 앉을 확률"이 아니라 "전체 기록 중 이 조합으로 앉은 비율"이다.
class BestPattern {
  const BestPattern({
    required this.conditions,
    required this.comboSampleSize,
    required this.totalSampleSize,
    required this.headlineProbability,
    required this.stationBreakdown,
  });

  final Map<String, dynamic> conditions;
  final int comboSampleSize;
  final int totalSampleSize;
  final double headlineProbability;
  final List<StationShare> stationBreakdown;
}

/// [BestPattern.stationBreakdown] 한 줄 — 특정 값(예: 앉은 역)이 그 조합 안에서
/// 몇 건, 몇 %를 차지했는지.
class StationShare {
  const StationShare({
    required this.value,
    required this.count,
    required this.share,
  });

  final String value;
  final int count;
  final double share;
}
