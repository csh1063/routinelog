const _weekdayLabelsKo = <int, String>{
  DateTime.monday: '월',
  DateTime.tuesday: '화',
  DateTime.wednesday: '수',
  DateTime.thursday: '목',
  DateTime.friday: '금',
  DateTime.saturday: '토',
  DateTime.sunday: '일',
};

/// [DateTime.weekday] (1=월 .. 7=일) 값을 화면에 보여줄 한글 요일 라벨로 변환한다.
String weekdayLabel(int weekday) => _weekdayLabelsKo[weekday] ?? '?';

/// 기록 시각에서 요일 차원을 파생시킨다. 별도 필드로 저장하지 않는다.
int dayOfWeekOf(DateTime timestamp) => timestamp.weekday;

/// 통계 그룹핑에 쓰일 시간 구간의 폭(분). 지하철 배차 간격(3~5분)을 고려해
/// 15분으로 잡았다 — 1시간 단위는 출퇴근 시간대에 열차가 너무 많이 섞이고,
/// 분 단위는 매일 정확히 겹치는 기록이 거의 없어 표본이 무의미해진다.
const timeBucketMinutes = 15;

/// 기록 시각에서 통계 그룹핑에 쓰일 시간 구간 차원을 파생시킨다.
/// 반환값은 자정 기준 그 구간이 시작하는 분(0, 15, 30, ..., 1425)이다.
int timeBucketOf(DateTime timestamp) {
  final minuteOfDay = timestamp.hour * 60 + timestamp.minute;
  return (minuteOfDay ~/ timeBucketMinutes) * timeBucketMinutes;
}

/// 구간 시작 분(자정 기준)을 "18:00~18:14" 형태의 라벨로 변환한다.
String timeBucketLabel(int startMinuteOfDay) {
  String format(int totalMinutes) {
    final hour = (totalMinutes ~/ 60) % 24;
    final minute = totalMinutes % 60;
    return '${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}';
  }

  final endMinuteOfDay = startMinuteOfDay + timeBucketMinutes - 1;
  return '${format(startMinuteOfDay)}~${format(endMinuteOfDay)}';
}
