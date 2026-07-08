import '../activity_type.dart';

/// 방문 당시 날씨 선택지. 강수 강도까지 세분화하면 표본이 과하게 쪼개지므로,
/// 확률 계산에 실제로 의미 있는 수준으로만 나눈다.
const cafeWeatherOptions = <FieldOption>[
  FieldOption('sunny', '맑음'),
  FieldOption('cloudy', '흐림'),
  FieldOption('rainy', '비'),
  FieldOption('snowy', '눈'),
];
