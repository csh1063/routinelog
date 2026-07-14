import 'package:flutter_test/flutter_test.dart';
import 'package:routinelog/features/activity_log/domain/activity_record.dart';
import 'package:routinelog/features/stats/application/stats_engine.dart';
import 'package:routinelog/features/stats/domain/stats_filter.dart';

ActivityRecord _record({
  required DateTime timestamp,
  required bool seated,
  String line = '2호선',
  int carNumber = 3,
  int doorNumber = 2,
}) {
  return ActivityRecord(
    id: 'x',
    activityTypeId: 'subway',
    timestamp: timestamp,
    fields: {
      'line': line,
      'carNumber': carNumber,
      'doorNumber': doorNumber,
      'seated': seated,
    },
  );
}

void main() {
  group('StatsEngine.computeResult', () {
    test('probability is null when no records match', () {
      final result = StatsEngine.computeResult(
        records: const [],
        filter: const StatsFilter(),
        outcomeKey: 'seated',
      );
      expect(result.matchedCount, 0);
      expect(result.probability, isNull);
    });

    test('computes seated ratio among matched records only', () {
      final records = [
        _record(timestamp: DateTime(2026, 1, 5, 8), seated: true, carNumber: 3),
        _record(
          timestamp: DateTime(2026, 1, 6, 8),
          seated: false,
          carNumber: 3,
        ),
        _record(timestamp: DateTime(2026, 1, 7, 8), seated: true, carNumber: 1),
      ];

      final result = StatsEngine.computeResult(
        records: records,
        filter: const StatsFilter(fieldConditions: {'carNumber': 3}),
        outcomeKey: 'seated',
      );

      expect(result.matchedCount, 2);
      expect(result.seatedCount, 1);
      expect(result.probability, 0.5);
    });

    test('filters by dayOfWeek and timeBucket derived from timestamp', () {
      final records = [
        // 8:30 -> bucket 510 (08:30~08:44)
        _record(timestamp: DateTime(2026, 1, 5, 8, 30), seated: true), // Mon
        _record(
          timestamp: DateTime(2026, 1, 5, 18, 0),
          seated: false,
        ), // Mon, bucket 1080
        _record(
          timestamp: DateTime(2026, 1, 6, 8, 30),
          seated: false,
        ), // Tue, same bucket 510
      ];

      final result = StatsEngine.computeResult(
        records: records,
        filter: const StatsFilter(dayOfWeek: DateTime.monday, timeBucket: 510),
        outcomeKey: 'seated',
      );

      expect(result.matchedCount, 1);
      expect(result.seatedCount, 1);
    });
  });

  group('StatsEngine.computeRanking', () {
    test('excludes groups below minSampleSize', () {
      final records = [
        _record(
          timestamp: DateTime(2026, 1, 1),
          seated: true,
          carNumber: 1,
          doorNumber: 1,
        ),
        _record(
          timestamp: DateTime(2026, 1, 2),
          seated: true,
          carNumber: 1,
          doorNumber: 1,
        ),
        // carNumber/doorNumber 2-2 has only 1 sample, below threshold of 3
        _record(
          timestamp: DateTime(2026, 1, 3),
          seated: true,
          carNumber: 2,
          doorNumber: 2,
        ),
      ];

      final ranking = StatsEngine.computeRanking(
        records: records,
        dimensionKeys: const ['carNumber', 'doorNumber'],
        outcomeKey: 'seated',
        minSampleSize: 3,
      );

      expect(ranking, isEmpty);
    });

    test(
      'ranks groups by probability descending, ties broken by sample size',
      () {
        final records = [
          // group A: carNumber 1 -> 3 records, 2 seated (67%)
          _record(
            timestamp: DateTime(2026, 1, 1),
            seated: true,
            carNumber: 1,
            doorNumber: 1,
          ),
          _record(
            timestamp: DateTime(2026, 1, 2),
            seated: true,
            carNumber: 1,
            doorNumber: 1,
          ),
          _record(
            timestamp: DateTime(2026, 1, 3),
            seated: false,
            carNumber: 1,
            doorNumber: 1,
          ),
          // group B: carNumber 2 -> 4 records, 2 seated (50%)
          _record(
            timestamp: DateTime(2026, 1, 4),
            seated: true,
            carNumber: 2,
            doorNumber: 2,
          ),
          _record(
            timestamp: DateTime(2026, 1, 5),
            seated: true,
            carNumber: 2,
            doorNumber: 2,
          ),
          _record(
            timestamp: DateTime(2026, 1, 6),
            seated: false,
            carNumber: 2,
            doorNumber: 2,
          ),
          _record(
            timestamp: DateTime(2026, 1, 7),
            seated: false,
            carNumber: 2,
            doorNumber: 2,
          ),
        ];

        final ranking = StatsEngine.computeRanking(
          records: records,
          dimensionKeys: const ['carNumber', 'doorNumber'],
          outcomeKey: 'seated',
          minSampleSize: 3,
        );

        expect(ranking, hasLength(2));
        expect(ranking.first.conditions['carNumber'], 1);
        expect(ranking.first.probability, closeTo(2 / 3, 0.0001));
        expect(ranking.last.conditions['carNumber'], 2);
        expect(ranking.last.probability, 0.5);
      },
    );

    test(
      'timeBucketDimensionKey groups by 15-minute windows, even within the same hour',
      () {
        final records = [
          // 18:00~18:14 (bucket 1080): 3건, 전부 착석 (100%)
          _record(
            timestamp: DateTime(2026, 1, 1, 18, 2),
            seated: true,
            carNumber: 3,
            doorNumber: 2,
          ),
          _record(
            timestamp: DateTime(2026, 1, 2, 18, 7),
            seated: true,
            carNumber: 3,
            doorNumber: 2,
          ),
          _record(
            timestamp: DateTime(2026, 1, 3, 18, 12),
            seated: true,
            carNumber: 3,
            doorNumber: 2,
          ),
          // 같은 칸/문이지만 18:15~18:29 (bucket 1095): 3건, 착석 0건 (0%) —
          // 같은 시(hour) 안에서도 15분 구간이 다르면 다른 그룹이어야 한다.
          _record(
            timestamp: DateTime(2026, 1, 4, 18, 16),
            seated: false,
            carNumber: 3,
            doorNumber: 2,
          ),
          _record(
            timestamp: DateTime(2026, 1, 5, 18, 20),
            seated: false,
            carNumber: 3,
            doorNumber: 2,
          ),
          _record(
            timestamp: DateTime(2026, 1, 6, 18, 25),
            seated: false,
            carNumber: 3,
            doorNumber: 2,
          ),
        ];

        final ranking = StatsEngine.computeRanking(
          records: records,
          dimensionKeys: const [
            'carNumber',
            'doorNumber',
            timeBucketDimensionKey,
          ],
          outcomeKey: 'seated',
          minSampleSize: 3,
        );

        expect(ranking, hasLength(2));
        expect(ranking.first.conditions[timeBucketDimensionKey], 1080);
        expect(ranking.first.probability, 1.0);
        expect(ranking.last.conditions[timeBucketDimensionKey], 1095);
        expect(ranking.last.probability, 0.0);
      },
    );
  });
}
