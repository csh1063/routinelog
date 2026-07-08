import 'dart:math' as math;

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import 'cupertino_select_row.dart';

/// iOS 설정 앱류의 그룹 테이블뷰 스타일 선택 시트. 항목을 탭하면 바로 선택되어 닫힌다
/// (날짜/시간처럼 "완료" 버튼으로 확정하는 휠 피커와 다르다 — 이 앱에서 휠은 날짜/시간에만 쓴다).
/// [options]가 많을 때(호선, 역 등)는 검색으로 좁혀볼 수 있다.
///
/// 시트 높이는 화면의 60%를 최대로 한다. 검색 불가능한 경우(예: "요일"처럼 옵션이
/// 몇 개 안 되는 목록)는 내용에 맞춰 줄어들어 화면 절반 넘게 빈 공간이 뜨지 않지만,
/// 검색 가능한 경우는 입력할 때마다 결과 개수가 바뀌어도 시트 크기는 최대 높이로
/// 고정되고 내부 목록만 바뀐다.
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
  State<_CupertinoOptionSheet<T>> createState() =>
      _CupertinoOptionSheetState<T>();
}

class _CupertinoOptionSheetState<T> extends State<_CupertinoOptionSheet<T>> {
  late List<CupertinoPickerOption<T>> _filtered = widget.options;
  final _searchFocusNode = FocusNode();

  // 핸들 바를 위로 끌면 검색창에 포커스를 줘서 키보드를 올리고, 아래로 끌면
  // 시트를 닫는다 — 드래그 한 번에 여러 번 반응하지 않도록 임계값을 넘을 때만
  // 트리거하고 누적치를 초기화한다.
  double _handleDragDelta = 0;

  static const _handleDragThreshold = 24.0;

  void _onSearchChanged(String query) {
    setState(() {
      _filtered = query.trim().isEmpty
          ? widget.options
          : widget.options
                .where((o) => o.label.contains(query.trim()))
                .toList();
    });
  }

  void _onHandleDragUpdate(DragUpdateDetails details) {
    _handleDragDelta += details.delta.dy;
    if (widget.searchable && _handleDragDelta <= -_handleDragThreshold) {
      _searchFocusNode.requestFocus();
      _handleDragDelta = 0;
    } else if (_handleDragDelta >= _handleDragThreshold) {
      Navigator.of(context).pop();
      _handleDragDelta = 0;
    }
  }

  @override
  void dispose() {
    _searchFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final bottomInset = mediaQuery.viewInsets.bottom;
    // showCupertinoModalPopup은 showModalBottomSheet와 달리 키보드 인셋을 자동으로
    // 피해주지 않는다 — 직접 bottomInset만큼 띄우고, 남는 세로 공간에 맞춰 높이 상한도
    // 줄여줘야 시트가 키보드 위로 밀려 올라가면서 화면 위쪽으로 넘치지 않는다.
    final maxHeight = math.min(
      mediaQuery.size.height * 0.6,
      mediaQuery.size.height - bottomInset - mediaQuery.padding.top,
    );
    // 검색 가능한 시트는 입력할 때마다 필터링된 결과 개수가 바뀌어서, 내용에 맞춰
    // 시트 높이가 같이 줄었다 늘었다 하면 들쭉날쭉해 보인다. 그래서 검색 가능한
    // 경우엔 항상 최대 높이로 고정하고, 테이블 뷰(결과 목록) 내부만 바뀌게 한다.
    // 검색 불가능한 경우(요일 등 옵션이 적은 목록)는 기존대로 내용만큼만 차지한다.
    final constraints = widget.searchable
        ? BoxConstraints.tightFor(height: maxHeight)
        : BoxConstraints(maxHeight: maxHeight);

    return AnimatedPadding(
      padding: EdgeInsets.only(bottom: bottomInset),
      duration: const Duration(milliseconds: 100),
      curve: Curves.decelerate,
      child: ConstrainedBox(
        constraints: constraints,
        // Material 조상이 없으면 Text/CupertinoListTile이 "Material에 넣으라"는 디버그
        // 폴백 스타일(빨간 글씨 + 노란 이중 밑줄)로 렌더진다 — 이 커스텀 시트는 Scaffold
        // 밖(showCupertinoModalPopup)에 떠 있어서 명시적으로 감싸줘야 한다.
        child: Material(
          type: MaterialType.transparency,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: AppColors.cream,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(20),
              ),
              border: Border.all(color: AppColors.outline, width: 1.5),
            ),
            child: SafeArea(
              top: false,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onVerticalDragUpdate: _onHandleDragUpdate,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Center(
                        child: Container(
                          width: 36,
                          height: 5,
                          decoration: BoxDecoration(
                            color: CupertinoColors.systemGrey4.resolveFrom(
                              context,
                            ),
                            borderRadius: BorderRadius.circular(3),
                          ),
                        ),
                      ),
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
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                            ),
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
                        focusNode: _searchFocusNode,
                        onChanged: _onSearchChanged,
                        backgroundColor: AppColors.skyBlue.withValues(
                          alpha: 0.5,
                        ),
                      ),
                    ),
                  Flexible(
                    child: _filtered.isEmpty
                        ? const Padding(
                            padding: EdgeInsets.symmetric(vertical: 32),
                            child: Center(
                              child: Text(
                                '검색 결과가 없어요',
                                style: TextStyle(
                                  fontSize: 15,
                                  color: CupertinoColors.secondaryLabel,
                                ),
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
                                  border: Border.all(
                                    color: AppColors.outline,
                                    width: 1.5,
                                  ),
                                ),
                                children: [
                                  for (final option in _filtered)
                                    CupertinoListTile(
                                      title: Text(option.label),
                                      trailing:
                                          option.value == widget.currentValue
                                          ? const Icon(
                                              CupertinoIcons.check_mark,
                                              color: AppColors.mintAccent,
                                              size: 20,
                                            )
                                          : null,
                                      onTap: () => Navigator.of(context).pop(
                                        CupertinoPickerResult(option.value),
                                      ),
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
      ),
    );
  }
}
