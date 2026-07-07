import '../activity_type.dart';

/// 호선별 대표 행선지(종점 방향) 목록.
///
/// 참고: 직결 운행 구간이나 최근 연장 개통 등으로 실제 노선 상황과
/// 완전히 일치하지 않을 수 있다 — 그래서 항상 "직접 입력"을 함께 열어둔다
/// ([ActivityFieldSchema.allowCustomValue]). 여기 없는 노선을 직접 입력하면
/// 그 값은 이 목록에 없더라도 기록/필터에 그대로 쓰인다.
const Map<String, List<FieldOption>> subwayDirectionsByLine = {
  '1호선': [
    FieldOption('소요산행', '소요산행'),
    FieldOption('동두천행', '동두천행'),
    FieldOption('연천행', '연천행'),
    FieldOption('광운대행', '광운대행'),
    FieldOption('청량리행', '청량리행'),
    FieldOption('서동탄행', '서동탄행'),
    FieldOption('신창행', '신창행'),
    FieldOption('인천행', '인천행'),
  ],
  '2호선': [
    FieldOption('외선순환', '외선순환'),
    FieldOption('내선순환', '내선순환'),
    FieldOption('성수행', '성수행(지선)'),
    FieldOption('신도림행', '신도림행(지선)'),
    FieldOption('까치산행', '까치산행(지선)'),
  ],
  '3호선': [
    FieldOption('대화행', '대화행'),
    FieldOption('오금행', '오금행'),
  ],
  '4호선': [
    FieldOption('당고개행', '당고개행'),
    FieldOption('진접행', '진접행'),
    FieldOption('오이도행', '오이도행'),
    FieldOption('안산행', '안산행'),
    FieldOption('서동탄행', '서동탄행'),
  ],
  '5호선': [
    FieldOption('방화행', '방화행'),
    FieldOption('하남검단산행', '하남검단산행'),
    FieldOption('마천행', '마천행'),
  ],
  '6호선': [
    FieldOption('응암행', '응암행'),
    FieldOption('봉화산행', '봉화산행'),
  ],
  '7호선': [
    FieldOption('장암행', '장암행'),
    FieldOption('석남행', '석남행'),
  ],
  '8호선': [
    FieldOption('암사행', '암사행'),
    FieldOption('모란행', '모란행'),
  ],
  '9호선': [
    FieldOption('개화행', '개화행'),
    FieldOption('중앙보훈병원행', '중앙보훈병원행'),
    FieldOption('마곡나루행', '마곡나루행'),
  ],
  '경의중앙선': [
    FieldOption('문산행', '문산행'),
    FieldOption('임진강행', '임진강행'),
    FieldOption('용문행', '용문행'),
    FieldOption('지평행', '지평행'),
  ],
  '공항철도': [
    FieldOption('서울역행', '서울역행'),
    FieldOption('인천공항2터미널행', '인천공항2터미널행'),
  ],
  '신분당선': [
    FieldOption('강남행', '강남행'),
    FieldOption('신사행', '신사행'),
    FieldOption('광교행', '광교행'),
  ],
  '수인분당선': [
    FieldOption('인천행', '인천행'),
    FieldOption('왕십리행', '왕십리행'),
    FieldOption('청량리행', '청량리행'),
    // 종점까지 안 가는 단거리 운행(예: 막차 전후)도 실제로 자주 있어 종점 외에도 넣어둔다.
    FieldOption('죽전행', '죽전행'),
  ],
  '경춘선': [
    FieldOption('춘천행', '춘천행'),
    FieldOption('청량리행', '청량리행'),
    FieldOption('상봉행', '상봉행'),
  ],
};
