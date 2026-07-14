import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_html/flutter_html.dart';

/// 이용약관/개인정보처리방침처럼 [assets/legal/]에 있는 HTML 문서를 그대로 불러와 보여주는 화면.
/// 같은 HTML 파일이 웹에 그대로 올라가도 단독 페이지로 동작하도록, 여기서는 그 파일을
/// 파싱해서 보여주기만 하고 내용을 앱 전용으로 다시 쓰지 않는다.
class LegalHtmlScreen extends StatelessWidget {
  const LegalHtmlScreen({
    super.key,
    required this.title,
    required this.assetPath,
  });

  final String title;
  final String assetPath;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: FutureBuilder<String>(
        future: rootBundle.loadString(assetPath),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Html(data: snapshot.data!),
          );
        },
      ),
    );
  }
}
