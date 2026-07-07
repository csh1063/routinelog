import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../application/auth_providers.dart';
import 'widgets/google_sign_in_button.dart';

class LoginScreen extends ConsumerWidget {
  const LoginScreen({super.key});

  Future<void> _signIn(BuildContext context, WidgetRef ref) async {
    try {
      await ref.read(authRepositoryProvider).signInWithGoogle();
    } catch (e) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('로그인에 실패했습니다: $e')));
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.directions_subway, size: 64),
            const SizedBox(height: 16),
            Text('루틴로그', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 8),
            const Text('반복되는 일상의 패턴을 기록하고 확률로 확인하세요'),
            const SizedBox(height: 32),
            GoogleSignInButton(onPressed: () => _signIn(context, ref)),
          ],
        ),
      ),
    );
  }
}
