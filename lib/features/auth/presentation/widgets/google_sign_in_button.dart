import 'package:flutter/cupertino.dart';

class GoogleSignInButton extends StatelessWidget {
  const GoogleSignInButton({super.key, required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return CupertinoButton.filled(
      borderRadius: BorderRadius.circular(14),
      onPressed: onPressed,
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(CupertinoIcons.person_crop_circle, size: 18),
          SizedBox(width: 8),
          Text('Google 계정으로 로그인'),
        ],
      ),
    );
  }
}
