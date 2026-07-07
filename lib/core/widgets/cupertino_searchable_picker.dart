import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import 'cupertino_select_row.dart';

/// iOS 설정 앱류의 그룹 테이블뷰 스타일 선택 시트. 항목을 탭하면 바로 선택되어 닫힌다
/// (날짜/시간처럼 "완료" 버튼으로 확정하는 휠 피커와 다르다 — 이 앱에서 휠은 날짜/시간에만 쓴다).
/// [options]가 많을 때(호선, 역 등)는 검색으로 좁혀볼 수 있다.
///
/// 시트 높이는 화면의 60%를 최대로 하고, 내용(옵션 개수)이 그보다 짧으면 내용에
/// 맞춰 줄어든다 — 예: "요일"처럼 옵션이 몇 개 안 되는 경우 화면 절반 넘게 빈 공간이
/// 뜨지 않는다.
Future<CupertinoPickerResult<T>?> showCupertinoOptionSheet<T>({
  required BuildContext context,
  required String title,
  required List<CupertinoPickerOption<T>> options,
  required T currentValue,
  bool searchable = true,
}) {
  return showCupertinoModalPopup<CupertinoPickerResult<T>>(
    context: context,
    builder: (context) => _CupertinoOptionSheet<T>(
      title: title,
      options: options,
      currentValue: currentValue,
      searchable: searchable,
    ),
  );
}

class _CupertinoOptionSheet<T> extends StatefulWidget {
  const _CupertinoOptionSheet({
    required this.title,
    required this.options,
    required this.currentValue,
    required this.searchable,
  });

  final String title;
  final List<CupertinoPickerOption<T>> options;
  final T currentValue;
  final bool searchable;

  @override
  State<_CupertinoOptionSheet<T>> createState() => _CupertinoOptionSheetState<T>();
}

class _CupertinoOptionSheetState<T> extends State<_CupertinoOptionSheet<T>> {
  late List<CupertinoPickerOption<T>> _filtered = widget.options;

  void _onSearchChanged(String query) {
    setState(() {
      _filtered = query.trim().isEmpty
          ? widget.options
          : widget.options.where((o) => o.label.contains(query.trim())).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final maxHeight = MediaQuery.sizeOf(context).height * 0.6;

    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: maxHeight),
      // Material 조상이 없으면 Text/CupertinoListTile이 "Material에 넣으라"는 디버그
      // 폴백 스타일(빨간 글씨 + 노란 이중 밑줄)로 렌더진다 — 이 커스텀 시트는 Scaffold
      // 밖(showCupertinoModalPopup)에 떠 있어서 명시적으로 감싸줘야 한다.
      child: Material(
        type: MaterialType.transparency,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: AppColors.cream,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
            border: Border.all(color: AppColors.outline, width: 1.5),
          ),
          child: SafeArea(
            top: false,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(height: 8),
                Container(
                  width: 36,
                  height: 5,
                  decoration: BoxDecoration(
                    color: CupertinoColors.systemGrey4.resolveFrom(context),
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                  child: Row(
                    children: [
                      SizedBox(
                        width: 60,
                        child: CupertinoButton(
                          padding: EdgeInsets.zero,
                          onPressed: () => Navigator.of(context).pop(),
                          child: const Text('취소'),
                        ),
                      ),
                      Expanded(
                        child: Text(
                          widget.title,
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
                        ),
                      ),
                      const SizedBox(width: 60),
                    ],
                  ),
                ),
                if (widget.searchable)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                    child: CupertinoSearchTextField(
                      onChanged: _onSearchChanged,
                      backgroundColor: AppColors.skyBlue.withValues(alpha: 0.5),
                    ),
                  ),
                Flexible(
                  child: _filtered.isEmpty
                      ? const Padding(
                          padding: EdgeInsets.symmetric(vertical: 32),
                          child: Center(
                            child: Text(
                              '검색 결과가 없어요',
                              style: TextStyle(fontSize: 15, color: CupertinoColors.secondaryLabel),
                            ),
                          ),
                        )
                      : ListView(
                          shrinkWrap: true,
                          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                          children: [
                            CupertinoListSection.insetGrouped(
                              margin: EdgeInsets.zero,
                              backgroundColor: const Color(0x00000000),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(color: AppColors.outline, width: 1.5),
                              ),
                              children: [
                                for (final option in _filtered)
                                  CupertinoListTile(
                                    title: Text(option.label),
                                    trailing: option.value == widget.currentValue
                                        ? const Icon(
                                            CupertinoIcons.check_mark,
                                            color: AppColors.mintAccent,
                                            size: 20,
                                          )
                                        : null,
                                    onTap: () => Navigator.of(
                                      context,
                                    ).pop(CupertinoPickerResult(option.value)),
                                  ),
                              ],
                            ),
                          ],
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
