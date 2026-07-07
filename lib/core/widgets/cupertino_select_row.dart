import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

/// iOS 설정 앱류에서 흔한 "라벨 — 현재 값 › " 한 줄. 탭하면 값 선택 시트가 뜬다
/// ([showCupertinoOptionSheet] 참고). Material의 `DropdownButtonFormField` 대신
/// 앱 전체 singleSelect 입력에 쓴다.
class CupertinoSelectRow extends StatelessWidget {
  const CupertinoSelectRow({
    super.key,
    required this.label,
    required this.valueLabel,
    required this.onTap,
  });

  final String label;
  final String valueLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: CupertinoColors.systemGrey6.resolveFrom(context),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            // label은 내용만큼만 차지하고, value가 Expanded(고정 폭)로 나머지를 전부
            // 가져가야 오른쪽 화살표가 값 텍스트 길이와 상관없이 항상 박스 끝에 붙는다 —
            // 예전엔 value도 Flexible이라 텍스트가 짧으면 화살표가 텍스트 바로 뒤로
            // 딸려와 박스 끝에서 붕 뜬 채로 보였다.
            Text(label, style: Theme.of(context).textTheme.bodyLarge),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                valueLabel,
                textAlign: TextAlign.right,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: CupertinoColors.secondaryLabel.resolveFrom(context),
                ),
              ),
            ),
            const SizedBox(width: 6),
            Icon(
              CupertinoIcons.chevron_forward,
              size: 15,
              color: CupertinoColors.tertiaryLabel.resolveFrom(context),
            ),
          ],
        ),
      ),
    );
  }
}

/// 선택지 하나. `value`가 null이면(예: "전체") [showCupertinoOptionSheet]에서 그 항목도
/// 다른 값과 똑같이 다룬다.
class CupertinoPickerOption<T> {
  const CupertinoPickerOption(this.value, this.label);

  final T value;
  final String label;
}

/// [showCupertinoOptionSheet]의 반환값 래퍼. 옵션 값 자체가 nullable(예: "전체" = null)일
/// 수 있어서, "취소해서 값이 없음"과 "null을 선택함"을 구분하려면 이 래퍼가 필요하다.
class CupertinoPickerResult<T> {
  const CupertinoPickerResult(this.value);
  final T value;
}
