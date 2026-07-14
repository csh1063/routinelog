import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/route_paths.dart';

/// 이용약관/개인정보처리방침/오픈소스 라이선스 등 스토어 심사에 필요한 문서들의 모음.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  // pubspec.yaml의 name/version과 맞춰둔다 — 별도 패키지(package_info_plus) 없이
  // 가볍게 유지하려고 여기 하드코딩했다. 버전을 올릴 때 같이 바꿔주면 된다.
  void _showLicenses(BuildContext context) {
    showLicensePage(
      context: context,
      applicationName: '루틴로그',
      applicationVersion: '1.0.0',
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('설정')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            margin: EdgeInsets.zero,
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(CupertinoIcons.doc_text),
                  title: const Text('이용약관'),
                  trailing: const Icon(
                    CupertinoIcons.chevron_forward,
                    size: 16,
                  ),
                  onTap: () => context.push(RoutePaths.termsOfService),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(CupertinoIcons.lock_shield),
                  title: const Text('개인정보처리방침'),
                  trailing: const Icon(
                    CupertinoIcons.chevron_forward,
                    size: 16,
                  ),
                  onTap: () => context.push(RoutePaths.privacyPolicy),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(CupertinoIcons.info_circle),
                  title: const Text('오픈소스 라이선스'),
                  trailing: const Icon(
                    CupertinoIcons.chevron_forward,
                    size: 16,
                  ),
                  onTap: () => _showLicenses(context),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
