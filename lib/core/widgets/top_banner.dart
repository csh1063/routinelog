import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

/// 화면 상단 네비게이션 바 바로 아래에서 슬라이드로 나타났다가 잠시 후 스스로 사라지는
/// 알림 배너. Material `SnackBar`(화면 하단)와 달리 네비게이션 바를 가리지 않는다.
void showTopBanner(BuildContext context, String message) {
  final overlay = Overlay.of(context);
  late OverlayEntry entry;
  entry = OverlayEntry(
    builder: (context) =>
        _TopBanner(message: message, onDone: () => entry.remove()),
  );
  overlay.insert(entry);
}

class _TopBanner extends StatefulWidget {
  const _TopBanner({required this.message, required this.onDone});

  final String message;
  final VoidCallback onDone;

  @override
  State<_TopBanner> createState() => _TopBannerState();
}

class _TopBannerState extends State<_TopBanner>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 250),
  );
  late final Animation<Offset> _offset = Tween<Offset>(
    begin: const Offset(0, -1),
    end: Offset.zero,
  ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

  @override
  void initState() {
    super.initState();
    _controller.forward();
    Future.delayed(const Duration(milliseconds: 1800), () async {
      if (!mounted) return;
      await _controller.reverse();
      widget.onDone();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final topInset =
        MediaQuery.paddingOf(context).top +
        kMinInteractiveDimensionCupertino +
        8;
    return Positioned(
      top: topInset,
      left: 16,
      right: 16,
      child: SlideTransition(
        position: _offset,
        // 이 배너는 Overlay에 직접 꽂히기 때문에(Scaffold의 Material 밖) Material 조상이
        // 없으면 Text가 "Material에 넣으라"는 디버그 폴백 스타일(빨간 글씨 + 노란 밑줄)로
        // 렌더링된다 — 명시적으로 감싸준다.
        child: Material(
          type: MaterialType.transparency,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: CupertinoColors.systemBackground.resolveFrom(context),
              borderRadius: BorderRadius.circular(14),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x26000000),
                  blurRadius: 16,
                  offset: Offset(0, 6),
                ),
              ],
            ),
            child: Text(
              widget.message,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: CupertinoColors.label.resolveFrom(context),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
