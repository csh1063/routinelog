import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:routinelog/features/settings/presentation/legal_html_screen.dart';

void main() {
  testWidgets('이용약관 화면이 assets의 HTML을 불러와 렌더링한다', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: LegalHtmlScreen(
          title: '이용약관',
          assetPath: 'assets/legal/terms_of_service.html',
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('이용약관'), findsWidgets);
    expect(find.textContaining('제1조'), findsOneWidget);
  });

  testWidgets('개인정보처리방침 화면이 assets의 HTML을 불러와 렌더링한다', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: LegalHtmlScreen(
          title: '개인정보처리방침',
          assetPath: 'assets/legal/privacy_policy.html',
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.textContaining('csh1063@gmail.com'), findsOneWidget);
  });
}
