import 'package:flutter/material.dart';

import '../../features/folders/domain/folder.dart';
import '../activity_type.dart';
import 'subway_directions.dart';
import 'subway_lines.dart';
import 'subway_stations.dart';

/// 지하철 통근 기록 활동 유형.
///
/// 앱의 첫 번째 [ActivityType] 구현체 — 나중에 다른 반복 행동을 추가할 때
/// 참고할 기준(reference) 구현이기도 하다.
class SubwayActivityType extends ActivityType {
  const SubwayActivityType();

  @override
  String get id => 'subway';

  @override
  String get displayName => '지하철';

  @override
  IconData get icon => Icons.directions_subway;

  @override
  List<ActivityFieldSchema> fieldSchema(Folder folder) => const [
    ActivityFieldSchema(
      key: 'line',
      label: '호선',
      type: FieldType.singleSelect,
      options: seoulMetroLineOptions,
      allowCustomValue: true,
    ),
    ActivityFieldSchema(
      key: 'boardingStation',
      label: '탑승역',
      type: FieldType.singleSelect,
      // 선택한 호선에 따라 역 목록이 달라진다. 노선 개통/연장 등으로 목록이 실제와
      // 다를 수 있어 "직접 입력"도 항상 열어둔다.
      optionsDependOnFieldKey: 'line',
      optionsByDependencyValue: subwayStationsByLine,
      allowCustomValue: true,
      // 칸/문/시간대 랭킹과는 별개로 탑승역 자체 통계를 따로 보여주고, 한 폴더 안에서는
      // 거의 고정값이라 "베스트" 조합에도 굳이 넣지 않는다.
      includeInRanking: false,
      includeInBestPattern: false,
    ),
    ActivityFieldSchema(
      key: 'carNumber',
      label: '칸 번호',
      type: FieldType.integer,
      min: 1,
      max: 10,
    ),
    ActivityFieldSchema(
      key: 'doorNumber',
      label: '문 번호',
      type: FieldType.integer,
      min: 1,
      max: 4,
    ),
    ActivityFieldSchema(
      key: 'direction',
      label: '행선지',
      type: FieldType.singleSelect,
      // 선택한 호선에 따라 옵션이 달라진다 — 직결 운행/연장 개통 등으로 목록이
      // 실제와 다를 수 있어 "직접 입력"도 항상 열어둔다.
      optionsDependOnFieldKey: 'line',
      optionsByDependencyValue: subwayDirectionsByLine,
      allowCustomValue: true,
      // 한 폴더(예: 퇴근) 안에서는 방향이 거의 항상 고정이라, 기본 랭킹에 섞으면 표본만
      // 쪼갠다 — 다만 "베스트" 조합에는 열차마다 달라질 수 있어 포함시킨다(기본값 true).
      includeInRanking: false,
    ),
    ActivityFieldSchema(
      key: 'seated',
      label: '착석 여부',
      type: FieldType.boolean,
      isOutcomeField: true,
    ),
    ActivityFieldSchema(
      key: 'seatedStation',
      label: '앉은 역',
      type: FieldType.singleSelect,
      optionsDependOnFieldKey: 'line',
      optionsByDependencyValue: subwayStationsByLine,
      allowCustomValue: true,
      visibleOnlyWhenOutcomeTrue: true,
      includeInRanking: false,
    ),
  ];

  @override
  String get outcomeFieldKey => 'seated';

  @override
  Map<String, dynamic> defaultFieldValues(Folder folder) => const {
    'line': '2호선',
    'direction': '',
    'carNumber': 1,
    'doorNumber': 1,
    'boardingStation': '',
    'seated': false,
    'seatedStation': '',
  };
}
