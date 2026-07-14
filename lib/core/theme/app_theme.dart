import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

class AppTheme {
  const AppTheme._();

  static ThemeData light() {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: AppColors.lavenderAccent,
      brightness: Brightness.light,
      primary: AppColors.lavenderAccent,
      secondary: AppColors.pinkAccent,
      tertiary: AppColors.skyBlueAccent,
      surface: Colors.white,
    );

    // SF Pro와 결이 가까운 Inter로 통일한다 — 헤드라인/본문 모두 같은 계열을 쓰되
    // 굵기 차이로만 위계를 준다("귀여운 라운드체 + 본문체" 이중 조합 대신 iOS 네이티브에
    // 가까운 절제된 인상).
    final baseTextTheme = GoogleFonts.interTextTheme();
    final textTheme = baseTextTheme.copyWith(
      displayLarge: GoogleFonts.inter(
        textStyle: baseTextTheme.displayLarge,
        fontWeight: FontWeight.w700,
      ),
      displayMedium: GoogleFonts.inter(
        textStyle: baseTextTheme.displayMedium,
        fontWeight: FontWeight.w700,
      ),
      displaySmall: GoogleFonts.inter(
        textStyle: baseTextTheme.displaySmall,
        fontWeight: FontWeight.w700,
      ),
      headlineLarge: GoogleFonts.inter(
        textStyle: baseTextTheme.headlineLarge,
        fontWeight: FontWeight.w700,
      ),
      headlineMedium: GoogleFonts.inter(
        textStyle: baseTextTheme.headlineMedium,
        fontWeight: FontWeight.w600,
      ),
      headlineSmall: GoogleFonts.inter(
        textStyle: baseTextTheme.headlineSmall,
        fontWeight: FontWeight.w600,
      ),
      titleLarge: GoogleFonts.inter(
        textStyle: baseTextTheme.titleLarge,
        fontWeight: FontWeight.w600,
      ),
      titleMedium: GoogleFonts.inter(
        textStyle: baseTextTheme.titleMedium,
        fontWeight: FontWeight.w600,
      ),
    );

    const veryRoundedRadius = 16.0;
    const softShadow = [
      BoxShadow(color: Color(0x0A000000), blurRadius: 12, offset: Offset(0, 3)),
    ];

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.cream,
      textTheme: textTheme,
      // Material 리플/하이라이트는 안드로이드 인상을 주는 가장 눈에 띄는 요소라 앱 전체에서 끈다 —
      // 탭 피드백은 대신 Cupertino 위젯(CupertinoButton 등)의 불투명도 변화로 대체한다.
      splashFactory: NoSplash.splashFactory,
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.cream,
        foregroundColor: colorScheme.onSurface,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: GoogleFonts.inter(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: colorScheme.onSurface,
        ),
      ),
      cardTheme: CardThemeData(
        color: Colors.white,
        elevation: 0,
        margin: const EdgeInsets.symmetric(vertical: 6),
        // 참고한 퍼즐 앱처럼 색 블록마다 진한 아웃라인을 둘러 또렷하게 보이게 한다.
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(veryRoundedRadius),
          side: const BorderSide(color: AppColors.outline, width: 1.5),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: Colors.white,
        indicatorColor: AppColors.lavender,
        labelTextStyle: WidgetStateProperty.all(
          GoogleFonts.inter(fontWeight: FontWeight.w600, fontSize: 12),
        ),
        elevation: 0,
      ),
      listTileTheme: ListTileThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
      extensions: const [AppShadows(card: softShadow)],
    );
  }
}

/// 카드류에 은은하게 얹는 그림자 프리셋. ThemeExtension으로 두면 위젯에서
/// `Theme.of(context).extension<AppShadows>()`로 일관되게 가져다 쓸 수 있다.
class AppShadows extends ThemeExtension<AppShadows> {
  const AppShadows({required this.card});

  final List<BoxShadow> card;

  @override
  AppShadows copyWith({List<BoxShadow>? card}) =>
      AppShadows(card: card ?? this.card);

  @override
  AppShadows lerp(ThemeExtension<AppShadows>? other, double t) => this;
}
