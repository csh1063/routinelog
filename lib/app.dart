import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import 'core/router/app_router.dart';
import 'core/theme/app_colors.dart';
import 'core/theme/app_theme.dart';

class RoutineLogApp extends ConsumerWidget {
  const RoutineLogApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);

    return MaterialApp.router(
      title: '루틴로그',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      routerConfig: router,
      // MaterialApp만 쓰지만 Cupertino 위젯(CupertinoButton, 액션시트/피커, 다이얼로그 등)을
      // 앱 전체에서 쓰므로, 그 위젯들의 기본값(iOS 파란색 + 시스템 폰트)이 Material 쪽
      // 테마(Inter 폰트, lavender 강조색)와 어긋나지 않도록 씌워준다.
      // primaryColor는 브랜드 강조색 중 하나로 확실히 고정하되(FilledButton과 같은 색),
      // "삭제" 같은 destructive 액션은 CupertinoDialogAction/ActionSheetAction의
      // isDestructiveAction이 항상 시스템 빨강을 쓰므로 이것과는 무관하다.
      builder: (context, child) => CupertinoTheme(
        data: CupertinoThemeData(
          primaryColor: AppColors.lavenderAccent,
          textTheme: CupertinoTextThemeData(
            textStyle: GoogleFonts.inter(
              fontSize: 16,
              color: CupertinoColors.label,
            ),
            actionTextStyle: GoogleFonts.inter(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppColors.lavenderAccent,
            ),
            navTitleTextStyle: GoogleFonts.inter(
              fontSize: 17,
              fontWeight: FontWeight.w600,
              color: CupertinoColors.label,
            ),
            navActionTextStyle: GoogleFonts.inter(
              fontSize: 16,
              color: AppColors.lavenderAccent,
            ),
            navLargeTitleTextStyle: GoogleFonts.inter(
              fontSize: 30,
              fontWeight: FontWeight.w700,
              color: CupertinoColors.label,
            ),
            pickerTextStyle: GoogleFonts.inter(
              fontSize: 18,
              color: CupertinoColors.label,
            ),
            dateTimePickerTextStyle: GoogleFonts.inter(
              fontSize: 18,
              color: CupertinoColors.label,
            ),
            tabLabelTextStyle: GoogleFonts.inter(
              fontSize: 11,
              color: CupertinoColors.label,
            ),
          ),
        ),
        child: child!,
      ),
    );
  }
}
