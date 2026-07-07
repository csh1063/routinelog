import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:routinelog/app.dart';
import 'package:routinelog/features/activity_log/application/activity_record_providers.dart';
import 'package:routinelog/features/activity_log/data/fake_activity_record_repository.dart';
import 'package:routinelog/features/auth/application/auth_providers.dart';
import 'package:routinelog/features/auth/data/fake_auth_repository.dart';
import 'package:routinelog/features/folders/application/folder_providers.dart';
import 'package:routinelog/features/folders/data/fake_folder_repository.dart';
import 'package:routinelog/features/folders/presentation/folder_picker_screen.dart';
import 'package:routinelog/core/utils/day_of_week.dart';

/// SplashScreen의 CircularProgressIndicator는 계속 애니메이션 프레임을 예약하기 때문에
/// `pumpAndSettle()`을 쓰면 "settle"되는 순간이 영영 오지 않아 타임아웃난다.
/// 대신 정해진 횟수만큼 프레임을 진행시켜 비동기 상태(인증/스트림)가 반영될 시간을 준다.
Future<void> pumpUntilSettled(WidgetTester tester, {int times = 20}) async {
  for (var i = 0; i < times; i++) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}

void main() {
  testWidgets(
    '폴더 생성 → 기록 추가 → 통계/최근기록 반영까지 전체 흐름',
    (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            authRepositoryProvider.overrideWith((ref) => FakeAuthRepository()),
            folderRepositoryProvider.overrideWith(
              (ref) => FakeFolderRepository(seed: []),
            ),
            activityRecordRepositoryProvider.overrideWith(
              (ref, folderId) => FakeActivityRecordRepository(folderId),
            ),
          ],
          child: const RoutineLogApp(),
        ),
      );
      await pumpUntilSettled(tester);

      // 폴더가 없으면 홈 화면에 빈 상태 문구가 보인다.
      expect(find.text('아직 폴더가 없어요'), findsOneWidget);

      // FAB → "새 폴더 만들기"를 골라 "퇴근" 폴더를 만든다.
      await tester.tap(find.byIcon(CupertinoIcons.add_circled_solid));
      await pumpUntilSettled(tester, times: 5);
      await tester.tap(find.text('새 폴더 만들기'));
      await pumpUntilSettled(tester, times: 15);
      await tester.enterText(find.byType(CupertinoTextField), '퇴근');
      await tester.tap(find.text('만들기'));
      await pumpUntilSettled(tester);

      // 폴더 목록에 "퇴근" 카드가 보인다.
      expect(find.text('퇴근'), findsOneWidget);
      expect(
        find.text('아직 ${weekdayLabel(DateTime.now().weekday)}요일 기록이 없어요'),
        findsOneWidget,
      );

      // 폴더에 들어가면 기록이 없다는 안내가 보인다.
      await tester.tap(find.text('퇴근'));
      await pumpUntilSettled(tester);
      expect(find.text('아직 기록이 없습니다.'), findsOneWidget);

      // FAB로 기록 입력 화면으로 이동해 착석 여부를 켜고 저장한다.
      await tester.tap(find.byIcon(CupertinoIcons.add_circled_solid));
      await pumpUntilSettled(tester);
      await tester.tap(find.byType(CupertinoSwitch));
      await tester.pump();
      // 폼이 길어져 저장 버튼이 화면 아래로 밀려나므로 스크롤해서 찾는다.
      await tester.drag(find.byType(ListView), const Offset(0, -600));
      await tester.pump();
      await tester.tap(find.text('저장'));
      await pumpUntilSettled(tester);

      // 폴더 상세 화면의 통계/최근기록에 반영된다.
      expect(find.text('1건 중 1건 착석'), findsOneWidget);
      expect(find.text('100%'), findsOneWidget);
      expect(find.text('아직 기록이 없습니다.'), findsNothing);

      // 전체보기로 이동해도 방금 추가한 기록이 보인다 (스크롤해서 찾아야 할 수 있음).
      // 기본값은 칸 1/문 1이라 "1-1"(칸-문 결합 표기)로 나온다.
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(find.text('전체보기'), 200);
      await tester.tap(find.text('전체보기'));
      await pumpUntilSettled(tester);
      expect(find.textContaining('1-1'), findsOneWidget);
    },
  );

  testWidgets(
    '홈 FAB에서 "기록 추가하기"를 고르면 폴더 선택 후 바로 입력 폼으로 이동한다',
    (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            authRepositoryProvider.overrideWith((ref) => FakeAuthRepository()),
            folderRepositoryProvider.overrideWith(
              (ref) => FakeFolderRepository(seed: []),
            ),
            activityRecordRepositoryProvider.overrideWith(
              (ref, folderId) => FakeActivityRecordRepository(folderId),
            ),
          ],
          child: const RoutineLogApp(),
        ),
      );
      await pumpUntilSettled(tester);

      // 먼저 "퇴근" 폴더를 만들어둔다.
      await tester.tap(find.byIcon(CupertinoIcons.add_circled_solid));
      await pumpUntilSettled(tester, times: 5);
      await tester.tap(find.text('새 폴더 만들기'));
      await pumpUntilSettled(tester, times: 15);
      await tester.enterText(find.byType(CupertinoTextField), '퇴근');
      await tester.tap(find.text('만들기'));
      await pumpUntilSettled(tester);

      // 홈 FAB → "기록 추가하기" → 폴더 선택 페이지 → 바로 입력 폼으로 이동해야 한다.
      // (배경의 홈 화면 폴더 카드에도 "퇴근"이 있어 폴더 선택 페이지 안의 것만 특정해서 찾는다.)
      await tester.tap(find.byIcon(CupertinoIcons.add_circled_solid));
      await pumpUntilSettled(tester, times: 5);
      await tester.tap(find.text('기록 추가하기'));
      await pumpUntilSettled(tester, times: 5);
      await tester.tap(
        find.descendant(
          of: find.byType(FolderPickerScreen),
          matching: find.text('퇴근'),
        ),
      );
      await pumpUntilSettled(tester);

      // 폴더 상세 화면을 거치지 않고 바로 기록 입력 폼(제목에 폴더 이름 포함)에 도착한다.
      expect(find.text('퇴근 기록 추가'), findsOneWidget);
      expect(find.byType(CupertinoSwitch), findsOneWidget);
    },
  );

  testWidgets(
    '데모 시드 데이터가 충분하면 폴더 화면 맨 위에 추천 조합이 뜬다',
    (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            authRepositoryProvider.overrideWith((ref) => FakeAuthRepository()),
            // seed를 넘기지 않으면 "퇴근" 데모 폴더 + 샘플 기록 5건이 기본으로 들어간다.
            folderRepositoryProvider.overrideWith((ref) => FakeFolderRepository()),
            activityRecordRepositoryProvider.overrideWith(
              (ref, folderId) => FakeActivityRecordRepository(folderId),
            ),
          ],
          child: const RoutineLogApp(),
        ),
      );
      await pumpUntilSettled(tester);

      await tester.tap(find.text('퇴근'));
      await pumpUntilSettled(tester);

      // 시드 데이터는 최근 3개월치를 "오늘" 기준으로 랜덤 생성하므로(착석 여부/앉은 역만
      // 랜덤, 나머지 필드는 전부 고정) 정확한 퍼센트/건수는 매번 달라질 수 있다 —
      // 그래서 항상 참인 구조적인 부분만 확인한다: 노선/칸-문/행선지/탑승역은 모든 기록에서
      // 동일하므로 "베스트" 조합에도 그대로 나와야 한다.
      // "베스트"는 오늘 요일 데이터로 고정인데 시드는 일요일엔 기록을 만들지 않으므로,
      // 일요일에 테스트를 돌리면 이 카드는 "데이터 없음" 상태라 아래 항목은 건너뛴다.
      if (DateTime.now().weekday != DateTime.sunday) {
        expect(find.textContaining('베스트'), findsOneWidget);
        expect(find.textContaining('수인분당선 4-2 인천행'), findsOneWidget);
        expect(find.textContaining('선릉역 출발'), findsWidgets);
      }

      await tester.scrollUntilVisible(find.text('탑승역별 착석 확률'), 300);
      expect(find.textContaining('선릉역'), findsWidgets);
      expect(find.text('주로 앉은 역'), findsOneWidget);
    },
  );
}
