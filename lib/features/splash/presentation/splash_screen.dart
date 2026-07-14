import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

/// 네이티브 런치 스크린 다음에 이어지는, 로그인 상태를 확인하는 동안 보여주는 화면.
/// 네이티브 스플래시와 같은 배경색 + 아이콘을 써서 전환이 튀지 않게 한다.
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.skyBlue,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              'assets/icon/app_icon_foreground.png',
              width: 140,
              height: 140,
            ),
            const SizedBox(height: 24),
            const CircularProgressIndicator(color: AppColors.skyBlueAccent),
          ],
        ),
      ),
    );
  }
}
