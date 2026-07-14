import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

/// FAB를 눌렀을 때 뜨는 선택지: 새 폴더를 만들지, 기존 폴더에 기록을 추가할지.
/// 지하철이 아닌 다른 활동 유형이 추가돼도 "기록 추가"는 폴더를 먼저 고르고
/// 그 폴더의 활동 유형에 맞는 폼으로 들어가는 흐름을 그대로 재사용한다.
///
/// 기본 [CupertinoActionSheet] 대신, 앱 전체에서 쓰는 "색 블록 + 진한 테두리" 스타일을
/// 그대로 가져와 다른 시트들과 톤을 맞췄다.
enum AddMenuChoice { createFolder, addRecord }

class AddMenuSheet {
  const AddMenuSheet._();

  static Future<AddMenuChoice?> show(BuildContext context) {
    return showCupertinoModalPopup<AddMenuChoice>(
      context: context,
      builder: (context) => Material(
        type: MaterialType.transparency,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: AppColors.cream,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
            border: Border.all(color: AppColors.outline, width: 1.5),
          ),
          child: SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 36,
                    height: 5,
                    decoration: BoxDecoration(
                      color: CupertinoColors.systemGrey4.resolveFrom(context),
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                  const SizedBox(height: 18),
                  _MenuRow(
                    background: AppColors.pink,
                    accent: AppColors.pinkAccent,
                    icon: CupertinoIcons.folder_badge_plus,
                    title: '새 폴더 만들기',
                    subtitle: '예: 퇴근, 출근',
                    onTap: () =>
                        Navigator.of(context).pop(AddMenuChoice.createFolder),
                  ),
                  const SizedBox(height: 10),
                  _MenuRow(
                    background: AppColors.mint,
                    accent: AppColors.mintAccent,
                    icon: CupertinoIcons.add_circled_solid,
                    title: '기록 추가하기',
                    subtitle: '폴더를 고른 뒤 바로 입력',
                    onTap: () =>
                        Navigator.of(context).pop(AddMenuChoice.addRecord),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: CupertinoButton(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      onPressed: () => Navigator.of(context).pop(),
                      child: const Text('취소'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _MenuRow extends StatelessWidget {
  const _MenuRow({
    required this.background,
    required this.accent,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final Color background;
  final Color accent;
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.outline, width: 1.5),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.outline, width: 1.5),
              ),
              child: Icon(icon, color: accent, size: 24),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.black.withValues(alpha: 0.6),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
