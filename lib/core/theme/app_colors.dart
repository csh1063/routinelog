import 'package:flutter/material.dart';

/// Almanac류 퍼즐/습관 앱을 참고한 팔레트.
/// 카드 배경, 강조색, 카테고리(호선 등) 구분에 두루 쓰인다.
///
/// 처음엔 파스텔이 너무 옅어서 그냥 채도를 올렸더니 "그냥 진해지기만" 했다 —
/// 참고 앱을 실제로 보니 핵심은 채도가 아니라 (1) 파스텔도 쨍한 원색도 아닌
/// 중간 채도의 "차분하지만 또렷한" 톤, (2) 도형에 두르는 진한 아웃라인이었다.
/// 그래서 톤 자체를 다시 잡고, 카드/배지에 [outline]을 테두리로 쓰는 걸 전제로 한다.
class AppColors {
  const AppColors._();

  static const pink = Color(0xFFFFCFC2);
  static const pinkAccent = Color(0xFFE8776B);
  static const yellow = Color(0xFFFBE2B4);
  static const yellowAccent = Color(0xFFE0954B);
  static const skyBlue = Color(0xFFC7D9EE);
  static const skyBlueAccent = Color(0xFF5A82C2);
  static const lavender = Color(0xFFDAD1EC);
  static const lavenderAccent = Color(0xFF8F82C4);
  static const mint = Color(0xFFCCE6D0);
  static const mintAccent = Color(0xFF6BA97B);

  static const cream = Color(0xFFFFFBF5);

  /// 색 블록에 두르는 진한 아웃라인 — 참고 앱의 "스티커/퍼즐 조각" 같은 또렷한 인상은
  /// 채도가 아니라 이 테두리에서 나온다.
  static const outline = Color(0xFF2C2620);

  /// 카드/칩 배경으로 쓰는 옅은 파스텔과, 그 위에 얹는 진한 강조색을 짝지어둔다.
  static const List<(Color background, Color accent)> categoryPalette = [
    (pink, pinkAccent),
    (skyBlue, skyBlueAccent),
    (yellow, yellowAccent),
    (lavender, lavenderAccent),
    (mint, mintAccent),
  ];

  /// 호선 같은 카테고리 값을 문자열 해시로 팔레트에 안정적으로 매핑한다 —
  /// 같은 값이면 항상 같은 색이 나오고, 활동 유형이 늘어나도 그대로 재사용된다.
  static (Color background, Color accent) colorForCategory(String key) {
    final index = key.hashCode.abs() % categoryPalette.length;
    return categoryPalette[index];
  }
}
