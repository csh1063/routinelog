import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../domain/stats_result.dart';

const _lowSampleSizeThreshold = 3;

class ProbabilityResultCard extends StatelessWidget {
  const ProbabilityResultCard({super.key, required this.result});

  final StatsResult result;

  @override
  Widget build(BuildContext context) {
    if (result.matchedCount == 0) {
      return Card(
        color: AppColors.lavender,
        child: const Padding(
          padding: EdgeInsets.all(20),
          child: Text('해당 조건의 기록이 없습니다.'),
        ),
      );
    }

    final probability = result.probability!;
    final percentLabel = '${(probability * 100).toStringAsFixed(0)}%';
    final isLowSample = result.matchedCount < _lowSampleSizeThreshold;
    final cardColor = probability >= 0.5 ? AppColors.mint : AppColors.pink;
    final accentColor = probability >= 0.5
        ? AppColors.mintAccent
        : AppColors.pinkAccent;

    return Card(
      color: cardColor,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('착석 확률', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            Text(
              percentLabel,
              style: Theme.of(
                context,
              ).textTheme.displaySmall?.copyWith(color: accentColor),
            ),
            const SizedBox(height: 4),
            Text('${result.matchedCount}건 중 ${result.seatedCount}건 착석'),
            if (isLowSample) ...[
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  '표본 수가 적어 참고용입니다',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
