import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/route_paths.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/async_value_view.dart';
import '../application/folder_providers.dart';

/// "기록 추가하기"를 골랐을 때 어느 폴더에 넣을지 고르는 페이지.
/// 여기서 폴더를 고르면 바로 그 폴더의 기록 입력 폼으로 이동한다.
///
/// 목록 맨 끝에는 항상 "새 폴더 추가" 항목이 붙는다 — 폴더가 하나도 없으면 이
/// 항목만 보인다. 새로 만든 폴더는 [CreateFolderScreen.startRecordAfterCreate]로
/// 바로 그 폴더의 기록 입력 폼으로 이어지고, 거기서 뒤로 가면 폴더가 추가된 채로
/// 이 목록에 돌아온다.
class FolderPickerScreen extends ConsumerWidget {
  const FolderPickerScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final foldersAsync = ref.watch(foldersStreamProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('어느 폴더에 기록할까요?')),
      body: AsyncValueView(
        value: foldersAsync,
        data: (folders) {
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: folders.length + 1,
            separatorBuilder: (_, _) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              if (index == folders.length) {
                return Card(
                  child: ListTile(
                    leading: const CircleAvatar(
                      backgroundColor: AppColors.mintAccent,
                      child: Icon(
                        CupertinoIcons.add,
                        color: Colors.white,
                        size: 18,
                      ),
                    ),
                    title: const Text('새 폴더 추가'),
                    onTap: () =>
                        context.push(RoutePaths.createFolder, extra: true),
                  ),
                );
              }
              final folder = folders[index];
              final (background, accent) = AppColors.colorForCategory(
                folder.activityTypeId,
              );
              return Card(
                color: background,
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: accent,
                    child: const Icon(
                      CupertinoIcons.folder_fill,
                      color: Colors.white,
                      size: 18,
                    ),
                  ),
                  title: Text(folder.name),
                  onTap: () =>
                      context.pushReplacement(RoutePaths.logEntry(folder.id)),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
