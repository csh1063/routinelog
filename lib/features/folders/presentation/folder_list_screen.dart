import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/route_paths.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/async_value_view.dart';
import '../application/folder_providers.dart';
import 'widgets/add_menu_sheet.dart';
import 'widgets/folder_card.dart';

/// 앱의 홈 화면. 사용자가 만든 폴더들(예: "퇴근")을 보여준다.
/// 폴더 하나하나가 독립된 통계 스코프이자, 나중에 다른 반복 행동을 추가할 때의 단위가 된다.
///
/// 내비게이션 바는 컴팩트 바 하나만 쓴다 — 왼쪽에 앱 이름, 오른쪽에 설정 버튼.
/// "+"는 화면 우하단에 원형 플로팅 버튼으로 띄운다.
class FolderListScreen extends ConsumerWidget {
  const FolderListScreen({super.key});

  Future<void> _onAddPressed(BuildContext context) async {
    final choice = await AddMenuSheet.show(context);
    if (choice == null || !context.mounted) return;

    switch (choice) {
      case AddMenuChoice.createFolder:
        context.push(RoutePaths.createFolder);
      case AddMenuChoice.addRecord:
        context.push(RoutePaths.pickFolderForRecord);
    }
  }

  Future<bool> _confirmDelete(BuildContext context, String folderName) async {
    final confirmed = await showCupertinoDialog<bool>(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: Text('"$folderName" 폴더를 삭제할까요?'),
        content: const Text('안의 기록이 모두 함께 삭제되고, 되돌릴 수 없습니다.'),
        actions: [
          CupertinoDialogAction(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('취소'),
          ),
          CupertinoDialogAction(
            isDestructiveAction: true,
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('삭제'),
          ),
        ],
      ),
    );
    return confirmed ?? false;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final foldersAsync = ref.watch(foldersStreamProvider);

    return Stack(
      children: [
        CupertinoPageScaffold(
          backgroundColor: AppColors.cream,
          navigationBar: CupertinoNavigationBar(
            backgroundColor: AppColors.cream,
            border: null,
            automaticallyImplyLeading: false,
            automaticallyImplyMiddle: false,
            leading: Text(
              '루틴로그',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: CupertinoColors.label.resolveFrom(context),
              ),
            ),
            trailing: CupertinoButton(
              padding: EdgeInsets.zero,
              onPressed: () => context.push(RoutePaths.settings),
              child: const Icon(CupertinoIcons.gear_alt, size: 26),
            ),
          ),
          child: AsyncValueView(
            value: foldersAsync,
            data: (folders) {
              if (folders.isEmpty) {
                return const _EmptyFoldersView();
              }
              return ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: folders.length,
                separatorBuilder: (_, _) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final folder = folders[index];
                  return Dismissible(
                    key: ValueKey(folder.id),
                    direction: DismissDirection.endToStart,
                    confirmDismiss: (_) => _confirmDelete(context, folder.name),
                    onDismissed: (_) => deleteFolderWithRecords(ref, folder.id),
                    background: Container(
                      alignment: Alignment.centerRight,
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.errorContainer,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Icon(
                        CupertinoIcons.trash_fill,
                        color: Theme.of(context).colorScheme.onErrorContainer,
                      ),
                    ),
                    child: FolderCard(
                      folder: folder,
                      onTap: () =>
                          context.push(RoutePaths.folderDetail(folder.id)),
                    ),
                  );
                },
              );
            },
          ),
        ),
        Positioned(
          right: 20,
          bottom: 20,
          child: SafeArea(
            top: false,
            left: false,
            right: false,
            child: _AddFab(onPressed: () => _onAddPressed(context)),
          ),
        ),
      ],
    );
  }
}

/// + 버튼 — iOS 앱들이 종종 쓰는 원형 플로팅 버튼. Material의 기본 FAB 그림자/모양
/// 대신, 이 앱의 "스티커" 톤(진한 아웃라인 + 부드러운 그림자)에 맞춘 원형 버튼이다.
class _AddFab extends StatelessWidget {
  const _AddFab({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return CupertinoButton(
      padding: EdgeInsets.zero,
      onPressed: onPressed,
      child: Container(
        width: 58,
        height: 58,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.skyBlueAccent,
          border: Border.all(color: AppColors.outline, width: 1.5),
          boxShadow: [
            BoxShadow(
              color: AppColors.outline.withValues(alpha: 0.25),
              blurRadius: 14,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: const Icon(CupertinoIcons.add, color: Colors.white, size: 28),
      ),
    );
  }
}

class _EmptyFoldersView extends StatelessWidget {
  const _EmptyFoldersView();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CupertinoButton(
              padding: EdgeInsets.zero,
              onPressed: () => context.push(RoutePaths.createFolder),
              child: Container(
                width: 88,
                height: 88,
                decoration: BoxDecoration(
                  color: AppColors.skyBlue,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.outline, width: 1.5),
                ),
                child: const Icon(
                  CupertinoIcons.folder_badge_plus,
                  size: 38,
                  color: AppColors.skyBlueAccent,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              '아직 폴더가 없어요',
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            Text(
              '오른쪽 아래 + 버튼으로\n첫 폴더를 만들어보세요 (예: 퇴근)',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: CupertinoColors.secondaryLabel.resolveFrom(context),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
