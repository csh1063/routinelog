import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'activity_type.dart';
import 'cafe_waiting/cafe_waiting_activity_type.dart';
import 'research/research_activity_type.dart';
import 'subway/subway_activity_type.dart';

part 'activity_type_registry.g.dart';

/// 앱에 등록된 모든 활동 유형. 지하철 외 다른 반복 행동을 추가하려면
/// [ActivityType]을 구현한 뒤 이 목록에 추가하기만 하면 된다.
@riverpod
List<ActivityType> activityTypeRegistry(Ref ref) => const [
  SubwayActivityType(),
  CafeWaitingActivityType(),
  ResearchActivityType(),
];

@riverpod
ActivityType activityTypeById(Ref ref, String id) {
  return ref
      .watch(activityTypeRegistryProvider)
      .firstWhere(
        (type) => type.id == id,
        orElse: () {
          throw ArgumentError('Unknown activity type id: $id');
        },
      );
}
