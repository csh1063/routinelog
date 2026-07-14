import 'package:flutter_test/flutter_test.dart';
import 'package:routinelog/activity_types/activity_type.dart';
import 'package:routinelog/activity_types/subway/subway_activity_type.dart';
import 'package:routinelog/activity_types/subway/subway_directions.dart';
import 'package:routinelog/activity_types/subway/subway_lines.dart';
import 'package:routinelog/features/folders/domain/folder.dart';

void main() {
  group('SubwayActivityType', () {
    const type = SubwayActivityType();
    // Subway는 고정 스키마라 fieldSchema(folder)가 folder 내용을 무시하므로,
    // 테스트에서는 아무 폴더나 넘기면 된다.
    final folder = Folder(
      id: 'f1',
      name: '퇴근',
      activityTypeId: type.id,
      createdAt: DateTime(2026, 1, 1),
    );

    test('has exactly one outcome field matching outcomeFieldKey', () {
      final outcomeFields = type
          .fieldSchema(folder)
          .where((f) => f.isOutcomeField);
      expect(outcomeFields.length, 1);
      expect(outcomeFields.single.key, type.outcomeFieldKey);
    });

    test(
      'declares line, direction, carNumber, doorNumber, boardingStation, seated, seatedStation fields',
      () {
        final keys = type.fieldSchema(folder).map((f) => f.key).toSet();
        expect(keys, {
          'line',
          'direction',
          'carNumber',
          'doorNumber',
          'boardingStation',
          'seated',
          'seatedStation',
        });
      },
    );

    test('line field allows custom values beyond the preset options', () {
      final lineField = type
          .fieldSchema(folder)
          .firstWhere((f) => f.key == 'line');
      expect(lineField.type, FieldType.singleSelect);
      expect(lineField.allowCustomValue, isTrue);
      expect(lineField.options, isNotEmpty);
    });

    test(
      'direction/boardingStation/seatedStation are excluded from ranking',
      () {
        for (final key in ['direction', 'boardingStation', 'seatedStation']) {
          final field = type
              .fieldSchema(folder)
              .firstWhere((f) => f.key == key);
          expect(
            field.includeInRanking,
            isFalse,
            reason: '$key should be excluded',
          );
        }
      },
    );

    test('seatedStation is only visible when the outcome field is true', () {
      final field = type
          .fieldSchema(folder)
          .firstWhere((f) => f.key == 'seatedStation');
      expect(field.visibleOnlyWhenOutcomeTrue, isTrue);
    });

    test('defaultFieldValues seeds seated as false', () {
      expect(type.defaultFieldValues(folder)['seated'], false);
    });

    test('direction options depend on the selected line', () {
      final field = type
          .fieldSchema(folder)
          .firstWhere((f) => f.key == 'direction');
      expect(field.optionsDependOnFieldKey, 'line');
      expect(field.optionsByDependencyValue, same(subwayDirectionsByLine));
    });

    test(
      'every line in seoulMetroLineOptions has at least one direction option',
      () {
        for (final line in seoulMetroLineOptions) {
          expect(
            subwayDirectionsByLine[line.value],
            isNotNull,
            reason: '${line.value}에 대한 행선지 목록이 없습니다',
          );
          expect(subwayDirectionsByLine[line.value], isNotEmpty);
        }
      },
    );
  });
}
