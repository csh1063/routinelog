import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

/// iOS 설정 앱류의 "작은 라벨 + 입력칸" 그룹 한 줄. Material `TextFormField`의
/// 필드 배경/밑줄 스타일 대신 앱 전체 텍스트 입력에 쓴다.
///
/// [TextFormField]의 `initialValue`와 같은 방식으로 동작한다 — 최초 생성 시점의 값으로만
/// 컨트롤러를 채우고, 이후 부모가 값을 다시 넘겨줘도(예: 다른 상태 변경으로 리빌드) 사용자가
/// 입력 중인 텍스트를 덮어쓰지 않는다.
class CupertinoLabeledField extends StatefulWidget {
  const CupertinoLabeledField({
    super.key,
    required this.label,
    this.initialValue,
    this.controller,
    this.onChanged,
    this.onSubmitted,
    this.autofocus = false,
    this.focusNode,
    this.placeholder,
    this.maxLines = 1,
  }) : assert(
         initialValue == null || controller == null,
         'initialValue와 controller 중 하나만 넘겨주세요',
       );

  final String label;
  final String? initialValue;

  /// 외부에서 라이프사이클을 관리하는 컨트롤러가 있으면 이걸 쓰고,
  /// 없으면 [initialValue]로 내부 컨트롤러를 만든다.
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final bool autofocus;

  /// 화면 전환 애니메이션이 끝난 다음에 포커스를 주는 식으로 자동 포커스 시점을
  /// 직접 제어하고 싶을 때 넘긴다 — [autofocus]는 위젯이 뜨자마자 바로 포커스를
  /// 줘서 키보드가 화면 전환과 동시에 올라와 움직임이 어색해질 수 있다.
  final FocusNode? focusNode;
  final String? placeholder;
  final int maxLines;

  @override
  State<CupertinoLabeledField> createState() => _CupertinoLabeledFieldState();
}

class _CupertinoLabeledFieldState extends State<CupertinoLabeledField> {
  TextEditingController? _ownedController;

  TextEditingController get _controller =>
      widget.controller ??
      (_ownedController ??= TextEditingController(text: widget.initialValue));

  @override
  void dispose() {
    _ownedController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: CupertinoColors.systemGrey6.resolveFrom(context),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.label,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: CupertinoColors.secondaryLabel.resolveFrom(context),
            ),
          ),
          CupertinoTextField.borderless(
            controller: _controller,
            focusNode: widget.focusNode,
            padding: const EdgeInsets.symmetric(vertical: 2),
            autofocus: widget.autofocus,
            placeholder: widget.placeholder,
            maxLines: widget.maxLines,
            style: Theme.of(context).textTheme.bodyLarge,
            onChanged: widget.onChanged,
            onSubmitted: widget.onSubmitted,
          ),
        ],
      ),
    );
  }
}
