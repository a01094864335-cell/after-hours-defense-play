# Godot 공개판 QC 전체 체크리스트

[시작 문서·재현 절차·검증 범위](README.md)

화면 항목 255개와 공통 관찰 8개를 추적한다. 모든 체크박스는 미완료다. 디자인·기획 평가는 확정 버그가 아니며, 추가 검증 항목은 원인·재현 범위부터 확인한다. 같은 원인을 묶어 수정하더라도 ID별 결과를 남긴다.

우선도: **P0 후보**는 우선 재현·실기 확인, **P1**은 우선 개선, **P2**는 개선 제안이다. 상세 인수인계의 범위·제약이 우선한다.

## 작업 결과 기록 형식

항목마다 `원인 / 변경 파일 / 검증 / 결과 / 커밋 / 전후 캡처`를 덧붙인다. 이미 수정됐거나 미재현인 항목도 그 근거를 기록한다.

## 화면별 개수

| 화면군 | 항목 |
|---|---:|
| [당직실·로비](#lo) | 20 |
| [직원·지원영웅 도감](#ca) | 20 |
| [인사기록·캐릭터 상세](#re) | 20 |
| [채용팩·채용 결과](#pk) | 20 |
| [아이템 상점](#it) | 20 |
| [직원·지원 훈련소](#tr) | 20 |
| [마왕성 이야기책](#bk) | 20 |
| [이야기·채용 스토리 뷰어](#st) | 20 |
| [첫 당직 튜토리얼](#tu) | 20 |
| [전투 보드·HUD](#ba) | 20 |
| [설정·저장 백업](#se) | 20 |
| [전투 보조 모달: 장비·아이템·휴식·보너스](#mo) | 20 |
| [당직 결과·정산](#rs) | 15 |

## 공통 관찰

### G-01

- [ ] **P1 · 공통 관찰** — 320×568에서 게임 내용 폭은 캡처 기준 약 262px, 844×390 가로에서는 약 180px로 축소된다. 버튼 그림과 글자도 함께 작아진다.
- 개선 방향: 전체 포스터 비례 축소 대신 최소 읽기·터치 크기를 지키는 Control 컨테이너와 가로 대응/명확한 회전 안내를 적용한다.
- 증거: [37-small-lobby.png](evidence/37-small-lobby.png) · [39-small-record.png](evidence/39-small-record.png) · [40-landscape-record.png](evidence/40-landscape-record.png)

### G-02

- [ ] **P1 · 공통 관찰** — 초기 PCK+WASM 전송 본문은 약 98.3MB, 압축 해제 합은 약 127.8MB다. 이 클라우드의 시간은 실제 휴대폰 성능으로 일반화하지 않는다.
- 개선 방향: 후속 이야기·불필요한 텍스처를 초기 부팅에서 분리하고 전송·파싱·준비 단계를 사용자에게 알린다.
- 증거: [network-and-dom.json](evidence/network-and-dom.json) · [build-manifest.json](evidence/build-manifest.json) · [95-fixture-wallet-after-fast-reload.png](evidence/95-fixture-wallet-after-fast-reload.png)

### G-03

- [ ] **P1 · 공통 관찰** — Chromium 접근성 트리에는 RootWebArea·Canvas·지원 불가 대체 문구만 있고 게임 버튼이 노출되지 않았다.
- 개선 방향: 실제 Godot Web 접근성 지원 설정·대체 컨트롤·버튼 이름을 검토하고 보조공학으로 재검증한다.
- 증거: [accessibility-tree.json](evidence/accessibility-tree.json)

### G-04

- [ ] **P1 · 공통 관찰** — 한국어 페이지인데 HTML lang=en으로 선언돼 있다.
- 개선 방향: 주 언어를 ko로 선언한다.
- 증거: [network-and-dom.json](evidence/network-and-dom.json)

### G-05

- [ ] **P1 · 공통 관찰** — viewport의 user-scalable=no가 브라우저 확대를 제한한다.
- 개선 방향: 게임 조작과 확대 접근성을 함께 검토하고 최소 글자 크기를 보장한다.
- 증거: [network-and-dom.json](evidence/network-and-dom.json)

### G-06

- [ ] **P1 · 공통 관찰** — 다수 화면에서 배경에 포함된 UI 그림과 실제 텍스트·버튼이 서로 맞지 않는다. 장식 배경과 동적 UI의 좌표 결합이 원인일 가능성이 있으나 프로젝트 원본 전체로 확정한 것은 아니다.
- 개선 방향: 삽화는 그림으로, 이름·비용·상태·클릭 영역은 Godot Theme/Container/NinePatch 기반 컨트롤로 분리한다.
- 증거: [03-mobile-hero-detail.png](evidence/03-mobile-hero-detail.png) · [41-mobile-support-roster.png](evidence/41-mobile-support-roster.png) · [75-fixture-training-staff-upgraded.png](evidence/75-fixture-training-staff-upgraded.png) · [80-fixture-item-purchase-feedback.png](evidence/80-fixture-item-purchase-feedback.png)

### G-07

- [ ] **P2 · 공통 관찰** — 로딩 중 기본 Godot 화면과 진행 막대가 보이지만 다운로드·초기화·준비를 구분하지 않는다.
- 개선 방향: 게임 이름과 준비 단계, 재시도·오류 복구 동선을 제공한다.
- 증거: [95-fixture-wallet-after-fast-reload.png](evidence/95-fixture-wallet-after-fast-reload.png)

### G-08

- [ ] **P2 · 공통 관찰** — 공개 런타임은 index.js/wasm/pck처럼 고정 이름을 쓴다. 업데이트 시 캐시 혼합 여부는 이번 검수에서 재현하지 않았다.
- 개선 방향: 버전 식별·원자적 교체·구버전 캐시 복구를 배포 검증 항목으로 둔다.
- 증거: [build-manifest.json](evidence/build-manifest.json)

<a id="lo"></a>

## 당직실·로비 — 20개

### LO-01

- [ ] **P1 / 재현 현상** — 저장된 당직이 없는 새 세션에도 ‘이어하기’ 그림이 보이며 눌러도 반응이 없다.
- 개선 방향: 실제 버튼 상태와 배경 그림을 분리해 숨기거나 비활성 사유를 표시한다.
- 증거: [50-fresh-lobby-before-resume.png](evidence/50-fresh-lobby-before-resume.png) · [51-fresh-lobby-after-resume.png](evidence/51-fresh-lobby-after-resume.png)

### LO-02

- [ ] **P1 / 디자인 평가** — 새 당직과 이어하기가 동시에 보이지만 현재 저장 상태를 설명하는 문장이 없다.
- 개선 방향: ‘진행 중 WAVE 1’처럼 저장 요약을 행동 옆에 둔다.
- 증거: [01-mobile-start.png](evidence/01-mobile-start.png) · [37-small-lobby.png](evidence/37-small-lobby.png) · [32-desktop-lobby.png](evidence/32-desktop-lobby.png) · [50-fresh-lobby-before-resume.png](evidence/50-fresh-lobby-before-resume.png) · [51-fresh-lobby-after-resume.png](evidence/51-fresh-lobby-after-resume.png) · [98-natural-saved-run-lobby.png](evidence/98-natural-saved-run-lobby.png)

### LO-03

- [ ] **P2 / 기획·정보 설계** — 완료한 최고 기록 10웨이브가 로비에 표시되지 않는다.
- 개선 방향: 최근·최고 기록을 짧게 보여 다음 목표를 만든다.
- 증거: [01-mobile-start.png](evidence/01-mobile-start.png) · [37-small-lobby.png](evidence/37-small-lobby.png) · [32-desktop-lobby.png](evidence/32-desktop-lobby.png) · [50-fresh-lobby-before-resume.png](evidence/50-fresh-lobby-before-resume.png) · [51-fresh-lobby-after-resume.png](evidence/51-fresh-lobby-after-resume.png) · [98-natural-saved-run-lobby.png](evidence/98-natural-saved-run-lobby.png)

### LO-04

- [ ] **P2 / 기획·정보 설계** — 선택된 직원 다섯 명은 얼굴만 보여 편성의 역할 구성을 판단하기 어렵다.
- 개선 방향: 선택 시 이름·역할을 읽을 수 있는 팀 요약을 제공한다.
- 증거: [01-mobile-start.png](evidence/01-mobile-start.png) · [37-small-lobby.png](evidence/37-small-lobby.png) · [32-desktop-lobby.png](evidence/32-desktop-lobby.png) · [50-fresh-lobby-before-resume.png](evidence/50-fresh-lobby-before-resume.png) · [51-fresh-lobby-after-resume.png](evidence/51-fresh-lobby-after-resume.png) · [98-natural-saved-run-lobby.png](evidence/98-natural-saved-run-lobby.png)

### LO-05

- [ ] **P2 / 디자인 평가** — 여섯 번째 + 슬롯이 지원영웅 자리인지 일반 직원 추가 자리인지 불명확하다.
- 개선 방향: ‘지원 0/1’ 레이블을 슬롯에 붙인다.
- 증거: [01-mobile-start.png](evidence/01-mobile-start.png) · [37-small-lobby.png](evidence/37-small-lobby.png) · [32-desktop-lobby.png](evidence/32-desktop-lobby.png) · [50-fresh-lobby-before-resume.png](evidence/50-fresh-lobby-before-resume.png) · [51-fresh-lobby-after-resume.png](evidence/51-fresh-lobby-after-resume.png) · [98-natural-saved-run-lobby.png](evidence/98-natural-saved-run-lobby.png)

### LO-06

- [ ] **P1 / 기획·정보 설계** — 지원이 미편성된 상태에서도 로비에서는 이를 설명하거나 유도하지 않는다.
- 개선 방향: 준비 전 지원 미편성과 획득 경로를 안내한다.
- 증거: [01-mobile-start.png](evidence/01-mobile-start.png) · [37-small-lobby.png](evidence/37-small-lobby.png) · [32-desktop-lobby.png](evidence/32-desktop-lobby.png) · [50-fresh-lobby-before-resume.png](evidence/50-fresh-lobby-before-resume.png) · [51-fresh-lobby-after-resume.png](evidence/51-fresh-lobby-after-resume.png) · [98-natural-saved-run-lobby.png](evidence/98-natural-saved-run-lobby.png)

### LO-07

- [ ] **P1 / 디자인 평가** — 책·아령 아이콘은 텍스트가 없어 처음 방문자가 기능을 추측해야 한다.
- 개선 방향: 이야기책·훈련소라는 짧은 이름을 함께 표시한다.
- 증거: [01-mobile-start.png](evidence/01-mobile-start.png) · [37-small-lobby.png](evidence/37-small-lobby.png) · [32-desktop-lobby.png](evidence/32-desktop-lobby.png) · [50-fresh-lobby-before-resume.png](evidence/50-fresh-lobby-before-resume.png) · [51-fresh-lobby-after-resume.png](evidence/51-fresh-lobby-after-resume.png) · [98-natural-saved-run-lobby.png](evidence/98-natural-saved-run-lobby.png)

### LO-08

- [ ] **P2 / 디자인 평가** — 장식 클립·종·책과 실제 누를 수 있는 책·아령의 그림 문법이 비슷하다.
- 개선 방향: 상호작용 가능한 요소의 공통 테두리·피드백을 정한다.
- 증거: [01-mobile-start.png](evidence/01-mobile-start.png) · [37-small-lobby.png](evidence/37-small-lobby.png) · [32-desktop-lobby.png](evidence/32-desktop-lobby.png) · [50-fresh-lobby-before-resume.png](evidence/50-fresh-lobby-before-resume.png) · [51-fresh-lobby-after-resume.png](evidence/51-fresh-lobby-after-resume.png) · [98-natural-saved-run-lobby.png](evidence/98-natural-saved-run-lobby.png)

### LO-09

- [ ] **P2 / 기획·정보 설계** — 보유 0코인에서 상점·훈련으로 이동해도 돈을 얻는 경로를 로비가 알려주지 않는다.
- 개선 방향: ‘당직 보상으로 획득’ 같은 연결 안내를 둔다.
- 증거: [01-mobile-start.png](evidence/01-mobile-start.png) · [37-small-lobby.png](evidence/37-small-lobby.png) · [32-desktop-lobby.png](evidence/32-desktop-lobby.png) · [50-fresh-lobby-before-resume.png](evidence/50-fresh-lobby-before-resume.png) · [51-fresh-lobby-after-resume.png](evidence/51-fresh-lobby-after-resume.png) · [98-natural-saved-run-lobby.png](evidence/98-natural-saved-run-lobby.png)

### LO-10

- [ ] **P1 / 기획·정보 설계** — 당직 준비를 눌렀는데 새 이야기가 먼저 열리는 경우 전투 진입이 끊긴다.
- 개선 방향: ‘이야기 보고 시작/바로 준비’의 목적을 사전에 알려준다.
- 증거: [01-mobile-start.png](evidence/01-mobile-start.png) · [37-small-lobby.png](evidence/37-small-lobby.png) · [32-desktop-lobby.png](evidence/32-desktop-lobby.png) · [50-fresh-lobby-before-resume.png](evidence/50-fresh-lobby-before-resume.png) · [51-fresh-lobby-after-resume.png](evidence/51-fresh-lobby-after-resume.png) · [98-natural-saved-run-lobby.png](evidence/98-natural-saved-run-lobby.png)

### LO-11

- [ ] **P2 / 기획·정보 설계** — 새 당직이 보드·SP를 새로 시작한다는 설명이 진입 버튼에 없다.
- 개선 방향: 준비 진입 시 이번 당직의 초기화 범위를 요약한다.
- 증거: [01-mobile-start.png](evidence/01-mobile-start.png) · [37-small-lobby.png](evidence/37-small-lobby.png) · [32-desktop-lobby.png](evidence/32-desktop-lobby.png) · [50-fresh-lobby-before-resume.png](evidence/50-fresh-lobby-before-resume.png) · [51-fresh-lobby-after-resume.png](evidence/51-fresh-lobby-after-resume.png) · [98-natural-saved-run-lobby.png](evidence/98-natural-saved-run-lobby.png)

### LO-12

- [ ] **P2 / 디자인 평가** — 게임 로고와 고비의 대형 삽화가 진행 정보보다 훨씬 강해 재방문 목적이 묻힌다.
- 개선 방향: 재방문 상태에서는 이어하기·목표·팀 정보의 위계를 올린다.
- 증거: [01-mobile-start.png](evidence/01-mobile-start.png) · [37-small-lobby.png](evidence/37-small-lobby.png) · [32-desktop-lobby.png](evidence/32-desktop-lobby.png) · [50-fresh-lobby-before-resume.png](evidence/50-fresh-lobby-before-resume.png) · [51-fresh-lobby-after-resume.png](evidence/51-fresh-lobby-after-resume.png) · [98-natural-saved-run-lobby.png](evidence/98-natural-saved-run-lobby.png)

### LO-13

- [ ] **P2 / 디자인 평가** — 모든 방향의 속도선과 번쩍이는 장식이 주요 버튼과 경쟁한다.
- 개선 방향: 버튼 주변에 조용한 면을 확보한다.
- 증거: [01-mobile-start.png](evidence/01-mobile-start.png) · [37-small-lobby.png](evidence/37-small-lobby.png) · [32-desktop-lobby.png](evidence/32-desktop-lobby.png) · [50-fresh-lobby-before-resume.png](evidence/50-fresh-lobby-before-resume.png) · [51-fresh-lobby-after-resume.png](evidence/51-fresh-lobby-after-resume.png) · [98-natural-saved-run-lobby.png](evidence/98-natural-saved-run-lobby.png)

### LO-14

- [ ] **P2 / 디자인 평가** — 직원 슬롯은 캐릭터 명찰보다 소품 카드처럼 보여 편성 편집 진입점이 약하다.
- 개선 방향: 팀 영역에 ‘편성 변경’을 명시한다.
- 증거: [01-mobile-start.png](evidence/01-mobile-start.png) · [37-small-lobby.png](evidence/37-small-lobby.png) · [32-desktop-lobby.png](evidence/32-desktop-lobby.png) · [50-fresh-lobby-before-resume.png](evidence/50-fresh-lobby-before-resume.png) · [51-fresh-lobby-after-resume.png](evidence/51-fresh-lobby-after-resume.png) · [98-natural-saved-run-lobby.png](evidence/98-natural-saved-run-lobby.png)

### LO-15

- [ ] **P2 / 디자인 평가** — 지원 슬롯의 +와 미채용 캐릭터 획득 행동의 관계가 설명되지 않는다.
- 개선 방향: 지원 도감으로 이동한다는 결과를 알려준다.
- 증거: [01-mobile-start.png](evidence/01-mobile-start.png) · [37-small-lobby.png](evidence/37-small-lobby.png) · [32-desktop-lobby.png](evidence/32-desktop-lobby.png) · [50-fresh-lobby-before-resume.png](evidence/50-fresh-lobby-before-resume.png) · [51-fresh-lobby-after-resume.png](evidence/51-fresh-lobby-after-resume.png) · [98-natural-saved-run-lobby.png](evidence/98-natural-saved-run-lobby.png)

### LO-16

- [ ] **P2 / 기획·정보 설계** — 정식 당직과 첫 연수의 차이가 로비의 주 행동 문구에서 구분되지 않는다.
- 개선 방향: ‘첫 연수/정식 당직’을 현재 진행 상태에 맞게 표시한다.
- 증거: [01-mobile-start.png](evidence/01-mobile-start.png) · [37-small-lobby.png](evidence/37-small-lobby.png) · [32-desktop-lobby.png](evidence/32-desktop-lobby.png) · [50-fresh-lobby-before-resume.png](evidence/50-fresh-lobby-before-resume.png) · [51-fresh-lobby-after-resume.png](evidence/51-fresh-lobby-after-resume.png) · [98-natural-saved-run-lobby.png](evidence/98-natural-saved-run-lobby.png)

### LO-17

- [ ] **P2 / 디자인 평가** — 상단 숫자는 아이콘에 의존하며 코인·채용 포인트를 비교할 요약은 없다.
- 개선 방향: 재화 이름과 사용처를 필요한 위치에서 연결한다.
- 증거: [01-mobile-start.png](evidence/01-mobile-start.png) · [37-small-lobby.png](evidence/37-small-lobby.png) · [32-desktop-lobby.png](evidence/32-desktop-lobby.png) · [50-fresh-lobby-before-resume.png](evidence/50-fresh-lobby-before-resume.png) · [51-fresh-lobby-after-resume.png](evidence/51-fresh-lobby-after-resume.png) · [98-natural-saved-run-lobby.png](evidence/98-natural-saved-run-lobby.png)

### LO-18

- [ ] **P2 / 디자인 평가** — 1440×1000에서는 세로 게임을 가운데 놓고 양옆을 큰 검은 띠로 남긴다.
- 개선 방향: 데스크톱용 주변 프레임·도움말 배치 또는 명확한 세로 플레이 안내를 검토한다.
- 증거: [01-mobile-start.png](evidence/01-mobile-start.png) · [37-small-lobby.png](evidence/37-small-lobby.png) · [32-desktop-lobby.png](evidence/32-desktop-lobby.png) · [50-fresh-lobby-before-resume.png](evidence/50-fresh-lobby-before-resume.png) · [51-fresh-lobby-after-resume.png](evidence/51-fresh-lobby-after-resume.png) · [98-natural-saved-run-lobby.png](evidence/98-natural-saved-run-lobby.png)

### LO-19

- [ ] **P2 / 기획·정보 설계** — 첫 안내를 놓친 뒤 로비에서 조작법만 다시 보는 진입점이 보이지 않는다.
- 개선 방향: 이야기 재생과 분리된 짧은 조작 도움말을 제공한다.
- 증거: [01-mobile-start.png](evidence/01-mobile-start.png) · [37-small-lobby.png](evidence/37-small-lobby.png) · [32-desktop-lobby.png](evidence/32-desktop-lobby.png) · [50-fresh-lobby-before-resume.png](evidence/50-fresh-lobby-before-resume.png) · [51-fresh-lobby-after-resume.png](evidence/51-fresh-lobby-after-resume.png) · [98-natural-saved-run-lobby.png](evidence/98-natural-saved-run-lobby.png)

### LO-20

- [ ] **P2 / 디자인 평가** — 프로필·재화·설정은 화면 모서리에 밀집한 반면 핵심 상태 정보 영역은 없다.
- 개선 방향: 헤더에 정보 역할을 나누고 반복 방문 시 읽는 순서를 정한다.
- 증거: [01-mobile-start.png](evidence/01-mobile-start.png) · [37-small-lobby.png](evidence/37-small-lobby.png) · [32-desktop-lobby.png](evidence/32-desktop-lobby.png) · [50-fresh-lobby-before-resume.png](evidence/50-fresh-lobby-before-resume.png) · [51-fresh-lobby-after-resume.png](evidence/51-fresh-lobby-after-resume.png) · [98-natural-saved-run-lobby.png](evidence/98-natural-saved-run-lobby.png)

<a id="ca"></a>

## 직원·지원영웅 도감 — 20개

### CA-01

- [ ] **P1 / 재현 현상** — 카드 이름의 아래쪽이 명찰 경계에서 잘려 보인다.
- 개선 방향: 이름을 이미지 좌표가 아닌 명찰 내부 컨테이너에 배치한다.
- 증거: [02-mobile-roster.png](evidence/02-mobile-roster.png) · [38-small-roster.png](evidence/38-small-roster.png) · [41-mobile-support-roster.png](evidence/41-mobile-support-roster.png) · [85-roster-after-wheel.png](evidence/85-roster-after-wheel.png) · [101-support-detail-return-context.png](evidence/101-support-detail-return-context.png)

### CA-02

- [ ] **P1 / 재현 현상** — 지원 탭의 ‘지원 영웅 0/1’이 빈 편성 띠의 위쪽 경계에 걸친다.
- 개선 방향: 카운터를 프레임 안의 고정 행으로 옮긴다.
- 증거: [41-mobile-support-roster.png](evidence/41-mobile-support-roster.png)

### CA-03

- [ ] **P1 / 디자인 평가** — 지원 탭에도 직원용 편성 프레임과 빈 육각 카운터가 남는다.
- 개선 방향: 탭별 데이터와 장식 프레임을 함께 교체한다.
- 증거: [02-mobile-roster.png](evidence/02-mobile-roster.png) · [38-small-roster.png](evidence/38-small-roster.png) · [41-mobile-support-roster.png](evidence/41-mobile-support-roster.png) · [85-roster-after-wheel.png](evidence/85-roster-after-wheel.png) · [101-support-detail-return-context.png](evidence/101-support-detail-return-context.png)

### CA-04

- [ ] **P2 / 디자인 평가** — 지원 탭인데 대제목은 계속 ‘직원 도감’이라 범주가 섞인다.
- 개선 방향: ‘직원/지원 도감’처럼 현재 범주를 제목에서도 구분한다.
- 증거: [02-mobile-roster.png](evidence/02-mobile-roster.png) · [38-small-roster.png](evidence/38-small-roster.png) · [41-mobile-support-roster.png](evidence/41-mobile-support-roster.png) · [85-roster-after-wheel.png](evidence/85-roster-after-wheel.png) · [101-support-detail-return-context.png](evidence/101-support-detail-return-context.png)

### CA-05

- [ ] **P2 / 디자인 평가** — 빨간 체크가 보유인지 출전인지 설명이 없다.
- 개선 방향: ‘출전 중’ 배지와 보유 상태를 구분한다.
- 증거: [02-mobile-roster.png](evidence/02-mobile-roster.png) · [38-small-roster.png](evidence/38-small-roster.png) · [41-mobile-support-roster.png](evidence/41-mobile-support-roster.png) · [85-roster-after-wheel.png](evidence/85-roster-after-wheel.png) · [101-support-detail-return-context.png](evidence/101-support-detail-return-context.png)

### CA-06

- [ ] **P2 / 디자인 평가** — 체크 없는 밝은 초상과 어두운 미채용 초상을 함께 보고 상태 규칙을 학습해야 한다.
- 개선 방향: 보유·출전·미채용의 명시적 배지를 사용한다.
- 증거: [02-mobile-roster.png](evidence/02-mobile-roster.png) · [38-small-roster.png](evidence/38-small-roster.png) · [41-mobile-support-roster.png](evidence/41-mobile-support-roster.png) · [85-roster-after-wheel.png](evidence/85-roster-after-wheel.png) · [101-support-detail-return-context.png](evidence/101-support-detail-return-context.png)

### CA-07

- [ ] **P1 / 디자인 평가** — 미채용 이름 위의 빨간 글씨와 짙은 초상이 복잡한 명찰과 겹쳐 읽기 어렵다.
- 개선 방향: 잠금 표시는 따로 확보한 상태 행에 둔다.
- 증거: [02-mobile-roster.png](evidence/02-mobile-roster.png) · [38-small-roster.png](evidence/38-small-roster.png) · [41-mobile-support-roster.png](evidence/41-mobile-support-roster.png) · [85-roster-after-wheel.png](evidence/85-roster-after-wheel.png) · [101-support-detail-return-context.png](evidence/101-support-detail-return-context.png)

### CA-08

- [ ] **P2 / 기획·정보 설계** — 미채용 지원만 가득한 초기에 획득 경로가 목록에 보이지 않는다.
- 개선 방향: 지원 획득 방법과 채용팩 진입을 연결한다.
- 증거: [02-mobile-roster.png](evidence/02-mobile-roster.png) · [38-small-roster.png](evidence/38-small-roster.png) · [41-mobile-support-roster.png](evidence/41-mobile-support-roster.png) · [85-roster-after-wheel.png](evidence/85-roster-after-wheel.png) · [101-support-detail-return-context.png](evidence/101-support-detail-return-context.png)

### CA-09

- [ ] **P2 / 기획·정보 설계** — 보유한 캐릭터만 모아 보는 필터가 없다.
- 개선 방향: 보유/미보유/출전 필터를 우선 추가한다.
- 증거: [02-mobile-roster.png](evidence/02-mobile-roster.png) · [38-small-roster.png](evidence/38-small-roster.png) · [41-mobile-support-roster.png](evidence/41-mobile-support-roster.png) · [85-roster-after-wheel.png](evidence/85-roster-after-wheel.png) · [101-support-detail-return-context.png](evidence/101-support-detail-return-context.png)

### CA-10

- [ ] **P2 / 기획·정보 설계** — 공격·지원 역할별 정렬이 없어 편성 목적에 맞게 찾기 어렵다.
- 개선 방향: 실제 역할 기준 필터 또는 정렬을 제공한다.
- 증거: [02-mobile-roster.png](evidence/02-mobile-roster.png) · [38-small-roster.png](evidence/38-small-roster.png) · [41-mobile-support-roster.png](evidence/41-mobile-support-roster.png) · [85-roster-after-wheel.png](evidence/85-roster-after-wheel.png) · [101-support-detail-return-context.png](evidence/101-support-detail-return-context.png)

### CA-11

- [ ] **P2 / 기획·정보 설계** — 긴 명단에서 이름으로 찾는 수단이 없다.
- 개선 방향: 검색 또는 간단한 이름·직군 인덱스를 검토한다.
- 증거: [02-mobile-roster.png](evidence/02-mobile-roster.png) · [38-small-roster.png](evidence/38-small-roster.png) · [41-mobile-support-roster.png](evidence/41-mobile-support-roster.png) · [85-roster-after-wheel.png](evidence/85-roster-after-wheel.png) · [101-support-detail-return-context.png](evidence/101-support-detail-return-context.png)

### CA-12

- [ ] **P2 / 기획·정보 설계** — 목록 카드에는 역할·공격 방식이 없어 상세를 반복해서 열게 된다.
- 개선 방향: 역할 한 줄과 핵심 아이콘을 카드에 노출한다.
- 증거: [02-mobile-roster.png](evidence/02-mobile-roster.png) · [38-small-roster.png](evidence/38-small-roster.png) · [41-mobile-support-roster.png](evidence/41-mobile-support-roster.png) · [85-roster-after-wheel.png](evidence/85-roster-after-wheel.png) · [101-support-detail-return-context.png](evidence/101-support-detail-return-context.png)

### CA-13

- [ ] **P2 / 기획·정보 설계** — 직원별 고등급 스킬 차이를 목록에서 비교할 수 없다.
- 개선 방향: 핵심 특성 요약 또는 비교 모드를 둔다.
- 증거: [02-mobile-roster.png](evidence/02-mobile-roster.png) · [38-small-roster.png](evidence/38-small-roster.png) · [41-mobile-support-roster.png](evidence/41-mobile-support-roster.png) · [85-roster-after-wheel.png](evidence/85-roster-after-wheel.png) · [101-support-detail-return-context.png](evidence/101-support-detail-return-context.png)

### CA-14

- [ ] **P2 / 디자인 평가** — 5/5가 출전 인원인지 수집 진행도인지 숫자만으로 구분되지 않는다.
- 개선 방향: ‘출전 5/5’를 함께 표기한다.
- 증거: [02-mobile-roster.png](evidence/02-mobile-roster.png) · [38-small-roster.png](evidence/38-small-roster.png) · [41-mobile-support-roster.png](evidence/41-mobile-support-roster.png) · [85-roster-after-wheel.png](evidence/85-roster-after-wheel.png) · [101-support-detail-return-context.png](evidence/101-support-detail-return-context.png)

### CA-15

- [ ] **P2 / 디자인 평가** — 편성 띠의 작은 얼굴은 명단 카드와 다른 크기라 대응 관계를 빠르게 찾기 어렵다.
- 개선 방향: 호버·탭 시 해당 카드 강조 또는 이름을 보여준다.
- 증거: [02-mobile-roster.png](evidence/02-mobile-roster.png) · [38-small-roster.png](evidence/38-small-roster.png) · [41-mobile-support-roster.png](evidence/41-mobile-support-roster.png) · [85-roster-after-wheel.png](evidence/85-roster-after-wheel.png) · [101-support-detail-return-context.png](evidence/101-support-detail-return-context.png)

### CA-16

- [ ] **P2 / 기획·정보 설계** — 편성에서 공격수·지원의 조합 효과를 판단할 정보가 없다.
- 개선 방향: 현재 팀의 역할 분포를 요약한다.
- 증거: [02-mobile-roster.png](evidence/02-mobile-roster.png) · [38-small-roster.png](evidence/38-small-roster.png) · [41-mobile-support-roster.png](evidence/41-mobile-support-roster.png) · [85-roster-after-wheel.png](evidence/85-roster-after-wheel.png) · [101-support-detail-return-context.png](evidence/101-support-detail-return-context.png)

### CA-17

- [ ] **P2 / 디자인 평가** — 전체 목록이 여섯 장 단위로 크게 보여 많은 캐릭터 탐색에 스크롤 비용이 든다.
- 개선 방향: 목록 밀도 조절이나 간결 보기로 보완한다.
- 증거: [02-mobile-roster.png](evidence/02-mobile-roster.png) · [38-small-roster.png](evidence/38-small-roster.png) · [41-mobile-support-roster.png](evidence/41-mobile-support-roster.png) · [85-roster-after-wheel.png](evidence/85-roster-after-wheel.png) · [101-support-detail-return-context.png](evidence/101-support-detail-return-context.png)

### CA-18

- [ ] **P2 / 디자인 평가** — 스크롤 끝의 빈 카드 틀이 캐릭터 이미지 로딩 실패처럼 보인다.
- 개선 방향: 실제 데이터가 없는 그리드 칸은 장식 카드로 그리지 않는다.
- 증거: [02-mobile-roster.png](evidence/02-mobile-roster.png) · [38-small-roster.png](evidence/38-small-roster.png) · [41-mobile-support-roster.png](evidence/41-mobile-support-roster.png) · [85-roster-after-wheel.png](evidence/85-roster-after-wheel.png) · [101-support-detail-return-context.png](evidence/101-support-detail-return-context.png)

### CA-19

- [ ] **P2 / 디자인 평가** — 선택·포커스·출전 체크의 강조가 모두 장식 테두리와 경쟁한다.
- 개선 방향: 상태별 시각 언어를 분리한다.
- 증거: [02-mobile-roster.png](evidence/02-mobile-roster.png) · [38-small-roster.png](evidence/38-small-roster.png) · [41-mobile-support-roster.png](evidence/41-mobile-support-roster.png) · [85-roster-after-wheel.png](evidence/85-roster-after-wheel.png) · [101-support-detail-return-context.png](evidence/101-support-detail-return-context.png)

### CA-20

- [ ] **P2 / 기획·정보 설계** — 목록에서 후보 간 차이를 유지한 채 비교하는 흐름이 없다.
- 개선 방향: 상세를 닫았다 다시 찾기보다 비교 가능한 요약을 제공한다.
- 증거: [02-mobile-roster.png](evidence/02-mobile-roster.png) · [38-small-roster.png](evidence/38-small-roster.png) · [41-mobile-support-roster.png](evidence/41-mobile-support-roster.png) · [85-roster-after-wheel.png](evidence/85-roster-after-wheel.png) · [101-support-detail-return-context.png](evidence/101-support-detail-return-context.png)

<a id="re"></a>

## 인사기록·캐릭터 상세 — 20개

### RE-01

- [ ] **P1 / 재현 현상** — 좌상단 뒤로 버튼이 ‘인사기록’ 제목의 첫 부분을 가린다.
- 개선 방향: 헤더를 아이콘·제목의 독립된 슬롯으로 구성한다.
- 증거: [03-mobile-hero-detail.png](evidence/03-mobile-hero-detail.png) · [39-small-record.png](evidence/39-small-record.png) · [40-landscape-record.png](evidence/40-landscape-record.png) · [42-mobile-support-record.png](evidence/42-mobile-support-record.png)

### RE-02

- [ ] **P1 / 재현 현상** — 기본 능력 설명의 첫 줄이 위 프레임 경계에 걸려 잘린다.
- 개선 방향: 문단의 위 패딩과 라벨 최소 높이를 실제 글꼴 기준으로 잡는다.
- 증거: [03-mobile-hero-detail.png](evidence/03-mobile-hero-detail.png) · [42-mobile-support-record.png](evidence/42-mobile-support-record.png)

### RE-03

- [ ] **P1 / 디자인 평가** — 긴 능력 설명은 작은 글자로 조밀하게 배치돼 캐릭터 선택 근거가 읽히지 않는다.
- 개선 방향: 초상보다 능력 본문의 읽기 영역을 우선 확보한다.
- 증거: [03-mobile-hero-detail.png](evidence/03-mobile-hero-detail.png) · [39-small-record.png](evidence/39-small-record.png) · [40-landscape-record.png](evidence/40-landscape-record.png) · [42-mobile-support-record.png](evidence/42-mobile-support-record.png)

### RE-04

- [ ] **P1 / 디자인 평가** — 기본 능력과 고유 스킬이 +·반짝임 아이콘만으로 구분된다.
- 개선 방향: ‘일반 공격/5등급 스킬’ 같은 제목을 붙인다.
- 증거: [03-mobile-hero-detail.png](evidence/03-mobile-hero-detail.png) · [39-small-record.png](evidence/39-small-record.png) · [40-landscape-record.png](evidence/40-landscape-record.png) · [42-mobile-support-record.png](evidence/42-mobile-support-record.png)

### RE-05

- [ ] **P1 / 디자인 평가** — 큰 얼굴이 화면 절반 가까이를 차지해 능력·행동이 아래로 밀린다.
- 개선 방향: 초상은 유지하되 정보와 CTA 공간을 먼저 배분한다.
- 증거: [03-mobile-hero-detail.png](evidence/03-mobile-hero-detail.png) · [39-small-record.png](evidence/39-small-record.png) · [40-landscape-record.png](evidence/40-landscape-record.png) · [42-mobile-support-record.png](evidence/42-mobile-support-record.png)

### RE-06

- [ ] **P2 / 디자인 평가** — 고유 스킬 설명은 사용 가능한 등급 조건과 별도 요약으로 묶여 있지 않다.
- 개선 방향: 발동 조건·효과·쿨다운을 같은 정보 묶음으로 제시한다.
- 증거: [03-mobile-hero-detail.png](evidence/03-mobile-hero-detail.png) · [39-small-record.png](evidence/39-small-record.png) · [40-landscape-record.png](evidence/40-landscape-record.png) · [42-mobile-support-record.png](evidence/42-mobile-support-record.png)

### RE-07

- [ ] **P2 / 기획·정보 설계** — 공격 피해·간격은 있지만 즉시 비교할 DPS 요약이 없다.
- 개선 방향: 수치 조합을 해석할 수 있게 파생 정보 또는 설명을 제공한다.
- 증거: [03-mobile-hero-detail.png](evidence/03-mobile-hero-detail.png) · [39-small-record.png](evidence/39-small-record.png) · [40-landscape-record.png](evidence/40-landscape-record.png) · [42-mobile-support-record.png](evidence/42-mobile-support-record.png)

### RE-08

- [ ] **P2 / 기획·정보 설계** — 타격 범위·대상 우선순위가 카드별 비교 가능한 형식이 아니다.
- 개선 방향: ‘선두/범위/전체’의 일관된 필드를 사용한다.
- 증거: [03-mobile-hero-detail.png](evidence/03-mobile-hero-detail.png) · [39-small-record.png](evidence/39-small-record.png) · [40-landscape-record.png](evidence/40-landscape-record.png) · [42-mobile-support-record.png](evidence/42-mobile-support-record.png)

### RE-09

- [ ] **P2 / 기획·정보 설계** — 현재 장비·훈련이 설명 수치에 포함됐는지 표시가 없다.
- 개선 방향: 기본값과 현재 적용값을 구분한다.
- 증거: [03-mobile-hero-detail.png](evidence/03-mobile-hero-detail.png) · [39-small-record.png](evidence/39-small-record.png) · [40-landscape-record.png](evidence/40-landscape-record.png) · [42-mobile-support-record.png](evidence/42-mobile-support-record.png)

### RE-10

- [ ] **P2 / 기획·정보 설계** — 등급이 오를 때 역할이 어떻게 달라지는지 미리 보기 어렵다.
- 개선 방향: 등급별 변화와 고유 스킬 해금을 미리 볼 수 있게 한다.
- 증거: [03-mobile-hero-detail.png](evidence/03-mobile-hero-detail.png) · [39-small-record.png](evidence/39-small-record.png) · [40-landscape-record.png](evidence/40-landscape-record.png) · [42-mobile-support-record.png](evidence/42-mobile-support-record.png)

### RE-11

- [ ] **P2 / 디자인 평가** — 입사 이야기 버튼 뒤에 책 그림 프레임이 겹쳐 클릭 영역이 이중으로 보인다.
- 개선 방향: 일러스트 장식과 실제 버튼을 한 개의 경계로 정리한다.
- 증거: [03-mobile-hero-detail.png](evidence/03-mobile-hero-detail.png) · [39-small-record.png](evidence/39-small-record.png) · [40-landscape-record.png](evidence/40-landscape-record.png) · [42-mobile-support-record.png](evidence/42-mobile-support-record.png)

### RE-12

- [ ] **P1 / 디자인 평가** — 편성 행동도 여러 금색 프레임이 겹쳐 실제 버튼의 경계가 흐리다.
- 개선 방향: 배경에 구워진 버튼을 제거하고 하나의 상태 있는 버튼을 사용한다.
- 증거: [03-mobile-hero-detail.png](evidence/03-mobile-hero-detail.png) · [39-small-record.png](evidence/39-small-record.png) · [40-landscape-record.png](evidence/40-landscape-record.png) · [42-mobile-support-record.png](evidence/42-mobile-support-record.png)

### RE-13

- [ ] **P2 / 기획·정보 설계** — ‘편성 해제’를 누르기 전 팀에 남는 인원과 역할 변화가 보이지 않는다.
- 개선 방향: 팀 변경 결과를 행동 옆에 간단히 보여준다.
- 증거: [03-mobile-hero-detail.png](evidence/03-mobile-hero-detail.png) · [39-small-record.png](evidence/39-small-record.png) · [40-landscape-record.png](evidence/40-landscape-record.png) · [42-mobile-support-record.png](evidence/42-mobile-support-record.png)

### RE-14

- [ ] **P2 / 기획·정보 설계** — 가득 찬 팀에서 교체할 때의 절차를 상세 화면이 미리 설명하지 않는다.
- 개선 방향: 추가/교체/해제의 다음 단계를 명시한다.
- 증거: [03-mobile-hero-detail.png](evidence/03-mobile-hero-detail.png) · [39-small-record.png](evidence/39-small-record.png) · [40-landscape-record.png](evidence/40-landscape-record.png) · [42-mobile-support-record.png](evidence/42-mobile-support-record.png)

### RE-15

- [ ] **P2 / 기획·정보 설계** — 지원 영웅의 상시 효과와 장착 효과가 같은 스타일의 문장으로 이어진다.
- 개선 방향: ‘보유 효과/장착 효과’를 분리한다.
- 증거: [03-mobile-hero-detail.png](evidence/03-mobile-hero-detail.png) · [39-small-record.png](evidence/39-small-record.png) · [40-landscape-record.png](evidence/40-landscape-record.png) · [42-mobile-support-record.png](evidence/42-mobile-support-record.png)

### RE-16

- [ ] **P1 / 디자인 평가** — 지원 미보유 상태에서는 이야기와 채용 버튼이 모두 회색으로 보여 막다른 화면처럼 보인다.
- 개선 방향: 각 비활성 사유와 가능한 획득 경로를 표시한다.
- 증거: [03-mobile-hero-detail.png](evidence/03-mobile-hero-detail.png) · [39-small-record.png](evidence/39-small-record.png) · [40-landscape-record.png](evidence/40-landscape-record.png) · [42-mobile-support-record.png](evidence/42-mobile-support-record.png)

### RE-17

- [ ] **P2 / 기획·정보 설계** — 지정 채용에 쓸 포인트를 어디서 얻는지 이 화면에는 없다.
- 개선 방향: 부족한 포인트와 획득 방법을 연결한다.
- 증거: [03-mobile-hero-detail.png](evidence/03-mobile-hero-detail.png) · [39-small-record.png](evidence/39-small-record.png) · [40-landscape-record.png](evidence/40-landscape-record.png) · [42-mobile-support-record.png](evidence/42-mobile-support-record.png)

### RE-18

- [ ] **P2 / 기획·정보 설계** — 현재 보유·출전 상태를 확인할 독립된 요약 배지가 없다.
- 개선 방향: 주 행동 문구를 읽기 전에 상태를 파악하게 한다.
- 증거: [03-mobile-hero-detail.png](evidence/03-mobile-hero-detail.png) · [39-small-record.png](evidence/39-small-record.png) · [40-landscape-record.png](evidence/40-landscape-record.png) · [42-mobile-support-record.png](evidence/42-mobile-support-record.png)

### RE-19

- [ ] **P2 / 기획·정보 설계** — 다음·이전 캐릭터 이동이 없어 비교할 때 목록을 계속 왕복한다.
- 개선 방향: 상세 간 이동 또는 비교 보관을 제공한다.
- 증거: [03-mobile-hero-detail.png](evidence/03-mobile-hero-detail.png) · [39-small-record.png](evidence/39-small-record.png) · [40-landscape-record.png](evidence/40-landscape-record.png) · [42-mobile-support-record.png](evidence/42-mobile-support-record.png)

### RE-20

- [ ] **P2 / 디자인 평가** — 이름·직업·능력·이야기·편성의 강조 순서가 모두 금색 장식에 의존한다.
- 개선 방향: 정보의 위계를 글자 크기·여백·상태로 나눈다.
- 증거: [03-mobile-hero-detail.png](evidence/03-mobile-hero-detail.png) · [39-small-record.png](evidence/39-small-record.png) · [40-landscape-record.png](evidence/40-landscape-record.png) · [42-mobile-support-record.png](evidence/42-mobile-support-record.png)

<a id="pk"></a>

## 채용팩·채용 결과 — 20개

### PK-01

- [ ] **P1 / 디자인 평가** — 거대한 포스터가 화면 대부분을 차지해 가격·규칙·구매 판단이 아래에 몰린다.
- 개선 방향: 상품 핵심 정보와 CTA를 먼저 고정하고 삽화는 남은 공간을 채운다.
- 증거: [04-mobile-shop.png](evidence/04-mobile-shop.png) · [62b-fixture-pack-affordable.png](evidence/62b-fixture-pack-affordable.png) · [63b-fixture-pack-rules.png](evidence/63b-fixture-pack-rules.png) · [65-fixture-recruit-purchase-result.png](evidence/65-fixture-recruit-purchase-result.png) · [68-fixture-recruit-revealed.png](evidence/68-fixture-recruit-revealed.png) · [72-fixture-recruit-final-result.png](evidence/72-fixture-recruit-final-result.png)

### PK-02

- [ ] **P1 / 디자인 평가** — ‘영웅 채용팩’이라는 이름과 ‘일반 직원/지원 영웅’ 분류의 용어가 섞인다.
- 개선 방향: 상품명과 배출 범주의 용어를 통일한다.
- 증거: [04-mobile-shop.png](evidence/04-mobile-shop.png) · [62b-fixture-pack-affordable.png](evidence/62b-fixture-pack-affordable.png) · [63b-fixture-pack-rules.png](evidence/63b-fixture-pack-rules.png) · [65-fixture-recruit-purchase-result.png](evidence/65-fixture-recruit-purchase-result.png) · [68-fixture-recruit-revealed.png](evidence/68-fixture-recruit-revealed.png) · [72-fixture-recruit-final-result.png](evidence/72-fixture-recruit-final-result.png)

### PK-03

- [ ] **P1 / 기획·정보 설계** — 기본 90/10 확률과 미보유 지원 보장이 같은 화면에서 어떻게 달라지는지 요약이 약하다.
- 개선 방향: 기본 확률과 이번 구매에 적용되는 보장 상태를 분리한다.
- 증거: [04-mobile-shop.png](evidence/04-mobile-shop.png) · [62b-fixture-pack-affordable.png](evidence/62b-fixture-pack-affordable.png) · [63b-fixture-pack-rules.png](evidence/63b-fixture-pack-rules.png) · [65-fixture-recruit-purchase-result.png](evidence/65-fixture-recruit-purchase-result.png) · [68-fixture-recruit-revealed.png](evidence/68-fixture-recruit-revealed.png) · [72-fixture-recruit-final-result.png](evidence/72-fixture-recruit-final-result.png)

### PK-04

- [ ] **P1 / 디자인 평가** — 아직 사지 않은 새 세션도 보장 1/10으로 보여 진행도와 다음 회차가 혼동된다.
- 개선 방향: ‘현재 0회/다음 1회’처럼 기준을 명시한다.
- 증거: [04-mobile-shop.png](evidence/04-mobile-shop.png) · [62b-fixture-pack-affordable.png](evidence/62b-fixture-pack-affordable.png) · [63b-fixture-pack-rules.png](evidence/63b-fixture-pack-rules.png) · [65-fixture-recruit-purchase-result.png](evidence/65-fixture-recruit-purchase-result.png) · [68-fixture-recruit-revealed.png](evidence/68-fixture-recruit-revealed.png) · [72-fixture-recruit-final-result.png](evidence/72-fixture-recruit-final-result.png)

### PK-05

- [ ] **P2 / 기획·정보 설계** — 포인트와 지원 보장이 나란히 있지만 서로 다른 누적 규칙임을 알려주지 않는다.
- 개선 방향: 각 재화·보장 카운터의 증가 조건을 짧게 붙인다.
- 증거: [04-mobile-shop.png](evidence/04-mobile-shop.png) · [62b-fixture-pack-affordable.png](evidence/62b-fixture-pack-affordable.png) · [63b-fixture-pack-rules.png](evidence/63b-fixture-pack-rules.png) · [65-fixture-recruit-purchase-result.png](evidence/65-fixture-recruit-purchase-result.png) · [68-fixture-recruit-revealed.png](evidence/68-fixture-recruit-revealed.png) · [72-fixture-recruit-final-result.png](evidence/72-fixture-recruit-final-result.png)

### PK-06

- [ ] **P1 / 디자인 평가** — 구매 버튼 주변에 금색·회색 원래 프레임이 겹쳐 비활성·활성 경계가 복잡하다.
- 개선 방향: 실제 버튼 스킨 한 벌에서 상태만 바꾼다.
- 증거: [04-mobile-shop.png](evidence/04-mobile-shop.png) · [62b-fixture-pack-affordable.png](evidence/62b-fixture-pack-affordable.png) · [63b-fixture-pack-rules.png](evidence/63b-fixture-pack-rules.png) · [65-fixture-recruit-purchase-result.png](evidence/65-fixture-recruit-purchase-result.png) · [68-fixture-recruit-revealed.png](evidence/68-fixture-recruit-revealed.png) · [72-fixture-recruit-final-result.png](evidence/72-fixture-recruit-final-result.png)

### PK-07

- [ ] **P2 / 기획·정보 설계** — 초기 0코인에서 비용만 회색으로 보이고 수급 경로 연결이 없다.
- 개선 방향: 필요 코인과 당직 보상 경로를 안내한다.
- 증거: [04-mobile-shop.png](evidence/04-mobile-shop.png) · [62b-fixture-pack-affordable.png](evidence/62b-fixture-pack-affordable.png) · [63b-fixture-pack-rules.png](evidence/63b-fixture-pack-rules.png) · [65-fixture-recruit-purchase-result.png](evidence/65-fixture-recruit-purchase-result.png) · [68-fixture-recruit-revealed.png](evidence/68-fixture-recruit-revealed.png) · [72-fixture-recruit-final-result.png](evidence/72-fixture-recruit-final-result.png)

### PK-08

- [ ] **P1 / 디자인 평가** — 확률 규칙 모달 제목이 두 줄로 갈라져 장식 폭발 모양과 겹친다.
- 개선 방향: 긴 제목을 수용하는 일반 헤더를 사용한다.
- 증거: [04-mobile-shop.png](evidence/04-mobile-shop.png) · [62b-fixture-pack-affordable.png](evidence/62b-fixture-pack-affordable.png) · [63b-fixture-pack-rules.png](evidence/63b-fixture-pack-rules.png) · [65-fixture-recruit-purchase-result.png](evidence/65-fixture-recruit-purchase-result.png) · [68-fixture-recruit-revealed.png](evidence/68-fixture-recruit-revealed.png) · [72-fixture-recruit-final-result.png](evidence/72-fixture-recruit-final-result.png)

### PK-09

- [ ] **P1 / 디자인 평가** — 규칙 설명의 여러 조건이 한 문단 흐름이라 핵심 예외를 훑기 어렵다.
- 개선 방향: 확률·중복·천장·지정 채용을 소제목으로 나눈다.
- 증거: [04-mobile-shop.png](evidence/04-mobile-shop.png) · [62b-fixture-pack-affordable.png](evidence/62b-fixture-pack-affordable.png) · [63b-fixture-pack-rules.png](evidence/63b-fixture-pack-rules.png) · [65-fixture-recruit-purchase-result.png](evidence/65-fixture-recruit-purchase-result.png) · [68-fixture-recruit-revealed.png](evidence/68-fixture-recruit-revealed.png) · [72-fixture-recruit-final-result.png](evidence/72-fixture-recruit-final-result.png)

### PK-10

- [ ] **P2 / 기획·정보 설계** — 각 캐릭터의 확률은 ‘약’으로만 제시돼 적용 기준을 더 확인해야 한다.
- 개선 방향: 정확한 기준과 반올림 원칙을 안내한다.
- 증거: [04-mobile-shop.png](evidence/04-mobile-shop.png) · [62b-fixture-pack-affordable.png](evidence/62b-fixture-pack-affordable.png) · [63b-fixture-pack-rules.png](evidence/63b-fixture-pack-rules.png) · [65-fixture-recruit-purchase-result.png](evidence/65-fixture-recruit-purchase-result.png) · [68-fixture-recruit-revealed.png](evidence/68-fixture-recruit-revealed.png) · [72-fixture-recruit-final-result.png](evidence/72-fixture-recruit-final-result.png)

### PK-11

- [ ] **P2 / 기획·정보 설계** — 미보유 지원 보장이 적용된 구매인지 버튼 옆에서 확실히 확인하기 어렵다.
- 개선 방향: 확정 대상 여부를 결제 직전에 표시한다.
- 증거: [04-mobile-shop.png](evidence/04-mobile-shop.png) · [62b-fixture-pack-affordable.png](evidence/62b-fixture-pack-affordable.png) · [63b-fixture-pack-rules.png](evidence/63b-fixture-pack-rules.png) · [65-fixture-recruit-purchase-result.png](evidence/65-fixture-recruit-purchase-result.png) · [68-fixture-recruit-revealed.png](evidence/68-fixture-recruit-revealed.png) · [72-fixture-recruit-final-result.png](evidence/72-fixture-recruit-final-result.png)

### PK-12

- [ ] **P2 / 기획·정보 설계** — 구매 전 볼 수 있는 후보 명단·역할 목록으로의 직접 진입이 없다.
- 개선 방향: 상품에서 획득 후보 도감으로 연결한다.
- 증거: [04-mobile-shop.png](evidence/04-mobile-shop.png) · [62b-fixture-pack-affordable.png](evidence/62b-fixture-pack-affordable.png) · [63b-fixture-pack-rules.png](evidence/63b-fixture-pack-rules.png) · [65-fixture-recruit-purchase-result.png](evidence/65-fixture-recruit-purchase-result.png) · [68-fixture-recruit-revealed.png](evidence/68-fixture-recruit-revealed.png) · [72-fixture-recruit-final-result.png](evidence/72-fixture-recruit-final-result.png)

### PK-13

- [ ] **P1 / 디자인 평가** — 결제 뒤 봉투 모달은 ‘어떤 동료가 찾아왔을까’와 큰 봉투를 보여 추가 클릭을 요구한다.
- 개선 방향: 연출을 원할 때와 바로 결과를 읽을 때의 목적을 분리한다.
- 증거: [04-mobile-shop.png](evidence/04-mobile-shop.png) · [62b-fixture-pack-affordable.png](evidence/62b-fixture-pack-affordable.png) · [63b-fixture-pack-rules.png](evidence/63b-fixture-pack-rules.png) · [65-fixture-recruit-purchase-result.png](evidence/65-fixture-recruit-purchase-result.png) · [68-fixture-recruit-revealed.png](evidence/68-fixture-recruit-revealed.png) · [72-fixture-recruit-final-result.png](evidence/72-fixture-recruit-final-result.png)

### PK-14

- [ ] **P2 / 기획·정보 설계** — ‘바로 확인’을 눌렀는데 신규 채용 이야기가 먼저 시작돼 결과 확인 목적과 다르다.
- 개선 방향: 이름·신규 여부 요약을 먼저 제시하고 이야기는 이어서 선택한다.
- 증거: [04-mobile-shop.png](evidence/04-mobile-shop.png) · [62b-fixture-pack-affordable.png](evidence/62b-fixture-pack-affordable.png) · [63b-fixture-pack-rules.png](evidence/63b-fixture-pack-rules.png) · [65-fixture-recruit-purchase-result.png](evidence/65-fixture-recruit-purchase-result.png) · [68-fixture-recruit-revealed.png](evidence/68-fixture-recruit-revealed.png) · [72-fixture-recruit-final-result.png](evidence/72-fixture-recruit-final-result.png)

### PK-15

- [ ] **P1 / 기획·정보 설계** — 신규 채용 이야기 닫기 후 바로 상점으로 돌아와 이름·직업·NEW 요약을 다시 읽을 결과 카드가 없다.
- 개선 방향: 획득 결과를 고정된 한 화면에서 확인하게 한다.
- 증거: [04-mobile-shop.png](evidence/04-mobile-shop.png) · [62b-fixture-pack-affordable.png](evidence/62b-fixture-pack-affordable.png) · [63b-fixture-pack-rules.png](evidence/63b-fixture-pack-rules.png) · [65-fixture-recruit-purchase-result.png](evidence/65-fixture-recruit-purchase-result.png) · [68-fixture-recruit-revealed.png](evidence/68-fixture-recruit-revealed.png) · [72-fixture-recruit-final-result.png](evidence/72-fixture-recruit-final-result.png)

### PK-16

- [ ] **P2 / 기획·정보 설계** — 획득 직원을 바로 편성하거나 상세로 이동하는 행동이 결과 흐름에 없다.
- 개선 방향: ‘인사기록/편성하기’를 결과 카드에 둔다.
- 증거: [04-mobile-shop.png](evidence/04-mobile-shop.png) · [62b-fixture-pack-affordable.png](evidence/62b-fixture-pack-affordable.png) · [63b-fixture-pack-rules.png](evidence/63b-fixture-pack-rules.png) · [65-fixture-recruit-purchase-result.png](evidence/65-fixture-recruit-purchase-result.png) · [68-fixture-recruit-revealed.png](evidence/68-fixture-recruit-revealed.png) · [72-fixture-recruit-final-result.png](evidence/72-fixture-recruit-final-result.png)

### PK-17

- [ ] **P2 / 기획·정보 설계** — 중복 여부와 포인트 보상은 상점 카운터를 다시 읽어야 이해하기 쉽다.
- 개선 방향: 해당 구매의 실제 중복 보상을 결과에 요약한다.
- 증거: [04-mobile-shop.png](evidence/04-mobile-shop.png) · [62b-fixture-pack-affordable.png](evidence/62b-fixture-pack-affordable.png) · [63b-fixture-pack-rules.png](evidence/63b-fixture-pack-rules.png) · [65-fixture-recruit-purchase-result.png](evidence/65-fixture-recruit-purchase-result.png) · [68-fixture-recruit-revealed.png](evidence/68-fixture-recruit-revealed.png) · [72-fixture-recruit-final-result.png](evidence/72-fixture-recruit-final-result.png)

### PK-18

- [ ] **P2 / 디자인 평가** — 연출 닫기 X와 결과 확인 버튼의 역할 차이가 안내되지 않는다.
- 개선 방향: 필수 결과 확인 단계와 연출 건너뛰기를 구분한다.
- 증거: [04-mobile-shop.png](evidence/04-mobile-shop.png) · [62b-fixture-pack-affordable.png](evidence/62b-fixture-pack-affordable.png) · [63b-fixture-pack-rules.png](evidence/63b-fixture-pack-rules.png) · [65-fixture-recruit-purchase-result.png](evidence/65-fixture-recruit-purchase-result.png) · [68-fixture-recruit-revealed.png](evidence/68-fixture-recruit-revealed.png) · [72-fixture-recruit-final-result.png](evidence/72-fixture-recruit-final-result.png)

### PK-19

- [ ] **P2 / 기획·정보 설계** — 구매 후 결과를 다시 확인할 짧은 획득 기록이 보이지 않는다.
- 개선 방향: 최근 획득 한 건이라도 확인할 수 있게 한다.
- 증거: [04-mobile-shop.png](evidence/04-mobile-shop.png) · [62b-fixture-pack-affordable.png](evidence/62b-fixture-pack-affordable.png) · [63b-fixture-pack-rules.png](evidence/63b-fixture-pack-rules.png) · [65-fixture-recruit-purchase-result.png](evidence/65-fixture-recruit-purchase-result.png) · [68-fixture-recruit-revealed.png](evidence/68-fixture-recruit-revealed.png) · [72-fixture-recruit-final-result.png](evidence/72-fixture-recruit-final-result.png)

### PK-20

- [ ] **P2 / 기획·정보 설계** — 추가 구매 판단에 필요한 남은 재화·보장 변화가 결과에 함께 묶이지 않는다.
- 개선 방향: ‘이번 결과·잔액·다음 보장’을 한 묶음으로 제공한다.
- 증거: [04-mobile-shop.png](evidence/04-mobile-shop.png) · [62b-fixture-pack-affordable.png](evidence/62b-fixture-pack-affordable.png) · [63b-fixture-pack-rules.png](evidence/63b-fixture-pack-rules.png) · [65-fixture-recruit-purchase-result.png](evidence/65-fixture-recruit-purchase-result.png) · [68-fixture-recruit-revealed.png](evidence/68-fixture-recruit-revealed.png) · [72-fixture-recruit-final-result.png](evidence/72-fixture-recruit-final-result.png)

<a id="it"></a>

## 아이템 상점 — 20개

### IT-01

- [ ] **P1 / 재현 현상** — 아이템 탭 뒤에 다른 제목 글자·프레임이 비쳐 제목이 이중으로 보인다.
- 개선 방향: 배경에 포함된 제목과 실제 탭 UI를 분리한다.
- 증거: [05-mobile-items.png](evidence/05-mobile-items.png) · [79-fixture-items-affordable.png](evidence/79-fixture-items-affordable.png) · [80-fixture-item-purchase-feedback.png](evidence/80-fixture-item-purchase-feedback.png) · [94-fixture-purchase-before-reload.png](evidence/94-fixture-purchase-before-reload.png) · [97-fixture-wallet-after-reload-ready.png](evidence/97-fixture-wallet-after-reload-ready.png)

### IT-02

- [ ] **P1 / 디자인 평가** — 세 번째 상품의 구매 버튼이 하단 내비게이션에 바짝 붙어 경계가 압착된다.
- 개선 방향: 본문 스크롤 끝에 고정 내비 높이만큼 여유를 둔다.
- 증거: [05-mobile-items.png](evidence/05-mobile-items.png) · [79-fixture-items-affordable.png](evidence/79-fixture-items-affordable.png) · [80-fixture-item-purchase-feedback.png](evidence/80-fixture-item-purchase-feedback.png) · [94-fixture-purchase-before-reload.png](evidence/94-fixture-purchase-before-reload.png) · [97-fixture-wallet-after-reload-ready.png](evidence/97-fixture-wallet-after-reload-ready.png)

### IT-03

- [ ] **P1 / 디자인 평가** — 상단 잔액이 숫자로만 표시돼 채용팩 탭의 코인 아이콘과 일관되지 않는다.
- 개선 방향: 재화 단위와 아이콘을 탭 전환에도 유지한다.
- 증거: [05-mobile-items.png](evidence/05-mobile-items.png) · [79-fixture-items-affordable.png](evidence/79-fixture-items-affordable.png) · [80-fixture-item-purchase-feedback.png](evidence/80-fixture-item-purchase-feedback.png) · [94-fixture-purchase-before-reload.png](evidence/94-fixture-purchase-before-reload.png) · [97-fixture-wallet-after-reload-ready.png](evidence/97-fixture-wallet-after-reload-ready.png)

### IT-04

- [ ] **P2 / 디자인 평가** — 같은 영웅 일러스트가 상품보다 큰 비중을 차지해 실제 아이템 탐색 공간이 줄어든다.
- 개선 방향: 상품 정보가 필요한 화면에서는 삽화 높이를 줄인다.
- 증거: [05-mobile-items.png](evidence/05-mobile-items.png) · [79-fixture-items-affordable.png](evidence/79-fixture-items-affordable.png) · [80-fixture-item-purchase-feedback.png](evidence/80-fixture-item-purchase-feedback.png) · [94-fixture-purchase-before-reload.png](evidence/94-fixture-purchase-before-reload.png) · [97-fixture-wallet-after-reload-ready.png](evidence/97-fixture-wallet-after-reload-ready.png)

### IT-05

- [ ] **P1 / 기획·정보 설계** — 등급 합성권의 설명만으로 일반 합성과 무엇이 달라지는지 알기 어렵다.
- 개선 방향: 일반 규칙과 달라지는 조건을 한 줄로 비교한다.
- 증거: [05-mobile-items.png](evidence/05-mobile-items.png) · [79-fixture-items-affordable.png](evidence/79-fixture-items-affordable.png) · [80-fixture-item-purchase-feedback.png](evidence/80-fixture-item-purchase-feedback.png) · [94-fixture-purchase-before-reload.png](evidence/94-fixture-purchase-before-reload.png) · [97-fixture-wallet-after-reload-ready.png](evidence/97-fixture-wallet-after-reload-ready.png)

### IT-06

- [ ] **P1 / 기획·정보 설계** — 등급 합성권 사용 후에도 실패 가능성이 있는지 상점에서는 드러나지 않는다.
- 개선 방향: 성공 보장 여부와 적용 확률 규칙을 명시한다.
- 증거: [05-mobile-items.png](evidence/05-mobile-items.png) · [79-fixture-items-affordable.png](evidence/79-fixture-items-affordable.png) · [80-fixture-item-purchase-feedback.png](evidence/80-fixture-item-purchase-feedback.png) · [94-fixture-purchase-before-reload.png](evidence/94-fixture-purchase-before-reload.png) · [97-fixture-wallet-after-reload-ready.png](evidence/97-fixture-wallet-after-reload-ready.png)

### IT-07

- [ ] **P1 / 기획·정보 설계** — 종류 합성권은 ‘같은 종류 합성’만 써 있어 다른 등급 조합의 가능 여부가 불명확하다.
- 개선 방향: 허용 조합과 결과 등급 규칙을 구체적으로 설명한다.
- 증거: [05-mobile-items.png](evidence/05-mobile-items.png) · [79-fixture-items-affordable.png](evidence/79-fixture-items-affordable.png) · [80-fixture-item-purchase-feedback.png](evidence/80-fixture-item-purchase-feedback.png) · [94-fixture-purchase-before-reload.png](evidence/94-fixture-purchase-before-reload.png) · [97-fixture-wallet-after-reload-ready.png](evidence/97-fixture-wallet-after-reload-ready.png)

### IT-08

- [ ] **P2 / 기획·정보 설계** — 두 합성권이 사용 시 대상을 선택해야 하는 도구라는 설명이 없다.
- 개선 방향: ‘사용→두 직원 선택’의 조작 순서를 붙인다.
- 증거: [05-mobile-items.png](evidence/05-mobile-items.png) · [79-fixture-items-affordable.png](evidence/79-fixture-items-affordable.png) · [80-fixture-item-purchase-feedback.png](evidence/80-fixture-item-purchase-feedback.png) · [94-fixture-purchase-before-reload.png](evidence/94-fixture-purchase-before-reload.png) · [97-fixture-wallet-after-reload-ready.png](evidence/97-fixture-wallet-after-reload-ready.png)

### IT-09

- [ ] **P1 / 기획·정보 설계** — 마왕 깨우기는 ‘즉시 출동’만 보여 현재 적·미등장 적의 적용 차이를 알 수 없다.
- 개선 방향: 현재 전장의 적에게 적용되는 범위를 설명한다.
- 증거: [05-mobile-items.png](evidence/05-mobile-items.png) · [79-fixture-items-affordable.png](evidence/79-fixture-items-affordable.png) · [80-fixture-item-purchase-feedback.png](evidence/80-fixture-item-purchase-feedback.png) · [94-fixture-purchase-before-reload.png](evidence/94-fixture-purchase-before-reload.png) · [97-fixture-wallet-after-reload-ready.png](evidence/97-fixture-wallet-after-reload-ready.png)

### IT-10

- [ ] **P2 / 기획·정보 설계** — 군단장에게 어떤 효과가 적용되는지 상점에서 확인하기 어렵다.
- 개선 방향: 일반 적·군단장 적용 차이가 있으면 함께 표시한다.
- 증거: [05-mobile-items.png](evidence/05-mobile-items.png) · [79-fixture-items-affordable.png](evidence/79-fixture-items-affordable.png) · [80-fixture-item-purchase-feedback.png](evidence/80-fixture-item-purchase-feedback.png) · [94-fixture-purchase-before-reload.png](evidence/94-fixture-purchase-before-reload.png) · [97-fixture-wallet-after-reload-ready.png](evidence/97-fixture-wallet-after-reload-ready.png)

### IT-11

- [ ] **P2 / 기획·정보 설계** — 세 상품에 전투 전용인지·새 당직에도 보관되는지 범위 설명이 없다.
- 개선 방향: 사용 시점과 소모·보관 범위를 명시한다.
- 증거: [05-mobile-items.png](evidence/05-mobile-items.png) · [79-fixture-items-affordable.png](evidence/79-fixture-items-affordable.png) · [80-fixture-item-purchase-feedback.png](evidence/80-fixture-item-purchase-feedback.png) · [94-fixture-purchase-before-reload.png](evidence/94-fixture-purchase-before-reload.png) · [97-fixture-wallet-after-reload-ready.png](evidence/97-fixture-wallet-after-reload-ready.png)

### IT-12

- [ ] **P2 / 디자인 평가** — 구매 버튼이 ‘20 코인’처럼 가격만 적혀 있어 누르는 행동이 분명하지 않다.
- 개선 방향: ‘20 코인 · 구매’처럼 동사를 포함한다.
- 증거: [05-mobile-items.png](evidence/05-mobile-items.png) · [79-fixture-items-affordable.png](evidence/79-fixture-items-affordable.png) · [80-fixture-item-purchase-feedback.png](evidence/80-fixture-item-purchase-feedback.png) · [94-fixture-purchase-before-reload.png](evidence/94-fixture-purchase-before-reload.png) · [97-fixture-wallet-after-reload-ready.png](evidence/97-fixture-wallet-after-reload-ready.png)

### IT-13

- [ ] **P2 / 기획·정보 설계** — 채용팩과 달리 구매 후 예상 잔액이 표시되지 않는다.
- 개선 방향: 동일한 지불 요약을 사용한다.
- 증거: [05-mobile-items.png](evidence/05-mobile-items.png) · [79-fixture-items-affordable.png](evidence/79-fixture-items-affordable.png) · [80-fixture-item-purchase-feedback.png](evidence/80-fixture-item-purchase-feedback.png) · [94-fixture-purchase-before-reload.png](evidence/94-fixture-purchase-before-reload.png) · [97-fixture-wallet-after-reload-ready.png](evidence/97-fixture-wallet-after-reload-ready.png)

### IT-14

- [ ] **P2 / 디자인 평가** — 보유량은 작은 주머니·숫자로만 보여 현재 소지와 구매 개수의 관계를 계산해야 한다.
- 개선 방향: ‘보유 1 → 2개’ 같은 변화 예고를 검토한다.
- 증거: [05-mobile-items.png](evidence/05-mobile-items.png) · [79-fixture-items-affordable.png](evidence/79-fixture-items-affordable.png) · [80-fixture-item-purchase-feedback.png](evidence/80-fixture-item-purchase-feedback.png) · [94-fixture-purchase-before-reload.png](evidence/94-fixture-purchase-before-reload.png) · [97-fixture-wallet-after-reload-ready.png](evidence/97-fixture-wallet-after-reload-ready.png)

### IT-15

- [ ] **P2 / 디자인 평가** — 구매 후 결과가 보유 숫자 변경에 의존해 완료 상태를 놓치기 쉽다.
- 개선 방향: 품목과 추가 수량이 확인되는 짧은 완료 피드백을 남긴다.
- 증거: [05-mobile-items.png](evidence/05-mobile-items.png) · [79-fixture-items-affordable.png](evidence/79-fixture-items-affordable.png) · [80-fixture-item-purchase-feedback.png](evidence/80-fixture-item-purchase-feedback.png) · [94-fixture-purchase-before-reload.png](evidence/94-fixture-purchase-before-reload.png) · [97-fixture-wallet-after-reload-ready.png](evidence/97-fixture-wallet-after-reload-ready.png)

### IT-16

- [ ] **P2 / 기획·정보 설계** — 반복 구매에 필요한 수량·총비용 선택이 없어 여러 번 눌러야 한다.
- 개선 방향: 수량 선택은 실제 구매 빈도 자료를 보고 검토한다.
- 증거: [05-mobile-items.png](evidence/05-mobile-items.png) · [79-fixture-items-affordable.png](evidence/79-fixture-items-affordable.png) · [80-fixture-item-purchase-feedback.png](evidence/80-fixture-item-purchase-feedback.png) · [94-fixture-purchase-before-reload.png](evidence/94-fixture-purchase-before-reload.png) · [97-fixture-wallet-after-reload-ready.png](evidence/97-fixture-wallet-after-reload-ready.png)

### IT-17

- [ ] **P2 / 기획·정보 설계** — 소환·장비와 달리 영구 코인을 소비한다는 차이를 별도로 강조하지 않는다.
- 개선 방향: 소모 재화의 종류를 일관되게 표기한다.
- 증거: [05-mobile-items.png](evidence/05-mobile-items.png) · [79-fixture-items-affordable.png](evidence/79-fixture-items-affordable.png) · [80-fixture-item-purchase-feedback.png](evidence/80-fixture-item-purchase-feedback.png) · [94-fixture-purchase-before-reload.png](evidence/94-fixture-purchase-before-reload.png) · [97-fixture-wallet-after-reload-ready.png](evidence/97-fixture-wallet-after-reload-ready.png)

### IT-18

- [ ] **P2 / 디자인 평가** — 다른 아이템의 활성·비활성 색이 가격 버튼 한 곳에만 있어 상품 전체의 상태가 약하다.
- 개선 방향: 부족 사유를 해당 상품 정보와 함께 표시한다.
- 증거: [05-mobile-items.png](evidence/05-mobile-items.png) · [79-fixture-items-affordable.png](evidence/79-fixture-items-affordable.png) · [80-fixture-item-purchase-feedback.png](evidence/80-fixture-item-purchase-feedback.png) · [94-fixture-purchase-before-reload.png](evidence/94-fixture-purchase-before-reload.png) · [97-fixture-wallet-after-reload-ready.png](evidence/97-fixture-wallet-after-reload-ready.png)

### IT-19

- [ ] **P2 / 기획·정보 설계** — 보유 아이템을 전투에서 어디서 쓰는지 상점에서 바로 이해하기 어렵다.
- 개선 방향: 전투 아이템 메뉴와 대응하는 안내를 제공한다.
- 증거: [05-mobile-items.png](evidence/05-mobile-items.png) · [79-fixture-items-affordable.png](evidence/79-fixture-items-affordable.png) · [80-fixture-item-purchase-feedback.png](evidence/80-fixture-item-purchase-feedback.png) · [94-fixture-purchase-before-reload.png](evidence/94-fixture-purchase-before-reload.png) · [97-fixture-wallet-after-reload-ready.png](evidence/97-fixture-wallet-after-reload-ready.png)

### IT-20

- [ ] **P1 / 재현 현상** — 구매 완료 화면(1824코인·2개) 직후 새로고침에서 이전 상태(1844코인·1개)로 되돌아간 사례가 있다.
- 개선 방향: 영속 저장 완료를 확인하고 완료 상태를 표시한다. 대기 후 재검에서는 정상 유지됐다.
- 증거: [94-fixture-purchase-before-reload.png](evidence/94-fixture-purchase-before-reload.png) · [97-fixture-wallet-after-reload-ready.png](evidence/97-fixture-wallet-after-reload-ready.png) · [purchase-reload-check.txt](evidence/purchase-reload-check.txt) · [103-fixture-save-timing-purchased.png](evidence/103-fixture-save-timing-purchased.png) · [104-fixture-save-timing-after-waited-reload.png](evidence/104-fixture-save-timing-after-waited-reload.png) · [storage-timing-check.txt](evidence/storage-timing-check.txt)

<a id="tr"></a>

## 직원·지원 훈련소 — 20개

### TR-01

- [ ] **P1 / 재현 현상** — 네 자리 잔액이 훈련소 상단 재화 프레임 오른쪽으로 넘친다.
- 개선 방향: 충분한 폭·최소 글자 크기·숫자 축약 규칙을 정한다.
- 증거: [75-fixture-training-staff-upgraded.png](evidence/75-fixture-training-staff-upgraded.png) · [91-large-phone-training.png](evidence/91-large-phone-training.png)

### TR-02

- [ ] **P1 / 기획·정보 설계** — 훈련 패널에는 Lv.1→Lv.2만 있고 실제 강화 효과 수치가 보이지 않는다.
- 개선 방향: 현재 효과와 구매 후 효과를 함께 표시한다.
- 증거: [06b-mobile-training-settled.png](evidence/06b-mobile-training-settled.png) · [07-mobile-training-support.png](evidence/07-mobile-training-support.png) · [75-fixture-training-staff-upgraded.png](evidence/75-fixture-training-staff-upgraded.png) · [77-fixture-training-support-upgraded.png](evidence/77-fixture-training-support-upgraded.png) · [91-large-phone-training.png](evidence/91-large-phone-training.png)

### TR-03

- [ ] **P1 / 기획·정보 설계** — 지원 훈련도 무엇이 강화되는지 설명 없이 레벨만 올라간다.
- 개선 방향: 지원별 적용 효과 또는 공통 적용 규칙을 표시한다.
- 증거: [06b-mobile-training-settled.png](evidence/06b-mobile-training-settled.png) · [07-mobile-training-support.png](evidence/07-mobile-training-support.png) · [75-fixture-training-staff-upgraded.png](evidence/75-fixture-training-staff-upgraded.png) · [77-fixture-training-support-upgraded.png](evidence/77-fixture-training-support-upgraded.png) · [91-large-phone-training.png](evidence/91-large-phone-training.png)

### TR-04

- [ ] **P1 / 기획·정보 설계** — 직원 그룹 전체 강화인지 개별 캐릭터 강화인지 화면만으로 명확하지 않다.
- 개선 방향: ‘직원 전체/지원 전체’ 적용 범위를 명시한다.
- 증거: [06b-mobile-training-settled.png](evidence/06b-mobile-training-settled.png) · [07-mobile-training-support.png](evidence/07-mobile-training-support.png) · [75-fixture-training-staff-upgraded.png](evidence/75-fixture-training-staff-upgraded.png) · [77-fixture-training-support-upgraded.png](evidence/77-fixture-training-support-upgraded.png) · [91-large-phone-training.png](evidence/91-large-phone-training.png)

### TR-05

- [ ] **P1 / 디자인 평가** — 코인이 없을 때 지원 훈련 버튼은 금색으로 남아 직원 훈련의 회색 상태와 다르다.
- 개선 방향: 같은 조건의 비활성 시각 규칙을 통일한다.
- 증거: [06b-mobile-training-settled.png](evidence/06b-mobile-training-settled.png) · [07-mobile-training-support.png](evidence/07-mobile-training-support.png)

### TR-06

- [ ] **P1 / 디자인 평가** — 부족 코인 문구가 얇은 밑줄과 버튼 사이에 끼어 눈에 잘 들어오지 않는다.
- 개선 방향: 결제 상태를 독립된 텍스트 행으로 확보한다.
- 증거: [06b-mobile-training-settled.png](evidence/06b-mobile-training-settled.png) · [07-mobile-training-support.png](evidence/07-mobile-training-support.png) · [75-fixture-training-staff-upgraded.png](evidence/75-fixture-training-staff-upgraded.png) · [77-fixture-training-support-upgraded.png](evidence/77-fixture-training-support-upgraded.png) · [91-large-phone-training.png](evidence/91-large-phone-training.png)

### TR-07

- [ ] **P1 / 재현 현상** — 하단 내비게이션 뒤에 원래 내비 장식이 겹쳐 이중 행처럼 보인다.
- 개선 방향: 배경의 조작부 그림을 제거하고 실제 내비만 남긴다.
- 증거: [06b-mobile-training-settled.png](evidence/06b-mobile-training-settled.png) · [07-mobile-training-support.png](evidence/07-mobile-training-support.png) · [75-fixture-training-staff-upgraded.png](evidence/75-fixture-training-staff-upgraded.png) · [77-fixture-training-support-upgraded.png](evidence/77-fixture-training-support-upgraded.png) · [91-large-phone-training.png](evidence/91-large-phone-training.png)

### TR-08

- [ ] **P1 / 디자인 평가** — 훈련 버튼 위에 별도의 금색 프레임이 남아 버튼이 겹쳐 보인다.
- 개선 방향: 강화 CTA를 하나의 컨트롤로 정리한다.
- 증거: [06b-mobile-training-settled.png](evidence/06b-mobile-training-settled.png) · [07-mobile-training-support.png](evidence/07-mobile-training-support.png) · [75-fixture-training-staff-upgraded.png](evidence/75-fixture-training-staff-upgraded.png) · [77-fixture-training-support-upgraded.png](evidence/77-fixture-training-support-upgraded.png) · [91-large-phone-training.png](evidence/91-large-phone-training.png)

### TR-09

- [ ] **P2 / 기획·정보 설계** — Lv.2→Lv.3 표기는 현재 레벨보다 다음 행동 중심이라 방금 산 결과 확인이 약하다.
- 개선 방향: ‘현재 Lv.2 / 다음 Lv.3’를 구분한다.
- 증거: [06b-mobile-training-settled.png](evidence/06b-mobile-training-settled.png) · [07-mobile-training-support.png](evidence/07-mobile-training-support.png) · [75-fixture-training-staff-upgraded.png](evidence/75-fixture-training-staff-upgraded.png) · [77-fixture-training-support-upgraded.png](evidence/77-fixture-training-support-upgraded.png) · [91-large-phone-training.png](evidence/91-large-phone-training.png)

### TR-10

- [ ] **P2 / 기획·정보 설계** — 다음 비용 10코인이 보이지만 구매 후 잔액은 계산해야 한다.
- 개선 방향: 강화 전 지불 요약을 함께 표시한다.
- 증거: [06b-mobile-training-settled.png](evidence/06b-mobile-training-settled.png) · [07-mobile-training-support.png](evidence/07-mobile-training-support.png) · [75-fixture-training-staff-upgraded.png](evidence/75-fixture-training-staff-upgraded.png) · [77-fixture-training-support-upgraded.png](evidence/77-fixture-training-support-upgraded.png) · [91-large-phone-training.png](evidence/91-large-phone-training.png)

### TR-11

- [ ] **P2 / 기획·정보 설계** — 훈련 효과가 새로 채용한 영웅에도 적용되는지 화면에 설명이 없다.
- 개선 방향: 신규 캐릭터 적용 범위를 표시한다.
- 증거: [06b-mobile-training-settled.png](evidence/06b-mobile-training-settled.png) · [07-mobile-training-support.png](evidence/07-mobile-training-support.png) · [75-fixture-training-staff-upgraded.png](evidence/75-fixture-training-staff-upgraded.png) · [77-fixture-training-support-upgraded.png](evidence/77-fixture-training-support-upgraded.png) · [91-large-phone-training.png](evidence/91-large-phone-training.png)

### TR-12

- [ ] **P2 / 기획·정보 설계** — 이미 진행 중인 당직에 적용되는지 다음 당직부터인지 알 수 없다.
- 개선 방향: 적용 시점을 분명히 안내한다.
- 증거: [06b-mobile-training-settled.png](evidence/06b-mobile-training-settled.png) · [07-mobile-training-support.png](evidence/07-mobile-training-support.png) · [75-fixture-training-staff-upgraded.png](evidence/75-fixture-training-staff-upgraded.png) · [77-fixture-training-support-upgraded.png](evidence/77-fixture-training-support-upgraded.png) · [91-large-phone-training.png](evidence/91-large-phone-training.png)

### TR-13

- [ ] **P2 / 기획·정보 설계** — 지원 영웅이 하나도 없는데도 지원 강화 구매를 할 수 있으며 효용이 설명되지 않는다.
- 개선 방향: 현재 적용 대상 0명과 향후 적용 의미를 알린다.
- 증거: [06b-mobile-training-settled.png](evidence/06b-mobile-training-settled.png) · [07-mobile-training-support.png](evidence/07-mobile-training-support.png) · [75-fixture-training-staff-upgraded.png](evidence/75-fixture-training-staff-upgraded.png) · [77-fixture-training-support-upgraded.png](evidence/77-fixture-training-support-upgraded.png) · [91-large-phone-training.png](evidence/91-large-phone-training.png)

### TR-14

- [ ] **P2 / 기획·정보 설계** — 강화 후 상승량을 다시 읽을 결과 요약이 없다.
- 개선 방향: 상승한 효과·레벨·지불액을 간단히 남긴다.
- 증거: [06b-mobile-training-settled.png](evidence/06b-mobile-training-settled.png) · [07-mobile-training-support.png](evidence/07-mobile-training-support.png) · [75-fixture-training-staff-upgraded.png](evidence/75-fixture-training-staff-upgraded.png) · [77-fixture-training-support-upgraded.png](evidence/77-fixture-training-support-upgraded.png) · [91-large-phone-training.png](evidence/91-large-phone-training.png)

### TR-15

- [ ] **P2 / 기획·정보 설계** — 중요한 해금 레벨이나 다음 목표를 확인할 수 없다.
- 개선 방향: 실제 존재하는 해금 조건이 있다면 마일스톤으로 보여준다.
- 증거: [06b-mobile-training-settled.png](evidence/06b-mobile-training-settled.png) · [07-mobile-training-support.png](evidence/07-mobile-training-support.png) · [75-fixture-training-staff-upgraded.png](evidence/75-fixture-training-staff-upgraded.png) · [77-fixture-training-support-upgraded.png](evidence/77-fixture-training-support-upgraded.png) · [91-large-phone-training.png](evidence/91-large-phone-training.png)

### TR-16

- [ ] **P2 / 기획·정보 설계** — 소유 캐릭터별로 훈련 영향을 비교하는 정보가 없다.
- 개선 방향: 그룹 적용 대상과 효과 목록으로 판단을 돕는다.
- 증거: [06b-mobile-training-settled.png](evidence/06b-mobile-training-settled.png) · [07-mobile-training-support.png](evidence/07-mobile-training-support.png) · [75-fixture-training-staff-upgraded.png](evidence/75-fixture-training-staff-upgraded.png) · [77-fixture-training-support-upgraded.png](evidence/77-fixture-training-support-upgraded.png) · [91-large-phone-training.png](evidence/91-large-phone-training.png)

### TR-17

- [ ] **P2 / 디자인 평가** — 상단 … 버튼은 훈련 상세가 아니라 설정을 연다.
- 개선 방향: 설정 아이콘을 사용하거나 메뉴의 용도를 알린다.
- 증거: [06b-mobile-training-settled.png](evidence/06b-mobile-training-settled.png) · [07-mobile-training-support.png](evidence/07-mobile-training-support.png) · [75-fixture-training-staff-upgraded.png](evidence/75-fixture-training-staff-upgraded.png) · [77-fixture-training-support-upgraded.png](evidence/77-fixture-training-support-upgraded.png) · [91-large-phone-training.png](evidence/91-large-phone-training.png)

### TR-18

- [ ] **P2 / 디자인 평가** — 레벨·효과를 담을 패널은 비어 보이는데 삽화가 대부분의 높이를 차지한다.
- 개선 방향: 데이터와 조작부 높이를 먼저 확보한다.
- 증거: [06b-mobile-training-settled.png](evidence/06b-mobile-training-settled.png) · [07-mobile-training-support.png](evidence/07-mobile-training-support.png) · [75-fixture-training-staff-upgraded.png](evidence/75-fixture-training-staff-upgraded.png) · [77-fixture-training-support-upgraded.png](evidence/77-fixture-training-support-upgraded.png) · [91-large-phone-training.png](evidence/91-large-phone-training.png)

### TR-19

- [ ] **P2 / 디자인 평가** — 강화 구매 문구 ‘함께 훈련’은 영구 강화인지 일회 훈련인지 모호하다.
- 개선 방향: 영구성·효과를 포함한 짧은 행동 문구로 바꾼다.
- 증거: [06b-mobile-training-settled.png](evidence/06b-mobile-training-settled.png) · [07-mobile-training-support.png](evidence/07-mobile-training-support.png) · [75-fixture-training-staff-upgraded.png](evidence/75-fixture-training-staff-upgraded.png) · [77-fixture-training-support-upgraded.png](evidence/77-fixture-training-support-upgraded.png) · [91-large-phone-training.png](evidence/91-large-phone-training.png)

### TR-20

- [ ] **P2 / 기획·정보 설계** — 직원·지원 중 어느 쪽을 우선 강화할지 비교할 근거가 없다.
- 개선 방향: 현재 편성·적용 대상·상승 효과를 나란히 요약한다.
- 증거: [06b-mobile-training-settled.png](evidence/06b-mobile-training-settled.png) · [07-mobile-training-support.png](evidence/07-mobile-training-support.png) · [75-fixture-training-staff-upgraded.png](evidence/75-fixture-training-staff-upgraded.png) · [77-fixture-training-support-upgraded.png](evidence/77-fixture-training-support-upgraded.png) · [91-large-phone-training.png](evidence/91-large-phone-training.png)

<a id="bk"></a>

## 마왕성 이야기책 — 20개

### BK-01

- [ ] **P1 / 재현 현상** — 미발견 책을 눌러도 조건 안내나 반응이 나오지 않는다.
- 개선 방향: 잠금 이유와 다음 행동을 보여준다.
- 증거: [105-locked-story-interaction.png](evidence/105-locked-story-interaction.png)

### BK-02

- [ ] **P1 / 기획·정보 설계** — 0/40 수집 목표만 있고 이야기를 발견하는 규칙이 보이지 않는다.
- 개선 방향: 해금 경로를 시작 화면에 요약한다.
- 증거: [43-mobile-story-archive.png](evidence/43-mobile-story-archive.png) · [86-archive-after-wheel.png](evidence/86-archive-after-wheel.png) · [105-locked-story-interaction.png](evidence/105-locked-story-interaction.png)

### BK-03

- [ ] **P1 / 기획·정보 설계** — 첫 이야기 버튼이 전투 입문 이야기로 연결돼 수집 이야기와 관계가 모호하다.
- 개선 방향: 입문·수집·채용 이야기를 구분한다.
- 증거: [43-mobile-story-archive.png](evidence/43-mobile-story-archive.png) · [86-archive-after-wheel.png](evidence/86-archive-after-wheel.png) · [105-locked-story-interaction.png](evidence/105-locked-story-interaction.png)

### BK-04

- [ ] **P2 / 디자인 평가** — 40권이 같은 표지와 자물쇠로 반복돼 서로 다른 콘텐츠처럼 느껴지지 않는다.
- 개선 방향: 스포일러 없는 주제·장소·실루엣 차이를 준다.
- 증거: [43-mobile-story-archive.png](evidence/43-mobile-story-archive.png) · [86-archive-after-wheel.png](evidence/86-archive-after-wheel.png) · [105-locked-story-interaction.png](evidence/105-locked-story-interaction.png)

### BK-05

- [ ] **P2 / 기획·정보 설계** — 미발견 책은 제목 대신 번호만 보여 무엇을 기대할지 알기 어렵다.
- 개선 방향: 잠금 상태에서도 짧은 티저를 제공한다.
- 증거: [43-mobile-story-archive.png](evidence/43-mobile-story-archive.png) · [86-archive-after-wheel.png](evidence/86-archive-after-wheel.png) · [105-locked-story-interaction.png](evidence/105-locked-story-interaction.png)

### BK-06

- [ ] **P2 / 기획·정보 설계** — 조건을 거의 달성한 책과 먼 미래의 책이 구분되지 않는다.
- 개선 방향: 달성 가능 순서나 조건 진행도를 보여준다.
- 증거: [43-mobile-story-archive.png](evidence/43-mobile-story-archive.png) · [86-archive-after-wheel.png](evidence/86-archive-after-wheel.png) · [105-locked-story-interaction.png](evidence/105-locked-story-interaction.png)

### BK-07

- [ ] **P2 / 기획·정보 설계** — 발견·미발견·아직 읽지 않은 책을 나누는 필터가 없다.
- 개선 방향: 읽을 수 있는 책을 먼저 찾게 한다.
- 증거: [43-mobile-story-archive.png](evidence/43-mobile-story-archive.png) · [86-archive-after-wheel.png](evidence/86-archive-after-wheel.png) · [105-locked-story-interaction.png](evidence/105-locked-story-interaction.png)

### BK-08

- [ ] **P2 / 기획·정보 설계** — 수집 진행도와 열람 진행도를 하나의 0/40으로만 읽게 된다.
- 개선 방향: 발견과 읽음 상태를 구분한다.
- 증거: [43-mobile-story-archive.png](evidence/43-mobile-story-archive.png) · [86-archive-after-wheel.png](evidence/86-archive-after-wheel.png) · [105-locked-story-interaction.png](evidence/105-locked-story-interaction.png)

### BK-09

- [ ] **P2 / 기획·정보 설계** — 기억나는 이야기를 제목·등장인물로 찾을 수 없다.
- 개선 방향: 목록 규모에 맞는 검색·분류를 검토한다.
- 증거: [43-mobile-story-archive.png](evidence/43-mobile-story-archive.png) · [86-archive-after-wheel.png](evidence/86-archive-after-wheel.png) · [105-locked-story-interaction.png](evidence/105-locked-story-interaction.png)

### BK-10

- [ ] **P2 / 디자인 평가** — 화면당 큰 책 여섯 권이라 40권을 탐색하는 스크롤 비용이 크다.
- 개선 방향: 간결한 목록 보기나 챕터 인덱스를 제공한다.
- 증거: [43-mobile-story-archive.png](evidence/43-mobile-story-archive.png) · [86-archive-after-wheel.png](evidence/86-archive-after-wheel.png) · [105-locked-story-interaction.png](evidence/105-locked-story-interaction.png)

### BK-11

- [ ] **P2 / 디자인 평가** — 자물쇠와 리본이 표지 대부분을 가려 각 이야기의 인상이 사라진다.
- 개선 방향: 잠금 표시는 축소하고 내용의 인상을 남긴다.
- 증거: [43-mobile-story-archive.png](evidence/43-mobile-story-archive.png) · [86-archive-after-wheel.png](evidence/86-archive-after-wheel.png) · [105-locked-story-interaction.png](evidence/105-locked-story-interaction.png)

### BK-12

- [ ] **P2 / 기획·정보 설계** — 지금 바로 읽을 수 있는 이야기로 이동하는 버튼이 없다.
- 개선 방향: ‘읽을 수 있는 이야기’로 이동하게 한다.
- 증거: [43-mobile-story-archive.png](evidence/43-mobile-story-archive.png) · [86-archive-after-wheel.png](evidence/86-archive-after-wheel.png) · [105-locked-story-interaction.png](evidence/105-locked-story-interaction.png)

### BK-13

- [ ] **P2 / 기획·정보 설계** — 최근 열람한 이야기·이어서 읽을 지점을 요약하지 않는다.
- 개선 방향: 최근 열람과 중단 지점을 표시한다.
- 증거: [43-mobile-story-archive.png](evidence/43-mobile-story-archive.png) · [86-archive-after-wheel.png](evidence/86-archive-after-wheel.png) · [105-locked-story-interaction.png](evidence/105-locked-story-interaction.png)

### BK-14

- [ ] **P2 / 기획·정보 설계** — 처음 읽을 때의 보상과 재열람 보상 차이가 이 화면에 없다.
- 개선 방향: 보상 여부와 최초 1회 조건을 명확히 한다.
- 증거: [43-mobile-story-archive.png](evidence/43-mobile-story-archive.png) · [86-archive-after-wheel.png](evidence/86-archive-after-wheel.png) · [105-locked-story-interaction.png](evidence/105-locked-story-interaction.png)

### BK-15

- [ ] **P2 / 디자인 평가** — 상단 숫자 재화는 아이콘·단위가 없어 이야기 진행도와 혼동하기 쉽다.
- 개선 방향: 코인과 수집 수치를 다른 정보 묶음으로 나눈다.
- 증거: [43-mobile-story-archive.png](evidence/43-mobile-story-archive.png) · [86-archive-after-wheel.png](evidence/86-archive-after-wheel.png) · [105-locked-story-interaction.png](evidence/105-locked-story-interaction.png)

### BK-16

- [ ] **P2 / 기획·정보 설계** — 책 번호가 어떤 시간 순서·분류를 뜻하는지 알 수 없다.
- 개선 방향: 연대기·챕터·개별 에피소드 구분을 제공한다.
- 증거: [43-mobile-story-archive.png](evidence/43-mobile-story-archive.png) · [86-archive-after-wheel.png](evidence/86-archive-after-wheel.png) · [105-locked-story-interaction.png](evidence/105-locked-story-interaction.png)

### BK-17

- [ ] **P2 / 기획·정보 설계** — 이야기 해금이 전투 기록과 어떻게 연결되는지 보여주지 않는다.
- 개선 방향: 조건과 현재 기록을 연결한다.
- 증거: [43-mobile-story-archive.png](evidence/43-mobile-story-archive.png) · [86-archive-after-wheel.png](evidence/86-archive-after-wheel.png) · [105-locked-story-interaction.png](evidence/105-locked-story-interaction.png)

### BK-18

- [ ] **P2 / 디자인 평가** — 미발견 카드도 장식이 강해 비활성 상태의 실제 클릭 가능성이 모호하다.
- 개선 방향: 눌러 조건을 보는 잠금 카드로 통일한다.
- 증거: [43-mobile-story-archive.png](evidence/43-mobile-story-archive.png) · [86-archive-after-wheel.png](evidence/86-archive-after-wheel.png) · [105-locked-story-interaction.png](evidence/105-locked-story-interaction.png)

### BK-19

- [ ] **P2 / 기획·정보 설계** — 다음 한 권을 얻기 위한 개인 목표가 없다.
- 개선 방향: 가장 가까운 해금 목표를 한 개 제시한다.
- 증거: [43-mobile-story-archive.png](evidence/43-mobile-story-archive.png) · [86-archive-after-wheel.png](evidence/86-archive-after-wheel.png) · [105-locked-story-interaction.png](evidence/105-locked-story-interaction.png)

### BK-20

- [ ] **P2 / 디자인 평가** — 첫 이야기 버튼과 40권 목록이 같은 계층에 놓여 입문 콘텐츠의 위치가 혼란스럽다.
- 개선 방향: 입문 영역을 별도 섹션으로 분리한다.
- 증거: [43-mobile-story-archive.png](evidence/43-mobile-story-archive.png) · [86-archive-after-wheel.png](evidence/86-archive-after-wheel.png) · [105-locked-story-interaction.png](evidence/105-locked-story-interaction.png)

<a id="st"></a>

## 이야기·채용 스토리 뷰어 — 20개

### ST-01

- [ ] **P1 / 디자인 평가** — 화자 이름표가 얇은 장식 안에 눌려 작게 보인다.
- 개선 방향: 이름표의 높이·패딩·글자 기준선을 확보한다.
- 증거: [11-mobile-duty-entry.png](evidence/11-mobile-duty-entry.png) · [13-mobile-first-shift-4.png](evidence/13-mobile-first-shift-4.png) · [44-mobile-prologue.png](evidence/44-mobile-prologue.png) · [68-fixture-recruit-revealed.png](evidence/68-fixture-recruit-revealed.png) · [90-natural-normal-battle-prepare.png](evidence/90-natural-normal-battle-prepare.png)

### ST-02

- [ ] **P1 / 디자인 평가** — 하나의 화자 이름표 아래 여러 인물의 대사가 함께 들어가 화자를 다시 해석해야 한다.
- 개선 방향: 대사별 화자를 분명히 나누거나 다중 화자 표기를 일관되게 한다.
- 증거: [11-mobile-duty-entry.png](evidence/11-mobile-duty-entry.png) · [13-mobile-first-shift-4.png](evidence/13-mobile-first-shift-4.png) · [44-mobile-prologue.png](evidence/44-mobile-prologue.png) · [68-fixture-recruit-revealed.png](evidence/68-fixture-recruit-revealed.png) · [90-natural-normal-battle-prepare.png](evidence/90-natural-normal-battle-prepare.png)

### ST-03

- [ ] **P2 / 디자인 평가** — 대사와 설명 문장의 크기 차이가 커 보조 설명을 놓치기 쉽다.
- 개선 방향: 설명도 읽을 수 있는 최소 글자 크기를 확보한다.
- 증거: [11-mobile-duty-entry.png](evidence/11-mobile-duty-entry.png) · [13-mobile-first-shift-4.png](evidence/13-mobile-first-shift-4.png) · [44-mobile-prologue.png](evidence/44-mobile-prologue.png) · [68-fixture-recruit-revealed.png](evidence/68-fixture-recruit-revealed.png) · [90-natural-normal-battle-prepare.png](evidence/90-natural-normal-battle-prepare.png)

### ST-04

- [ ] **P2 / 디자인 평가** — 페이지 1/4 표시는 작은 흰 글자가 그림 위에 바로 올라간다.
- 개선 방향: 안정된 배경과 충분한 크기를 준다.
- 증거: [11-mobile-duty-entry.png](evidence/11-mobile-duty-entry.png) · [13-mobile-first-shift-4.png](evidence/13-mobile-first-shift-4.png) · [44-mobile-prologue.png](evidence/44-mobile-prologue.png) · [68-fixture-recruit-revealed.png](evidence/68-fixture-recruit-revealed.png) · [90-natural-normal-battle-prepare.png](evidence/90-natural-normal-battle-prepare.png)

### ST-05

- [ ] **P2 / 디자인 평가** — 닫기가 건너뛰기인지 이야기만 닫기인지 맥락마다 다르다.
- 개선 방향: 행동과 다음 목적지를 문구에 반영한다.
- 증거: [11-mobile-duty-entry.png](evidence/11-mobile-duty-entry.png) · [13-mobile-first-shift-4.png](evidence/13-mobile-first-shift-4.png) · [44-mobile-prologue.png](evidence/44-mobile-prologue.png) · [68-fixture-recruit-revealed.png](evidence/68-fixture-recruit-revealed.png) · [90-natural-normal-battle-prepare.png](evidence/90-natural-normal-battle-prepare.png)

### ST-06

- [ ] **P1 / 기획·정보 설계** — 전투 준비·이야기책·채용 결과에서 들어온 이야기가 같은 닫기 문구를 사용한다.
- 개선 방향: 진입 맥락에 따라 ‘전투로/결과로/이야기책으로’를 구분한다.
- 증거: [11-mobile-duty-entry.png](evidence/11-mobile-duty-entry.png) · [13-mobile-first-shift-4.png](evidence/13-mobile-first-shift-4.png) · [44-mobile-prologue.png](evidence/44-mobile-prologue.png) · [68-fixture-recruit-revealed.png](evidence/68-fixture-recruit-revealed.png) · [90-natural-normal-battle-prepare.png](evidence/90-natural-normal-battle-prepare.png)

### ST-07

- [ ] **P1 / 기획·정보 설계** — 채용 결과를 보려던 사용자가 먼저 네 페이지 이야기를 보게 된다.
- 개선 방향: 결과 요약 뒤에 이야기 읽기를 제안한다.
- 증거: [11-mobile-duty-entry.png](evidence/11-mobile-duty-entry.png) · [13-mobile-first-shift-4.png](evidence/13-mobile-first-shift-4.png) · [44-mobile-prologue.png](evidence/44-mobile-prologue.png) · [68-fixture-recruit-revealed.png](evidence/68-fixture-recruit-revealed.png) · [90-natural-normal-battle-prepare.png](evidence/90-natural-normal-battle-prepare.png)

### ST-08

- [ ] **P2 / 기획·정보 설계** — 이야기 도중 획득 캐릭터의 역할·신규 여부가 화면에 연결되지 않는다.
- 개선 방향: 채용 이야기에는 획득 정보를 짧게 유지한다.
- 증거: [11-mobile-duty-entry.png](evidence/11-mobile-duty-entry.png) · [13-mobile-first-shift-4.png](evidence/13-mobile-first-shift-4.png) · [44-mobile-prologue.png](evidence/44-mobile-prologue.png) · [68-fixture-recruit-revealed.png](evidence/68-fixture-recruit-revealed.png) · [90-natural-normal-battle-prepare.png](evidence/90-natural-normal-battle-prepare.png)

### ST-09

- [ ] **P2 / 기획·정보 설계** — 입문 이야기의 전투 시작과 일반 열람의 완료 행동이 시각적으로 같은 계열이다.
- 개선 방향: 학습 시작과 열람 완료를 명확히 구분한다.
- 증거: [11-mobile-duty-entry.png](evidence/11-mobile-duty-entry.png) · [13-mobile-first-shift-4.png](evidence/13-mobile-first-shift-4.png) · [44-mobile-prologue.png](evidence/44-mobile-prologue.png) · [68-fixture-recruit-revealed.png](evidence/68-fixture-recruit-revealed.png) · [90-natural-normal-battle-prepare.png](evidence/90-natural-normal-battle-prepare.png)

### ST-10

- [ ] **P2 / 기획·정보 설계** — 중간에 닫아도 보상·열람·해금 처리가 어떻게 되는지 안내가 없다.
- 개선 방향: 읽음 처리와 최초 보상 조건을 안내한다.
- 증거: [11-mobile-duty-entry.png](evidence/11-mobile-duty-entry.png) · [13-mobile-first-shift-4.png](evidence/13-mobile-first-shift-4.png) · [44-mobile-prologue.png](evidence/44-mobile-prologue.png) · [68-fixture-recruit-revealed.png](evidence/68-fixture-recruit-revealed.png) · [90-natural-normal-battle-prepare.png](evidence/90-natural-normal-battle-prepare.png)

### ST-11

- [ ] **P2 / 디자인 평가** — 첫 페이지의 비활성 이전 버튼이 기능 영역을 계속 차지한다.
- 개선 방향: 필요하면 숨기거나 비활성 이유를 더 명확히 한다.
- 증거: [11-mobile-duty-entry.png](evidence/11-mobile-duty-entry.png) · [13-mobile-first-shift-4.png](evidence/13-mobile-first-shift-4.png) · [44-mobile-prologue.png](evidence/44-mobile-prologue.png) · [68-fixture-recruit-revealed.png](evidence/68-fixture-recruit-revealed.png) · [90-natural-normal-battle-prepare.png](evidence/90-natural-normal-battle-prepare.png)

### ST-12

- [ ] **P2 / 기획·정보 설계** — 전체 페이지의 구성이나 장면으로 바로 이동할 수 없다.
- 개선 방향: 짧은 작품은 유지하되 재열람에는 간단한 장면 선택을 검토한다.
- 증거: [11-mobile-duty-entry.png](evidence/11-mobile-duty-entry.png) · [13-mobile-first-shift-4.png](evidence/13-mobile-first-shift-4.png) · [44-mobile-prologue.png](evidence/44-mobile-prologue.png) · [68-fixture-recruit-revealed.png](evidence/68-fixture-recruit-revealed.png) · [90-natural-normal-battle-prepare.png](evidence/90-natural-normal-battle-prepare.png)

### ST-13

- [ ] **P2 / 기획·정보 설계** — 놓친 대사를 다시 읽는 로그가 없고 페이지를 왕복해야 한다.
- 개선 방향: 대사 기록 또는 이전 대사 접근을 검토한다.
- 증거: [11-mobile-duty-entry.png](evidence/11-mobile-duty-entry.png) · [13-mobile-first-shift-4.png](evidence/13-mobile-first-shift-4.png) · [44-mobile-prologue.png](evidence/44-mobile-prologue.png) · [68-fixture-recruit-revealed.png](evidence/68-fixture-recruit-revealed.png) · [90-natural-normal-battle-prepare.png](evidence/90-natural-normal-battle-prepare.png)

### ST-14

- [ ] **P2 / 기획·정보 설계** — 읽기는 이전·다음 페이지 버튼에 의존하며 한손 읽기나 자동 넘김 같은 편의 선택이 없다.
- 개선 방향: 실제 열람 빈도를 보고 필요한 읽기 편의 기능만 검토한다.
- 증거: [11-mobile-duty-entry.png](evidence/11-mobile-duty-entry.png) · [13-mobile-first-shift-4.png](evidence/13-mobile-first-shift-4.png) · [44-mobile-prologue.png](evidence/44-mobile-prologue.png) · [68-fixture-recruit-revealed.png](evidence/68-fixture-recruit-revealed.png) · [90-natural-normal-battle-prepare.png](evidence/90-natural-normal-battle-prepare.png)

### ST-15

- [ ] **P2 / 디자인 평가** — 모바일 스와이프 지원 여부나 좌우 이동 제스처 안내가 없다.
- 개선 방향: 지원하는 조작만 짧게 알린다.
- 증거: [11-mobile-duty-entry.png](evidence/11-mobile-duty-entry.png) · [13-mobile-first-shift-4.png](evidence/13-mobile-first-shift-4.png) · [44-mobile-prologue.png](evidence/44-mobile-prologue.png) · [68-fixture-recruit-revealed.png](evidence/68-fixture-recruit-revealed.png) · [90-natural-normal-battle-prepare.png](evidence/90-natural-normal-battle-prepare.png)

### ST-16

- [ ] **P2 / 기획·정보 설계** — 키보드 조작 안내가 뷰어에 없다.
- 개선 방향: 실제 지원하는 방향키·확인·닫기 조작을 명시한다.
- 증거: [11-mobile-duty-entry.png](evidence/11-mobile-duty-entry.png) · [13-mobile-first-shift-4.png](evidence/13-mobile-first-shift-4.png) · [44-mobile-prologue.png](evidence/44-mobile-prologue.png) · [68-fixture-recruit-revealed.png](evidence/68-fixture-recruit-revealed.png) · [90-natural-normal-battle-prepare.png](evidence/90-natural-normal-battle-prepare.png)

### ST-17

- [ ] **P2 / 디자인 평가** — 닫기·이전·다음 버튼의 모양이 일반 화면의 X·화살표와 다르다.
- 개선 방향: 앱 전체의 닫기·이동 버튼 체계를 공유한다.
- 증거: [11-mobile-duty-entry.png](evidence/11-mobile-duty-entry.png) · [13-mobile-first-shift-4.png](evidence/13-mobile-first-shift-4.png) · [44-mobile-prologue.png](evidence/44-mobile-prologue.png) · [68-fixture-recruit-revealed.png](evidence/68-fixture-recruit-revealed.png) · [90-natural-normal-battle-prepare.png](evidence/90-natural-normal-battle-prepare.png)

### ST-18

- [ ] **P2 / 디자인 평가** — 대사 길이에 따라 등장인물과 글의 시각적 무게가 달라지지만 읽기 영역은 고정적이다.
- 개선 방향: 문장 길이에 맞는 안전한 대사 패널을 사용한다.
- 증거: [11-mobile-duty-entry.png](evidence/11-mobile-duty-entry.png) · [13-mobile-first-shift-4.png](evidence/13-mobile-first-shift-4.png) · [44-mobile-prologue.png](evidence/44-mobile-prologue.png) · [68-fixture-recruit-revealed.png](evidence/68-fixture-recruit-revealed.png) · [90-natural-normal-battle-prepare.png](evidence/90-natural-normal-battle-prepare.png)

### ST-19

- [ ] **P2 / 기획·정보 설계** — 중단 지점이 저장됐는지 열람 중에는 알 수 없다.
- 개선 방향: 이어 읽기 지원 범위를 명시한다.
- 증거: [11-mobile-duty-entry.png](evidence/11-mobile-duty-entry.png) · [13-mobile-first-shift-4.png](evidence/13-mobile-first-shift-4.png) · [44-mobile-prologue.png](evidence/44-mobile-prologue.png) · [68-fixture-recruit-revealed.png](evidence/68-fixture-recruit-revealed.png) · [90-natural-normal-battle-prepare.png](evidence/90-natural-normal-battle-prepare.png)

### ST-20

- [ ] **P2 / 디자인 평가** — 직원 이름·대사 화자·이야기 제목이 서로 다른 곳에 흩어져 맥락을 복원해야 한다.
- 개선 방향: 제목·화자·획득 맥락의 정보 위계를 정한다.
- 증거: [11-mobile-duty-entry.png](evidence/11-mobile-duty-entry.png) · [13-mobile-first-shift-4.png](evidence/13-mobile-first-shift-4.png) · [44-mobile-prologue.png](evidence/44-mobile-prologue.png) · [68-fixture-recruit-revealed.png](evidence/68-fixture-recruit-revealed.png) · [90-natural-normal-battle-prepare.png](evidence/90-natural-normal-battle-prepare.png)

<a id="tu"></a>

## 첫 당직 튜토리얼 — 20개

### TU-01

- [ ] **P0 후보·우선 재검증 / 추가 검증 필요** — 합성권 실습에서 터치로는 선택만 바뀌며 진행하지 않았고 같은 좌표의 마우스 경로는 성공했다.
- 개선 방향: 터치·마우스 이벤트 경로를 비교하고 실제 모바일에서도 우선 재검증한다. 원인은 미확정이다.
- 증거: [64-mobile-battle-items.png](evidence/64-mobile-battle-items.png) · [70-mobile-grade-item-first-selected.png](evidence/70-mobile-grade-item-first-selected.png) · [71-mobile-grade-item-second.png](evidence/71-mobile-grade-item-second.png) · [73-mobile-item-mouse-path.png](evidence/73-mobile-item-mouse-path.png)

### TU-02

- [ ] **P1 / 디자인 평가** — 긴 안내문은 스크롤 아래로 숨는데 계속하기가 먼저 눈에 들어온다.
- 개선 방향: 한 단계의 핵심 지시를 스크롤 없이 읽게 한다.
- 증거: [14-mobile-first-battle.png](evidence/14-mobile-first-battle.png) · [17-mobile-five-summons.png](evidence/17-mobile-five-summons.png) · [24-mobile-tutorial-failure-board.png](evidence/24-mobile-tutorial-failure-board.png) · [26-mobile-merge-failure-feedback.png](evidence/26-mobile-merge-failure-feedback.png) · [56-mobile-selected-high-rank.png](evidence/56-mobile-selected-high-rank.png) · [64-mobile-battle-items.png](evidence/64-mobile-battle-items.png) · [70-mobile-grade-item-first-selected.png](evidence/70-mobile-grade-item-first-selected.png) · [71-mobile-grade-item-second.png](evidence/71-mobile-grade-item-second.png) · [73-mobile-item-mouse-path.png](evidence/73-mobile-item-mouse-path.png) · [83-mobile-stage9.png](evidence/83-mobile-stage9.png)

### TU-03

- [ ] **P1 / 재현 현상** — 대사창의 화자 이름이 상단 황색 장식 경계와 겹친다.
- 개선 방향: 화자와 본문의 독립된 높이·패딩을 확보한다.
- 증거: [14-mobile-first-battle.png](evidence/14-mobile-first-battle.png) · [17-mobile-five-summons.png](evidence/17-mobile-five-summons.png) · [24-mobile-tutorial-failure-board.png](evidence/24-mobile-tutorial-failure-board.png) · [26-mobile-merge-failure-feedback.png](evidence/26-mobile-merge-failure-feedback.png) · [56-mobile-selected-high-rank.png](evidence/56-mobile-selected-high-rank.png) · [64-mobile-battle-items.png](evidence/64-mobile-battle-items.png) · [70-mobile-grade-item-first-selected.png](evidence/70-mobile-grade-item-first-selected.png) · [71-mobile-grade-item-second.png](evidence/71-mobile-grade-item-second.png) · [73-mobile-item-mouse-path.png](evidence/73-mobile-item-mouse-path.png) · [83-mobile-stage9.png](evidence/83-mobile-stage9.png)

### TU-04

- [ ] **P1 / 디자인 평가** — 안내 캐릭터가 보드와 지원 영역 일부를 덮는다.
- 개선 방향: 실습 대상과 상태 정보의 안전 영역을 침범하지 않게 배치한다.
- 증거: [14-mobile-first-battle.png](evidence/14-mobile-first-battle.png) · [17-mobile-five-summons.png](evidence/17-mobile-five-summons.png) · [24-mobile-tutorial-failure-board.png](evidence/24-mobile-tutorial-failure-board.png) · [26-mobile-merge-failure-feedback.png](evidence/26-mobile-merge-failure-feedback.png) · [56-mobile-selected-high-rank.png](evidence/56-mobile-selected-high-rank.png) · [64-mobile-battle-items.png](evidence/64-mobile-battle-items.png) · [70-mobile-grade-item-first-selected.png](evidence/70-mobile-grade-item-first-selected.png) · [71-mobile-grade-item-second.png](evidence/71-mobile-grade-item-second.png) · [73-mobile-item-mouse-path.png](evidence/73-mobile-item-mouse-path.png) · [83-mobile-stage9.png](evidence/83-mobile-stage9.png)

### TU-05

- [ ] **P1 / 재현 현상** — 상단 연수 지시문이 우측 화살표 장식 아래에서 잘린다.
- 개선 방향: 목표 문장을 우선 배치하고 장식 폭을 줄인다.
- 증거: [14-mobile-first-battle.png](evidence/14-mobile-first-battle.png) · [17-mobile-five-summons.png](evidence/17-mobile-five-summons.png) · [24-mobile-tutorial-failure-board.png](evidence/24-mobile-tutorial-failure-board.png) · [26-mobile-merge-failure-feedback.png](evidence/26-mobile-merge-failure-feedback.png) · [56-mobile-selected-high-rank.png](evidence/56-mobile-selected-high-rank.png) · [64-mobile-battle-items.png](evidence/64-mobile-battle-items.png) · [70-mobile-grade-item-first-selected.png](evidence/70-mobile-grade-item-first-selected.png) · [71-mobile-grade-item-second.png](evidence/71-mobile-grade-item-second.png) · [73-mobile-item-mouse-path.png](evidence/73-mobile-item-mouse-path.png) · [83-mobile-stage9.png](evidence/83-mobile-stage9.png)

### TU-06

- [ ] **P1 / 디자인 평가** — 실습 대상의 1·2 번호가 작고 초상·별과 겹친다.
- 개선 방향: 대상 셀 전체에 눈에 띄는 순서 강조를 준다.
- 증거: [14-mobile-first-battle.png](evidence/14-mobile-first-battle.png) · [17-mobile-five-summons.png](evidence/17-mobile-five-summons.png) · [24-mobile-tutorial-failure-board.png](evidence/24-mobile-tutorial-failure-board.png) · [26-mobile-merge-failure-feedback.png](evidence/26-mobile-merge-failure-feedback.png) · [56-mobile-selected-high-rank.png](evidence/56-mobile-selected-high-rank.png) · [64-mobile-battle-items.png](evidence/64-mobile-battle-items.png) · [70-mobile-grade-item-first-selected.png](evidence/70-mobile-grade-item-first-selected.png) · [71-mobile-grade-item-second.png](evidence/71-mobile-grade-item-second.png) · [73-mobile-item-mouse-path.png](evidence/73-mobile-item-mouse-path.png) · [83-mobile-stage9.png](evidence/83-mobile-stage9.png)

### TU-07

- [ ] **P1 / 디자인 평가** — 첫 번째 선택 후 두 번째 대상 안내가 약해 선택 변경과 합성을 구분하기 어렵다.
- 개선 방향: 선택·대상·실행 가능 상태를 구별한다.
- 증거: [14-mobile-first-battle.png](evidence/14-mobile-first-battle.png) · [17-mobile-five-summons.png](evidence/17-mobile-five-summons.png) · [24-mobile-tutorial-failure-board.png](evidence/24-mobile-tutorial-failure-board.png) · [26-mobile-merge-failure-feedback.png](evidence/26-mobile-merge-failure-feedback.png) · [56-mobile-selected-high-rank.png](evidence/56-mobile-selected-high-rank.png) · [64-mobile-battle-items.png](evidence/64-mobile-battle-items.png) · [70-mobile-grade-item-first-selected.png](evidence/70-mobile-grade-item-first-selected.png) · [71-mobile-grade-item-second.png](evidence/71-mobile-grade-item-second.png) · [73-mobile-item-mouse-path.png](evidence/73-mobile-item-mouse-path.png) · [83-mobile-stage9.png](evidence/83-mobile-stage9.png)

### TU-08

- [ ] **P2 / 기획·정보 설계** — 강제 실패 실습과 실전의 확률 규칙을 비교하는 설명이 한눈에 들어오지 않는다.
- 개선 방향: ‘연습 결과/실전 확률’의 차이를 분리한다.
- 증거: [14-mobile-first-battle.png](evidence/14-mobile-first-battle.png) · [17-mobile-five-summons.png](evidence/17-mobile-five-summons.png) · [24-mobile-tutorial-failure-board.png](evidence/24-mobile-tutorial-failure-board.png) · [26-mobile-merge-failure-feedback.png](evidence/26-mobile-merge-failure-feedback.png) · [56-mobile-selected-high-rank.png](evidence/56-mobile-selected-high-rank.png) · [64-mobile-battle-items.png](evidence/64-mobile-battle-items.png) · [70-mobile-grade-item-first-selected.png](evidence/70-mobile-grade-item-first-selected.png) · [71-mobile-grade-item-second.png](evidence/71-mobile-grade-item-second.png) · [73-mobile-item-mouse-path.png](evidence/73-mobile-item-mouse-path.png) · [83-mobile-stage9.png](evidence/83-mobile-stage9.png)

### TU-09

- [ ] **P1 / 기획·정보 설계** — 합성 실패 시 SP 일부 환급이라는 설명만으로 실제 손실을 계산하기 어렵다.
- 개선 방향: 소멸 대상·환급액·순손실을 결과에 요약한다.
- 증거: [14-mobile-first-battle.png](evidence/14-mobile-first-battle.png) · [17-mobile-five-summons.png](evidence/17-mobile-five-summons.png) · [24-mobile-tutorial-failure-board.png](evidence/24-mobile-tutorial-failure-board.png) · [26-mobile-merge-failure-feedback.png](evidence/26-mobile-merge-failure-feedback.png) · [56-mobile-selected-high-rank.png](evidence/56-mobile-selected-high-rank.png) · [64-mobile-battle-items.png](evidence/64-mobile-battle-items.png) · [70-mobile-grade-item-first-selected.png](evidence/70-mobile-grade-item-first-selected.png) · [71-mobile-grade-item-second.png](evidence/71-mobile-grade-item-second.png) · [73-mobile-item-mouse-path.png](evidence/73-mobile-item-mouse-path.png) · [83-mobile-stage9.png](evidence/83-mobile-stage9.png)

### TU-10

- [ ] **P2 / 디자인 평가** — 합성 전후 보드의 차이를 기억해서 비교해야 한다.
- 개선 방향: 실습 직전·직후 변경 셀을 강조한다.
- 증거: [14-mobile-first-battle.png](evidence/14-mobile-first-battle.png) · [17-mobile-five-summons.png](evidence/17-mobile-five-summons.png) · [24-mobile-tutorial-failure-board.png](evidence/24-mobile-tutorial-failure-board.png) · [26-mobile-merge-failure-feedback.png](evidence/26-mobile-merge-failure-feedback.png) · [56-mobile-selected-high-rank.png](evidence/56-mobile-selected-high-rank.png) · [64-mobile-battle-items.png](evidence/64-mobile-battle-items.png) · [70-mobile-grade-item-first-selected.png](evidence/70-mobile-grade-item-first-selected.png) · [71-mobile-grade-item-second.png](evidence/71-mobile-grade-item-second.png) · [73-mobile-item-mouse-path.png](evidence/73-mobile-item-mouse-path.png) · [83-mobile-stage9.png](evidence/83-mobile-stage9.png)

### TU-11

- [ ] **P2 / 기획·정보 설계** — 결과 확인 뒤 설명으로 넘어가는 시점이 자동이라 사용자의 확인 속도와 다를 수 있다.
- 개선 방향: 결과를 본 뒤 직접 다음 설명으로 넘기는 옵션을 검토한다.
- 증거: [14-mobile-first-battle.png](evidence/14-mobile-first-battle.png) · [17-mobile-five-summons.png](evidence/17-mobile-five-summons.png) · [24-mobile-tutorial-failure-board.png](evidence/24-mobile-tutorial-failure-board.png) · [26-mobile-merge-failure-feedback.png](evidence/26-mobile-merge-failure-feedback.png) · [56-mobile-selected-high-rank.png](evidence/56-mobile-selected-high-rank.png) · [64-mobile-battle-items.png](evidence/64-mobile-battle-items.png) · [70-mobile-grade-item-first-selected.png](evidence/70-mobile-grade-item-first-selected.png) · [71-mobile-grade-item-second.png](evidence/71-mobile-grade-item-second.png) · [73-mobile-item-mouse-path.png](evidence/73-mobile-item-mouse-path.png) · [83-mobile-stage9.png](evidence/83-mobile-stage9.png)

### TU-12

- [ ] **P1 / 기획·정보 설계** — 첫 플레이가 10웨이브와 여러 모달로 이어지지만 짧게 배우기·단계 선택이 없다.
- 개선 방향: 핵심 입문과 추가 학습의 길이를 분리한다.
- 증거: [14-mobile-first-battle.png](evidence/14-mobile-first-battle.png) · [17-mobile-five-summons.png](evidence/17-mobile-five-summons.png) · [24-mobile-tutorial-failure-board.png](evidence/24-mobile-tutorial-failure-board.png) · [26-mobile-merge-failure-feedback.png](evidence/26-mobile-merge-failure-feedback.png) · [56-mobile-selected-high-rank.png](evidence/56-mobile-selected-high-rank.png) · [64-mobile-battle-items.png](evidence/64-mobile-battle-items.png) · [70-mobile-grade-item-first-selected.png](evidence/70-mobile-grade-item-first-selected.png) · [71-mobile-grade-item-second.png](evidence/71-mobile-grade-item-second.png) · [73-mobile-item-mouse-path.png](evidence/73-mobile-item-mouse-path.png) · [83-mobile-stage9.png](evidence/83-mobile-stage9.png)

### TU-13

- [ ] **P2 / 기획·정보 설계** — 중간에 나갔다 다시 올 때 어느 연수까지 배웠는지 요약이 없다.
- 개선 방향: 재개 시 단계·목표·현재 상태를 보여준다.
- 증거: [14-mobile-first-battle.png](evidence/14-mobile-first-battle.png) · [17-mobile-five-summons.png](evidence/17-mobile-five-summons.png) · [24-mobile-tutorial-failure-board.png](evidence/24-mobile-tutorial-failure-board.png) · [26-mobile-merge-failure-feedback.png](evidence/26-mobile-merge-failure-feedback.png) · [56-mobile-selected-high-rank.png](evidence/56-mobile-selected-high-rank.png) · [64-mobile-battle-items.png](evidence/64-mobile-battle-items.png) · [70-mobile-grade-item-first-selected.png](evidence/70-mobile-grade-item-first-selected.png) · [71-mobile-grade-item-second.png](evidence/71-mobile-grade-item-second.png) · [73-mobile-item-mouse-path.png](evidence/73-mobile-item-mouse-path.png) · [83-mobile-stage9.png](evidence/83-mobile-stage9.png)

### TU-14

- [ ] **P1 / 기획·정보 설계** — 장비 강화 실습에서 실제로 얼마나 강해졌는지 숫자 비교가 없다.
- 개선 방향: 실습의 효과를 전후 수치와 연결한다.
- 증거: [14-mobile-first-battle.png](evidence/14-mobile-first-battle.png) · [17-mobile-five-summons.png](evidence/17-mobile-five-summons.png) · [24-mobile-tutorial-failure-board.png](evidence/24-mobile-tutorial-failure-board.png) · [26-mobile-merge-failure-feedback.png](evidence/26-mobile-merge-failure-feedback.png) · [56-mobile-selected-high-rank.png](evidence/56-mobile-selected-high-rank.png) · [64-mobile-battle-items.png](evidence/64-mobile-battle-items.png) · [70-mobile-grade-item-first-selected.png](evidence/70-mobile-grade-item-first-selected.png) · [71-mobile-grade-item-second.png](evidence/71-mobile-grade-item-second.png) · [73-mobile-item-mouse-path.png](evidence/73-mobile-item-mouse-path.png) · [83-mobile-stage9.png](evidence/83-mobile-stage9.png)

### TU-15

- [ ] **P2 / 기획·정보 설계** — SP 사용을 배우지만 로비 코인과의 차이를 짧게 대비하는 정보가 약하다.
- 개선 방향: 전투 자원과 영구 재화를 분명히 구분한다.
- 증거: [14-mobile-first-battle.png](evidence/14-mobile-first-battle.png) · [17-mobile-five-summons.png](evidence/17-mobile-five-summons.png) · [24-mobile-tutorial-failure-board.png](evidence/24-mobile-tutorial-failure-board.png) · [26-mobile-merge-failure-feedback.png](evidence/26-mobile-merge-failure-feedback.png) · [56-mobile-selected-high-rank.png](evidence/56-mobile-selected-high-rank.png) · [64-mobile-battle-items.png](evidence/64-mobile-battle-items.png) · [70-mobile-grade-item-first-selected.png](evidence/70-mobile-grade-item-first-selected.png) · [71-mobile-grade-item-second.png](evidence/71-mobile-grade-item-second.png) · [73-mobile-item-mouse-path.png](evidence/73-mobile-item-mouse-path.png) · [83-mobile-stage9.png](evidence/83-mobile-stage9.png)

### TU-16

- [ ] **P2 / 기획·정보 설계** — 스킬 설명과 실제 상태 UI의 연결이 약해 이름·효과·재사용 조건을 한 번에 읽기 어렵다.
- 개선 방향: 선택 직원의 스킬 정보를 버튼 가까이 유지한다.
- 증거: [14-mobile-first-battle.png](evidence/14-mobile-first-battle.png) · [17-mobile-five-summons.png](evidence/17-mobile-five-summons.png) · [24-mobile-tutorial-failure-board.png](evidence/24-mobile-tutorial-failure-board.png) · [26-mobile-merge-failure-feedback.png](evidence/26-mobile-merge-failure-feedback.png) · [56-mobile-selected-high-rank.png](evidence/56-mobile-selected-high-rank.png) · [64-mobile-battle-items.png](evidence/64-mobile-battle-items.png) · [70-mobile-grade-item-first-selected.png](evidence/70-mobile-grade-item-first-selected.png) · [71-mobile-grade-item-second.png](evidence/71-mobile-grade-item-second.png) · [73-mobile-item-mouse-path.png](evidence/73-mobile-item-mouse-path.png) · [83-mobile-stage9.png](evidence/83-mobile-stage9.png)

### TU-17

- [ ] **P2 / 기획·정보 설계** — 연수 내내 지원 미편성 문구가 남지만 지원 사용의 맛보기는 없다.
- 개선 방향: 지원이 중요한 시스템이라면 짧게 역할을 보여준다.
- 증거: [14-mobile-first-battle.png](evidence/14-mobile-first-battle.png) · [17-mobile-five-summons.png](evidence/17-mobile-five-summons.png) · [24-mobile-tutorial-failure-board.png](evidence/24-mobile-tutorial-failure-board.png) · [26-mobile-merge-failure-feedback.png](evidence/26-mobile-merge-failure-feedback.png) · [56-mobile-selected-high-rank.png](evidence/56-mobile-selected-high-rank.png) · [64-mobile-battle-items.png](evidence/64-mobile-battle-items.png) · [70-mobile-grade-item-first-selected.png](evidence/70-mobile-grade-item-first-selected.png) · [71-mobile-grade-item-second.png](evidence/71-mobile-grade-item-second.png) · [73-mobile-item-mouse-path.png](evidence/73-mobile-item-mouse-path.png) · [83-mobile-stage9.png](evidence/83-mobile-stage9.png)

### TU-18

- [ ] **P1 / 디자인 평가** — 현재 단계에서 사용할 수 없는 장비·아이템·버리기도 강한 버튼으로 계속 보인다.
- 개선 방향: 허용 행동을 강조하고 나머지는 사유와 함께 낮춘다.
- 증거: [14-mobile-first-battle.png](evidence/14-mobile-first-battle.png) · [17-mobile-five-summons.png](evidence/17-mobile-five-summons.png) · [24-mobile-tutorial-failure-board.png](evidence/24-mobile-tutorial-failure-board.png) · [26-mobile-merge-failure-feedback.png](evidence/26-mobile-merge-failure-feedback.png) · [56-mobile-selected-high-rank.png](evidence/56-mobile-selected-high-rank.png) · [64-mobile-battle-items.png](evidence/64-mobile-battle-items.png) · [70-mobile-grade-item-first-selected.png](evidence/70-mobile-grade-item-first-selected.png) · [71-mobile-grade-item-second.png](evidence/71-mobile-grade-item-second.png) · [73-mobile-item-mouse-path.png](evidence/73-mobile-item-mouse-path.png) · [83-mobile-stage9.png](evidence/83-mobile-stage9.png)

### TU-19

- [ ] **P2 / 디자인 평가** — 연수 진행도와 실제 웨이브가 동시에 표시돼 학습 단계의 의미를 해석해야 한다.
- 개선 방향: ‘연수 단계/전투 웨이브’의 용어와 진행도를 구분한다.
- 증거: [14-mobile-first-battle.png](evidence/14-mobile-first-battle.png) · [17-mobile-five-summons.png](evidence/17-mobile-five-summons.png) · [24-mobile-tutorial-failure-board.png](evidence/24-mobile-tutorial-failure-board.png) · [26-mobile-merge-failure-feedback.png](evidence/26-mobile-merge-failure-feedback.png) · [56-mobile-selected-high-rank.png](evidence/56-mobile-selected-high-rank.png) · [64-mobile-battle-items.png](evidence/64-mobile-battle-items.png) · [70-mobile-grade-item-first-selected.png](evidence/70-mobile-grade-item-first-selected.png) · [71-mobile-grade-item-second.png](evidence/71-mobile-grade-item-second.png) · [73-mobile-item-mouse-path.png](evidence/73-mobile-item-mouse-path.png) · [83-mobile-stage9.png](evidence/83-mobile-stage9.png)

### TU-20

- [ ] **P2 / 기획·정보 설계** — 연수 완료 때 배운 조작·정식 당직과의 차이를 요약하지 않는다.
- 개선 방향: 실전 진입 전 핵심 조작과 달라지는 조건을 정리한다.
- 증거: [14-mobile-first-battle.png](evidence/14-mobile-first-battle.png) · [17-mobile-five-summons.png](evidence/17-mobile-five-summons.png) · [24-mobile-tutorial-failure-board.png](evidence/24-mobile-tutorial-failure-board.png) · [26-mobile-merge-failure-feedback.png](evidence/26-mobile-merge-failure-feedback.png) · [56-mobile-selected-high-rank.png](evidence/56-mobile-selected-high-rank.png) · [64-mobile-battle-items.png](evidence/64-mobile-battle-items.png) · [70-mobile-grade-item-first-selected.png](evidence/70-mobile-grade-item-first-selected.png) · [71-mobile-grade-item-second.png](evidence/71-mobile-grade-item-second.png) · [73-mobile-item-mouse-path.png](evidence/73-mobile-item-mouse-path.png) · [83-mobile-stage9.png](evidence/83-mobile-stage9.png)

<a id="ba"></a>

## 전투 보드·HUD — 20개

### BA-01

- [ ] **P1 / 재현 현상** — SP가 1229처럼 네 자리가 되면 SP 단위가 다음 줄로 내려가 장비 버튼 위에 겹친다.
- 개선 방향: 카운터를 줄바꿈 없는 숫자·단위 컨테이너로 구성한다.
- 증거: [84-mobile-final-training-battle.png](evidence/84-mobile-final-training-battle.png)

### BA-02

- [ ] **P1 / 디자인 평가** — 경로 하단·왼쪽의 작은 적과 효과가 화면 가장자리에서 겹친다.
- 개선 방향: 경로·적·효과의 안전 영역과 레이어를 정한다.
- 증거: [16-mobile-tutorial-step.png](evidence/16-mobile-tutorial-step.png) · [49-mobile-boss-outcome.png](evidence/49-mobile-boss-outcome.png) · [56-mobile-selected-high-rank.png](evidence/56-mobile-selected-high-rank.png) · [84-mobile-final-training-battle.png](evidence/84-mobile-final-training-battle.png) · [92-natural-duty-entry-after-story.png](evidence/92-natural-duty-entry-after-story.png) · [100-natural-resumed-run.png](evidence/100-natural-resumed-run.png)

### BA-03

- [ ] **P1 / 디자인 평가** — +SP 글자와 공격선이 같은 경로에 몰려 실제 적을 읽기 어렵다.
- 개선 방향: 재화 피드백의 위치·빈도·크기를 분리한다.
- 증거: [16-mobile-tutorial-step.png](evidence/16-mobile-tutorial-step.png) · [49-mobile-boss-outcome.png](evidence/49-mobile-boss-outcome.png) · [56-mobile-selected-high-rank.png](evidence/56-mobile-selected-high-rank.png) · [84-mobile-final-training-battle.png](evidence/84-mobile-final-training-battle.png) · [92-natural-duty-entry-after-story.png](evidence/92-natural-duty-entry-after-story.png) · [100-natural-resumed-run.png](evidence/100-natural-resumed-run.png)

### BA-04

- [ ] **P1 / 디자인 평가** — 직원 초상과 별 표시는 작은데 주변 장식의 대비가 더 높다.
- 개선 방향: 실제 전투 개체의 실루엣과 상태를 우선한다.
- 증거: [16-mobile-tutorial-step.png](evidence/16-mobile-tutorial-step.png) · [49-mobile-boss-outcome.png](evidence/49-mobile-boss-outcome.png) · [56-mobile-selected-high-rank.png](evidence/56-mobile-selected-high-rank.png) · [84-mobile-final-training-battle.png](evidence/84-mobile-final-training-battle.png) · [92-natural-duty-entry-after-story.png](evidence/92-natural-duty-entry-after-story.png) · [100-natural-resumed-run.png](evidence/100-natural-resumed-run.png)

### BA-05

- [ ] **P2 / 디자인 평가** — 선택 테두리가 금색 셀 테두리와 비슷해 선택 대상을 놓치기 쉽다.
- 개선 방향: 고유한 선택 색·면·외곽선을 사용한다.
- 증거: [16-mobile-tutorial-step.png](evidence/16-mobile-tutorial-step.png) · [49-mobile-boss-outcome.png](evidence/49-mobile-boss-outcome.png) · [56-mobile-selected-high-rank.png](evidence/56-mobile-selected-high-rank.png) · [84-mobile-final-training-battle.png](evidence/84-mobile-final-training-battle.png) · [92-natural-duty-entry-after-story.png](evidence/92-natural-duty-entry-after-story.png) · [100-natural-resumed-run.png](evidence/100-natural-resumed-run.png)

### BA-06

- [ ] **P1 / 기획·정보 설계** — 합성 전 성공률·실패 손실을 읽을 고정 정보 영역이 약하다.
- 개선 방향: 터치에서도 실행 전에 조건과 위험을 확인하게 한다.
- 증거: [16-mobile-tutorial-step.png](evidence/16-mobile-tutorial-step.png) · [49-mobile-boss-outcome.png](evidence/49-mobile-boss-outcome.png) · [56-mobile-selected-high-rank.png](evidence/56-mobile-selected-high-rank.png) · [84-mobile-final-training-battle.png](evidence/84-mobile-final-training-battle.png) · [92-natural-duty-entry-after-story.png](evidence/92-natural-duty-entry-after-story.png) · [100-natural-resumed-run.png](evidence/100-natural-resumed-run.png)

### BA-07

- [ ] **P2 / 기획·정보 설계** — 빈 자리와 배치 위치의 전술적 의미가 UI에서 설명되지 않는다.
- 개선 방향: 실제 존재하는 범위·우선순위·배치 규칙을 시각화한다.
- 증거: [16-mobile-tutorial-step.png](evidence/16-mobile-tutorial-step.png) · [49-mobile-boss-outcome.png](evidence/49-mobile-boss-outcome.png) · [56-mobile-selected-high-rank.png](evidence/56-mobile-selected-high-rank.png) · [84-mobile-final-training-battle.png](evidence/84-mobile-final-training-battle.png) · [92-natural-duty-entry-after-story.png](evidence/92-natural-duty-entry-after-story.png) · [100-natural-resumed-run.png](evidence/100-natural-resumed-run.png)

### BA-08

- [ ] **P2 / 기획·정보 설계** — 적 역할과 특수 능력을 전투 중 빠르게 확인할 진입점이 보이지 않는다.
- 개선 방향: 적 정보나 짧은 상태 설명을 제공한다.
- 증거: [16-mobile-tutorial-step.png](evidence/16-mobile-tutorial-step.png) · [49-mobile-boss-outcome.png](evidence/49-mobile-boss-outcome.png) · [56-mobile-selected-high-rank.png](evidence/56-mobile-selected-high-rank.png) · [84-mobile-final-training-battle.png](evidence/84-mobile-final-training-battle.png) · [92-natural-duty-entry-after-story.png](evidence/92-natural-duty-entry-after-story.png) · [100-natural-resumed-run.png](evidence/100-natural-resumed-run.png)

### BA-09

- [ ] **P2 / 기획·정보 설계** — 일반 웨이브에서 남은 적·출현 진행도를 알기 어렵다.
- 개선 방향: 이번 웨이브의 남은 위협을 요약한다.
- 증거: [16-mobile-tutorial-step.png](evidence/16-mobile-tutorial-step.png) · [49-mobile-boss-outcome.png](evidence/49-mobile-boss-outcome.png) · [56-mobile-selected-high-rank.png](evidence/56-mobile-selected-high-rank.png) · [84-mobile-final-training-battle.png](evidence/84-mobile-final-training-battle.png) · [92-natural-duty-entry-after-story.png](evidence/92-natural-duty-entry-after-story.png) · [100-natural-resumed-run.png](evidence/100-natural-resumed-run.png)

### BA-10

- [ ] **P1 / 디자인 평가** — 지원 미편성 상태에서도 큰 시계 도형이 남아 대기 중인 기능처럼 보인다.
- 개선 방향: 미편성·대기·발동 상태를 구분한다.
- 증거: [16-mobile-tutorial-step.png](evidence/16-mobile-tutorial-step.png) · [49-mobile-boss-outcome.png](evidence/49-mobile-boss-outcome.png) · [56-mobile-selected-high-rank.png](evidence/56-mobile-selected-high-rank.png) · [84-mobile-final-training-battle.png](evidence/84-mobile-final-training-battle.png) · [92-natural-duty-entry-after-story.png](evidence/92-natural-duty-entry-after-story.png) · [100-natural-resumed-run.png](evidence/100-natural-resumed-run.png)

### BA-11

- [ ] **P1 / 기획·정보 설계** — 지원 없이 실전에 들어왔음을 준비 단계에서 충분히 알려주지 않는다.
- 개선 방향: 빈 지원 슬롯과 편성 경로를 준비 중 안내한다.
- 증거: [16-mobile-tutorial-step.png](evidence/16-mobile-tutorial-step.png) · [49-mobile-boss-outcome.png](evidence/49-mobile-boss-outcome.png) · [56-mobile-selected-high-rank.png](evidence/56-mobile-selected-high-rank.png) · [84-mobile-final-training-battle.png](evidence/84-mobile-final-training-battle.png) · [92-natural-duty-entry-after-story.png](evidence/92-natural-duty-entry-after-story.png) · [100-natural-resumed-run.png](evidence/100-natural-resumed-run.png)

### BA-12

- [ ] **P2 / 디자인 평가** — 배속은 ×1 같은 숫자만 보여 누르면 전환된다는 안내가 약하다.
- 개선 방향: 전환 행동과 현재 배속을 함께 알린다.
- 증거: [16-mobile-tutorial-step.png](evidence/16-mobile-tutorial-step.png) · [49-mobile-boss-outcome.png](evidence/49-mobile-boss-outcome.png) · [56-mobile-selected-high-rank.png](evidence/56-mobile-selected-high-rank.png) · [84-mobile-final-training-battle.png](evidence/84-mobile-final-training-battle.png) · [92-natural-duty-entry-after-story.png](evidence/92-natural-duty-entry-after-story.png) · [100-natural-resumed-run.png](evidence/100-natural-resumed-run.png)

### BA-13

- [ ] **P2 / 디자인 평가** — 뒤로와 일시정지 버튼이 같은 휴식 모달을 열어 두 행동의 차이가 없다.
- 개선 방향: 기능이 같다면 의미·아이콘을 정리한다.
- 증거: [16-mobile-tutorial-step.png](evidence/16-mobile-tutorial-step.png) · [49-mobile-boss-outcome.png](evidence/49-mobile-boss-outcome.png) · [56-mobile-selected-high-rank.png](evidence/56-mobile-selected-high-rank.png) · [84-mobile-final-training-battle.png](evidence/84-mobile-final-training-battle.png) · [92-natural-duty-entry-after-story.png](evidence/92-natural-duty-entry-after-story.png) · [100-natural-resumed-run.png](evidence/100-natural-resumed-run.png)

### BA-14

- [ ] **P2 / 기획·정보 설계** — 군단장은 HP 백분율이 보이지만 능력·위험 행동의 예고가 약하다.
- 개선 방향: 다음 군단장 이름뿐 아니라 대응에 필요한 정보도 제공한다.
- 증거: [16-mobile-tutorial-step.png](evidence/16-mobile-tutorial-step.png) · [49-mobile-boss-outcome.png](evidence/49-mobile-boss-outcome.png) · [56-mobile-selected-high-rank.png](evidence/56-mobile-selected-high-rank.png) · [84-mobile-final-training-battle.png](evidence/84-mobile-final-training-battle.png) · [92-natural-duty-entry-after-story.png](evidence/92-natural-duty-entry-after-story.png) · [100-natural-resumed-run.png](evidence/100-natural-resumed-run.png)

### BA-15

- [ ] **P2 / 기획·정보 설계** — 5번째 준비 소환 직후 자동 시작돼 배치를 검토하는 별도 확인 단계가 없다.
- 개선 방향: 자동 시작을 더 명시하거나 준비 완료 행동을 검토한다.
- 증거: [16-mobile-tutorial-step.png](evidence/16-mobile-tutorial-step.png) · [49-mobile-boss-outcome.png](evidence/49-mobile-boss-outcome.png) · [56-mobile-selected-high-rank.png](evidence/56-mobile-selected-high-rank.png) · [84-mobile-final-training-battle.png](evidence/84-mobile-final-training-battle.png) · [92-natural-duty-entry-after-story.png](evidence/92-natural-duty-entry-after-story.png) · [100-natural-resumed-run.png](evidence/100-natural-resumed-run.png)

### BA-16

- [ ] **P2 / 기획·정보 설계** — 장비 강화 비용을 확인하려면 매번 모달을 열어야 한다.
- 개선 방향: 다음 사용 비용·가능 상태의 짧은 요약을 제공한다.
- 증거: [16-mobile-tutorial-step.png](evidence/16-mobile-tutorial-step.png) · [49-mobile-boss-outcome.png](evidence/49-mobile-boss-outcome.png) · [56-mobile-selected-high-rank.png](evidence/56-mobile-selected-high-rank.png) · [84-mobile-final-training-battle.png](evidence/84-mobile-final-training-battle.png) · [92-natural-duty-entry-after-story.png](evidence/92-natural-duty-entry-after-story.png) · [100-natural-resumed-run.png](evidence/100-natural-resumed-run.png)

### BA-17

- [ ] **P2 / 기획·정보 설계** — 선택 직원의 피해·재사용·효과가 이름 한 줄과 스킬 버튼에 충분히 연결되지 않는다.
- 개선 방향: 선택 정보 영역에 핵심 상태를 모은다.
- 증거: [16-mobile-tutorial-step.png](evidence/16-mobile-tutorial-step.png) · [49-mobile-boss-outcome.png](evidence/49-mobile-boss-outcome.png) · [56-mobile-selected-high-rank.png](evidence/56-mobile-selected-high-rank.png) · [84-mobile-final-training-battle.png](evidence/84-mobile-final-training-battle.png) · [92-natural-duty-entry-after-story.png](evidence/92-natural-duty-entry-after-story.png) · [100-natural-resumed-run.png](evidence/100-natural-resumed-run.png)

### BA-18

- [ ] **P2 / 기획·정보 설계** — SP 수급의 지속 수입과 처치 보상 비중을 화면에서 이해하기 어렵다.
- 개선 방향: 수입 출처를 학습·상태 정보와 연결한다.
- 증거: [16-mobile-tutorial-step.png](evidence/16-mobile-tutorial-step.png) · [49-mobile-boss-outcome.png](evidence/49-mobile-boss-outcome.png) · [56-mobile-selected-high-rank.png](evidence/56-mobile-selected-high-rank.png) · [84-mobile-final-training-battle.png](evidence/84-mobile-final-training-battle.png) · [92-natural-duty-entry-after-story.png](evidence/92-natural-duty-entry-after-story.png) · [100-natural-resumed-run.png](evidence/100-natural-resumed-run.png)

### BA-19

- [ ] **P2 / 디자인 평가** — 소환·장비·아이템·버리기의 중요도가 색상 폭발과 큰 테두리로 경쟁한다.
- 개선 방향: 가장 빈번한 행동과 위험 행동의 위계를 나눈다.
- 증거: [16-mobile-tutorial-step.png](evidence/16-mobile-tutorial-step.png) · [49-mobile-boss-outcome.png](evidence/49-mobile-boss-outcome.png) · [56-mobile-selected-high-rank.png](evidence/56-mobile-selected-high-rank.png) · [84-mobile-final-training-battle.png](evidence/84-mobile-final-training-battle.png) · [92-natural-duty-entry-after-story.png](evidence/92-natural-duty-entry-after-story.png) · [100-natural-resumed-run.png](evidence/100-natural-resumed-run.png)

### BA-20

- [ ] **P2 / 기획·정보 설계** — 공격은 자동이지만 지금 어떤 판단을 하면 좋은지 피드백이 약하다.
- 개선 방향: 실제 상태에 근거한 합성 가능·빈 자리·장비 기회만 간단히 알려준다.
- 증거: [16-mobile-tutorial-step.png](evidence/16-mobile-tutorial-step.png) · [49-mobile-boss-outcome.png](evidence/49-mobile-boss-outcome.png) · [56-mobile-selected-high-rank.png](evidence/56-mobile-selected-high-rank.png) · [84-mobile-final-training-battle.png](evidence/84-mobile-final-training-battle.png) · [92-natural-duty-entry-after-story.png](evidence/92-natural-duty-entry-after-story.png) · [100-natural-resumed-run.png](evidence/100-natural-resumed-run.png)

<a id="se"></a>

## 설정·저장 백업 — 20개

### SE-01

- [ ] **P1 / 디자인 평가** — 설정 헤더의 삽화와 폭발 모양이 커 실제 설정보다 장식이 먼저 보인다.
- 개선 방향: 내용 밀도에 맞는 간결한 공통 헤더를 사용한다.
- 증거: [08-mobile-training-help.png](evidence/08-mobile-training-help.png) · [09-mobile-export.png](evidence/09-mobile-export.png) · [10b-mobile-import.png](evidence/10b-mobile-import.png) · [106-invalid-import-result.png](evidence/106-invalid-import-result.png) · [storage-timing-check.txt](evidence/storage-timing-check.txt)

### SE-02

- [ ] **P2 / 디자인 평가** — 효과음·음악 버튼은 현재 상태인지 누른 뒤 행동인지 문구만으로 해석해야 한다.
- 개선 방향: 상태 토글이라는 점을 일관된 체크·스위치로 보여준다.
- 증거: [08-mobile-training-help.png](evidence/08-mobile-training-help.png) · [09-mobile-export.png](evidence/09-mobile-export.png) · [10b-mobile-import.png](evidence/10b-mobile-import.png) · [106-invalid-import-result.png](evidence/106-invalid-import-result.png) · [storage-timing-check.txt](evidence/storage-timing-check.txt)

### SE-03

- [ ] **P2 / 기획·정보 설계** — 음악·효과음의 켜기/끄기만 있고 음량 조절이 없다.
- 개선 방향: 이전 웹판에서 제공한 조절 필요성을 검토한다.
- 증거: [08-mobile-training-help.png](evidence/08-mobile-training-help.png) · [09-mobile-export.png](evidence/09-mobile-export.png) · [10b-mobile-import.png](evidence/10b-mobile-import.png) · [106-invalid-import-result.png](evidence/106-invalid-import-result.png) · [storage-timing-check.txt](evidence/storage-timing-check.txt)

### SE-04

- [ ] **P2 / 기획·정보 설계** — 전투·이야기 소리의 사용 범위를 설정에서 알 수 없다.
- 개선 방향: 각 항목이 제어하는 소리 범위를 알려준다.
- 증거: [08-mobile-training-help.png](evidence/08-mobile-training-help.png) · [09-mobile-export.png](evidence/09-mobile-export.png) · [10b-mobile-import.png](evidence/10b-mobile-import.png) · [106-invalid-import-result.png](evidence/106-invalid-import-result.png) · [storage-timing-check.txt](evidence/storage-timing-check.txt)

### SE-05

- [ ] **P2 / 기획·정보 설계** — 효과·모션 강도를 줄이는 옵션은 설정에 보이지 않는다.
- 개선 방향: 저사양·모션 민감 사용자를 위한 옵션을 검토한다.
- 증거: [08-mobile-training-help.png](evidence/08-mobile-training-help.png) · [09-mobile-export.png](evidence/09-mobile-export.png) · [10b-mobile-import.png](evidence/10b-mobile-import.png) · [106-invalid-import-result.png](evidence/106-invalid-import-result.png) · [storage-timing-check.txt](evidence/storage-timing-check.txt)

### SE-06

- [ ] **P2 / 기획·정보 설계** — 언어 선택이나 현재 지원 언어 정보가 보이지 않는다.
- 개선 방향: 지원 범위를 명시하고 미지원 기능을 오해하지 않게 한다.
- 증거: [08-mobile-training-help.png](evidence/08-mobile-training-help.png) · [09-mobile-export.png](evidence/09-mobile-export.png) · [10b-mobile-import.png](evidence/10b-mobile-import.png) · [106-invalid-import-result.png](evidence/106-invalid-import-result.png) · [storage-timing-check.txt](evidence/storage-timing-check.txt)

### SE-07

- [ ] **P2 / 기획·정보 설계** — 조작 안내·첫 연수 다시 보기로 연결되는 항목이 없다.
- 개선 방향: 설정에서 도움말 진입을 제공한다.
- 증거: [08-mobile-training-help.png](evidence/08-mobile-training-help.png) · [09-mobile-export.png](evidence/09-mobile-export.png) · [10b-mobile-import.png](evidence/10b-mobile-import.png) · [106-invalid-import-result.png](evidence/106-invalid-import-result.png) · [storage-timing-check.txt](evidence/storage-timing-check.txt)

### SE-08

- [ ] **P2 / 디자인 평가** — ‘저장 데이터 내보내기’와 ‘웹 저장 데이터 가져오기’의 범위 명칭이 비대칭이다.
- 개선 방향: 실제로 받는 웹·Godot 형식을 같은 용어로 설명한다.
- 증거: [08-mobile-training-help.png](evidence/08-mobile-training-help.png) · [09-mobile-export.png](evidence/09-mobile-export.png) · [10b-mobile-import.png](evidence/10b-mobile-import.png) · [106-invalid-import-result.png](evidence/106-invalid-import-result.png) · [storage-timing-check.txt](evidence/storage-timing-check.txt)

### SE-09

- [ ] **P1 / 디자인 평가** — 내보내기에서 ‘진행 중 전투는 포함되지 않음’이 긴 문장에 섞여 있다.
- 개선 방향: 백업 범위를 별도 강조한다.
- 증거: [08-mobile-training-help.png](evidence/08-mobile-training-help.png) · [09-mobile-export.png](evidence/09-mobile-export.png) · [10b-mobile-import.png](evidence/10b-mobile-import.png) · [106-invalid-import-result.png](evidence/106-invalid-import-result.png) · [storage-timing-check.txt](evidence/storage-timing-check.txt)

### SE-10

- [ ] **P2 / 디자인 평가** — 내보낸 JSON이 중간 단어 단위로 줄바꿈돼 사람이 검토하기 어렵다.
- 개선 방향: 원문 복사와 읽기 쉬운 요약을 분리한다.
- 증거: [08-mobile-training-help.png](evidence/08-mobile-training-help.png) · [09-mobile-export.png](evidence/09-mobile-export.png) · [10b-mobile-import.png](evidence/10b-mobile-import.png) · [106-invalid-import-result.png](evidence/106-invalid-import-result.png) · [storage-timing-check.txt](evidence/storage-timing-check.txt)

### SE-11

- [ ] **P2 / 기획·정보 설계** — 백업의 날짜·형식 버전·보유 정보 요약이 없어 올바른 기록인지 확인하기 어렵다.
- 개선 방향: 복사 전에 백업 요약을 표시한다.
- 증거: [08-mobile-training-help.png](evidence/08-mobile-training-help.png) · [09-mobile-export.png](evidence/09-mobile-export.png) · [10b-mobile-import.png](evidence/10b-mobile-import.png) · [106-invalid-import-result.png](evidence/106-invalid-import-result.png) · [storage-timing-check.txt](evidence/storage-timing-check.txt)

### SE-12

- [ ] **P2 / 기획·정보 설계** — 내보내기는 긴 텍스트 복사에 의존하며 파일로 보관하는 직접 행동이 보이지 않는다.
- 개선 방향: 브라우저 지원 범위에서 파일 내보내기를 검토한다.
- 증거: [08-mobile-training-help.png](evidence/08-mobile-training-help.png) · [09-mobile-export.png](evidence/09-mobile-export.png) · [10b-mobile-import.png](evidence/10b-mobile-import.png) · [106-invalid-import-result.png](evidence/106-invalid-import-result.png) · [storage-timing-check.txt](evidence/storage-timing-check.txt)

### SE-13

- [ ] **P2 / 디자인 평가** — 가져오기 입력칸은 회색 바탕·작은 흰 글씨로 본문과 시각 체계가 다르다.
- 개선 방향: 입력·설명·오류의 글자 크기와 대비를 정리한다.
- 증거: [08-mobile-training-help.png](evidence/08-mobile-training-help.png) · [09-mobile-export.png](evidence/09-mobile-export.png) · [10b-mobile-import.png](evidence/10b-mobile-import.png) · [106-invalid-import-result.png](evidence/106-invalid-import-result.png) · [storage-timing-check.txt](evidence/storage-timing-check.txt)

### SE-14

- [ ] **P1 / 기획·정보 설계** — 현재 기록이 바뀐다는 경고가 입력칸 아래의 작은 문장으로 놓인다.
- 개선 방향: 적용 범위·전투 미포함을 중요한 정보로 제시한다.
- 증거: [08-mobile-training-help.png](evidence/08-mobile-training-help.png) · [09-mobile-export.png](evidence/09-mobile-export.png) · [10b-mobile-import.png](evidence/10b-mobile-import.png) · [106-invalid-import-result.png](evidence/106-invalid-import-result.png) · [storage-timing-check.txt](evidence/storage-timing-check.txt)

### SE-15

- [ ] **P2 / 추가 검증 필요** — 입력 화면에는 바뀔 기록을 비교하는 미리보기 진입점이 보이지 않는다.
- 개선 방향: 유효 입력 적용 전 비교·확인 단계의 유무를 추가 검증하고 보완한다.
- 증거: [08-mobile-training-help.png](evidence/08-mobile-training-help.png) · [09-mobile-export.png](evidence/09-mobile-export.png) · [10b-mobile-import.png](evidence/10b-mobile-import.png) · [106-invalid-import-result.png](evidence/106-invalid-import-result.png) · [storage-timing-check.txt](evidence/storage-timing-check.txt)

### SE-16

- [ ] **P2 / 디자인 평가** — 잘못된 ‘a’ 입력은 안전하게 거부되지만 ‘지원하지 않거나 손상’이라는 포괄 오류만 나온다.
- 개선 방향: 형식 오류·버전·필수 데이터 누락을 구체적으로 구분한다.
- 증거: [08-mobile-training-help.png](evidence/08-mobile-training-help.png) · [09-mobile-export.png](evidence/09-mobile-export.png) · [10b-mobile-import.png](evidence/10b-mobile-import.png) · [106-invalid-import-result.png](evidence/106-invalid-import-result.png) · [storage-timing-check.txt](evidence/storage-timing-check.txt)

### SE-17

- [ ] **P2 / 디자인 평가** — 내보내기 모달을 닫으면 설정이 아니라 원래 게임 화면으로 돌아간다.
- 개선 방향: 사용자가 돌아갈 위치를 일관되게 한다.
- 증거: [08-mobile-training-help.png](evidence/08-mobile-training-help.png) · [09-mobile-export.png](evidence/09-mobile-export.png) · [10b-mobile-import.png](evidence/10b-mobile-import.png) · [106-invalid-import-result.png](evidence/106-invalid-import-result.png) · [storage-timing-check.txt](evidence/storage-timing-check.txt)

### SE-18

- [ ] **P2 / 디자인 평가** — 닫기 X·닫기·취소가 같은 프레임에서 혼용돼 행동 차이가 모호하다.
- 개선 방향: 닫기·취소·적용의 의미를 정리한다.
- 증거: [08-mobile-training-help.png](evidence/08-mobile-training-help.png) · [09-mobile-export.png](evidence/09-mobile-export.png) · [10b-mobile-import.png](evidence/10b-mobile-import.png) · [106-invalid-import-result.png](evidence/106-invalid-import-result.png) · [storage-timing-check.txt](evidence/storage-timing-check.txt)

### SE-19

- [ ] **P1 / 기획·정보 설계** — 영속 저장이 완료됐는지 사용자가 확인할 상태 표시가 없다.
- 개선 방향: 로컬 저장 중·완료·실패 상태를 제공한다.
- 증거: [08-mobile-training-help.png](evidence/08-mobile-training-help.png) · [09-mobile-export.png](evidence/09-mobile-export.png) · [10b-mobile-import.png](evidence/10b-mobile-import.png) · [106-invalid-import-result.png](evidence/106-invalid-import-result.png) · [storage-timing-check.txt](evidence/storage-timing-check.txt)

### SE-20

- [ ] **P2 / 기획·정보 설계** — Godot 주소와 이전 웹 주소의 기록이 자동 공유되는지 안내가 없다.
- 개선 방향: 서로 다른 저장 체계와 백업 이동 범위를 명확히 설명한다.
- 증거: [08-mobile-training-help.png](evidence/08-mobile-training-help.png) · [09-mobile-export.png](evidence/09-mobile-export.png) · [10b-mobile-import.png](evidence/10b-mobile-import.png) · [106-invalid-import-result.png](evidence/106-invalid-import-result.png) · [storage-timing-check.txt](evidence/storage-timing-check.txt)

<a id="mo"></a>

## 전투 보조 모달: 장비·아이템·휴식·보너스 — 20개

### MO-01

- [ ] **P1 / 디자인 평가** — 짧은 메뉴에도 큰 장식 헤더와 고비 삽화가 높이를 많이 차지한다.
- 개선 방향: 공통 프레임을 내용 길이에 맞게 사용한다.
- 증거: [34-mobile-equipment.png](evidence/34-mobile-equipment.png) · [48-mobile-actual-pause.png](evidence/48-mobile-actual-pause.png) · [52-mobile-first-bonus.png](evidence/52-mobile-first-bonus.png) · [53-mobile-bonus-close-attempt.png](evidence/53-mobile-bonus-close-attempt.png) · [64-mobile-battle-items.png](evidence/64-mobile-battle-items.png) · [96-natural-normal-pause.png](evidence/96-natural-normal-pause.png)

### MO-02

- [ ] **P1 / 기획·정보 설계** — 장비 메뉴는 이름·레벨·가격은 있지만 강화 전후 효과가 없다.
- 개선 방향: 지불 전에 실제 변화량을 제시한다.
- 증거: [34-mobile-equipment.png](evidence/34-mobile-equipment.png) · [48-mobile-actual-pause.png](evidence/48-mobile-actual-pause.png) · [52-mobile-first-bonus.png](evidence/52-mobile-first-bonus.png) · [53-mobile-bonus-close-attempt.png](evidence/53-mobile-bonus-close-attempt.png) · [64-mobile-battle-items.png](evidence/64-mobile-battle-items.png) · [96-natural-normal-pause.png](evidence/96-natural-normal-pause.png)

### MO-03

- [ ] **P2 / 기획·정보 설계** — 장비 안내의 ‘같은 직군 전체’와 개별 캐릭터 이름 버튼의 관계가 모호하다.
- 개선 방향: 적용 대상의 단위를 통일한다.
- 증거: [34-mobile-equipment.png](evidence/34-mobile-equipment.png) · [48-mobile-actual-pause.png](evidence/48-mobile-actual-pause.png) · [52-mobile-first-bonus.png](evidence/52-mobile-first-bonus.png) · [53-mobile-bonus-close-attempt.png](evidence/53-mobile-bonus-close-attempt.png) · [64-mobile-battle-items.png](evidence/64-mobile-battle-items.png) · [96-natural-normal-pause.png](evidence/96-natural-normal-pause.png)

### MO-04

- [ ] **P1 / 디자인 평가** — 장비 항목 버튼과 얼굴이 작게 밀집해 대상·가격을 함께 읽기 어렵다.
- 개선 방향: 행 높이·초상·텍스트를 일관된 그리드로 구성한다.
- 증거: [34-mobile-equipment.png](evidence/34-mobile-equipment.png) · [48-mobile-actual-pause.png](evidence/48-mobile-actual-pause.png) · [52-mobile-first-bonus.png](evidence/52-mobile-first-bonus.png) · [53-mobile-bonus-close-attempt.png](evidence/53-mobile-bonus-close-attempt.png) · [64-mobile-battle-items.png](evidence/64-mobile-battle-items.png) · [96-natural-normal-pause.png](evidence/96-natural-normal-pause.png)

### MO-05

- [ ] **P2 / 기획·정보 설계** — 장비 구매가 바로 반영돼 모달이 닫히면 변경된 레벨을 다시 확인하기 어렵다.
- 개선 방향: 완료 결과를 잠깐 유지하거나 확인 피드백을 남긴다.
- 증거: [34-mobile-equipment.png](evidence/34-mobile-equipment.png) · [48-mobile-actual-pause.png](evidence/48-mobile-actual-pause.png) · [52-mobile-first-bonus.png](evidence/52-mobile-first-bonus.png) · [53-mobile-bonus-close-attempt.png](evidence/53-mobile-bonus-close-attempt.png) · [64-mobile-battle-items.png](evidence/64-mobile-battle-items.png) · [96-natural-normal-pause.png](evidence/96-natural-normal-pause.png)

### MO-06

- [ ] **P2 / 디자인 평가** — 장비 목록의 마지막 항목을 보기 위해 스크롤해야 하지만 끝이 명확하지 않다.
- 개선 방향: 남은 내용과 목록 끝을 알 수 있는 여유를 둔다.
- 증거: [34-mobile-equipment.png](evidence/34-mobile-equipment.png) · [48-mobile-actual-pause.png](evidence/48-mobile-actual-pause.png) · [52-mobile-first-bonus.png](evidence/52-mobile-first-bonus.png) · [53-mobile-bonus-close-attempt.png](evidence/53-mobile-bonus-close-attempt.png) · [64-mobile-battle-items.png](evidence/64-mobile-battle-items.png) · [96-natural-normal-pause.png](evidence/96-natural-normal-pause.png)

### MO-07

- [ ] **P1 / 디자인 평가** — 아이템 이름·수량·‘사용’이 작은 버튼 안에서 두 줄로 눌린다.
- 개선 방향: 수량과 행동을 분리해 읽기와 터치를 개선한다.
- 증거: [34-mobile-equipment.png](evidence/34-mobile-equipment.png) · [48-mobile-actual-pause.png](evidence/48-mobile-actual-pause.png) · [52-mobile-first-bonus.png](evidence/52-mobile-first-bonus.png) · [53-mobile-bonus-close-attempt.png](evidence/53-mobile-bonus-close-attempt.png) · [64-mobile-battle-items.png](evidence/64-mobile-battle-items.png) · [96-natural-normal-pause.png](evidence/96-natural-normal-pause.png)

### MO-08

- [ ] **P1 / 기획·정보 설계** — 아이템 메뉴에는 허용 대상·성공 보장 여부를 다시 확인할 설명이 없다.
- 개선 방향: 실행 전 핵심 규칙을 유지한다.
- 증거: [34-mobile-equipment.png](evidence/34-mobile-equipment.png) · [48-mobile-actual-pause.png](evidence/48-mobile-actual-pause.png) · [52-mobile-first-bonus.png](evidence/52-mobile-first-bonus.png) · [53-mobile-bonus-close-attempt.png](evidence/53-mobile-bonus-close-attempt.png) · [64-mobile-battle-items.png](evidence/64-mobile-battle-items.png) · [96-natural-normal-pause.png](evidence/96-natural-normal-pause.png)

### MO-09

- [ ] **P1 / 기획·정보 설계** — 합성권을 켠 뒤 보드에서 활성 모드·취소 방법이 두드러지지 않는다.
- 개선 방향: 사용 중인 도구와 취소 행동을 고정 표시한다.
- 증거: [34-mobile-equipment.png](evidence/34-mobile-equipment.png) · [48-mobile-actual-pause.png](evidence/48-mobile-actual-pause.png) · [52-mobile-first-bonus.png](evidence/52-mobile-first-bonus.png) · [53-mobile-bonus-close-attempt.png](evidence/53-mobile-bonus-close-attempt.png) · [64-mobile-battle-items.png](evidence/64-mobile-battle-items.png) · [96-natural-normal-pause.png](evidence/96-natural-normal-pause.png)

### MO-10

- [ ] **P2 / 기획·정보 설계** — 연수용 임시 아이템과 실제 보유 아이템의 차이를 메뉴가 강조하지 않는다.
- 개선 방향: 지급 범위와 실제 소모 여부를 구분한다.
- 증거: [34-mobile-equipment.png](evidence/34-mobile-equipment.png) · [48-mobile-actual-pause.png](evidence/48-mobile-actual-pause.png) · [52-mobile-first-bonus.png](evidence/52-mobile-first-bonus.png) · [53-mobile-bonus-close-attempt.png](evidence/53-mobile-bonus-close-attempt.png) · [64-mobile-battle-items.png](evidence/64-mobile-battle-items.png) · [96-natural-normal-pause.png](evidence/96-natural-normal-pause.png)

### MO-11

- [ ] **P1 / 디자인 평가** — 필수 당직 보너스 모달도 X가 보이지만 눌러도 닫히지 않는다.
- 개선 방향: 닫을 수 없다면 X를 없애거나 이유를 알린다.
- 증거: [52-mobile-first-bonus.png](evidence/52-mobile-first-bonus.png) · [53-mobile-bonus-close-attempt.png](evidence/53-mobile-bonus-close-attempt.png)

### MO-12

- [ ] **P1 / 기획·정보 설계** — 큰 룰렛 같은 그림과 ‘보상 받기’만 있어 추첨·선택·확정 중 어떤 단계인지 모호하다.
- 개선 방향: 보상 생성과 수령의 상태를 명시한다.
- 증거: [34-mobile-equipment.png](evidence/34-mobile-equipment.png) · [48-mobile-actual-pause.png](evidence/48-mobile-actual-pause.png) · [52-mobile-first-bonus.png](evidence/52-mobile-first-bonus.png) · [53-mobile-bonus-close-attempt.png](evidence/53-mobile-bonus-close-attempt.png) · [64-mobile-battle-items.png](evidence/64-mobile-battle-items.png) · [96-natural-normal-pause.png](evidence/96-natural-normal-pause.png)

### MO-13

- [ ] **P2 / 기획·정보 설계** — 보너스 수치만 보여 적용 대상·지속 범위를 판단하기 어렵다.
- 개선 방향: 이번 당직 한정 여부와 실제 적용 대상을 함께 표시한다.
- 증거: [34-mobile-equipment.png](evidence/34-mobile-equipment.png) · [48-mobile-actual-pause.png](evidence/48-mobile-actual-pause.png) · [52-mobile-first-bonus.png](evidence/52-mobile-first-bonus.png) · [53-mobile-bonus-close-attempt.png](evidence/53-mobile-bonus-close-attempt.png) · [64-mobile-battle-items.png](evidence/64-mobile-battle-items.png) · [96-natural-normal-pause.png](evidence/96-natural-normal-pause.png)

### MO-14

- [ ] **P2 / 기획·정보 설계** — 보상을 받은 뒤 어디서 적용 상태를 다시 확인하는지 안내가 약하다.
- 개선 방향: 전투 상태 요약에서 활성 보너스를 확인하게 한다.
- 증거: [34-mobile-equipment.png](evidence/34-mobile-equipment.png) · [48-mobile-actual-pause.png](evidence/48-mobile-actual-pause.png) · [52-mobile-first-bonus.png](evidence/52-mobile-first-bonus.png) · [53-mobile-bonus-close-attempt.png](evidence/53-mobile-bonus-close-attempt.png) · [64-mobile-battle-items.png](evidence/64-mobile-battle-items.png) · [96-natural-normal-pause.png](evidence/96-natural-normal-pause.png)

### MO-15

- [ ] **P2 / 디자인 평가** — 휴식 모달의 큰 그림이 WAVE·저장 행동보다 우선한다.
- 개선 방향: 복귀·저장 목적에 필요한 정보부터 배치한다.
- 증거: [34-mobile-equipment.png](evidence/34-mobile-equipment.png) · [48-mobile-actual-pause.png](evidence/48-mobile-actual-pause.png) · [52-mobile-first-bonus.png](evidence/52-mobile-first-bonus.png) · [53-mobile-bonus-close-attempt.png](evidence/53-mobile-bonus-close-attempt.png) · [64-mobile-battle-items.png](evidence/64-mobile-battle-items.png) · [96-natural-normal-pause.png](evidence/96-natural-normal-pause.png)

### MO-16

- [ ] **P1 / 기획·정보 설계** — 휴식에서 ‘저장하고 당직실로’의 저장 완료 시점을 확인할 수 없다.
- 개선 방향: 영속 저장 성공 뒤 화면을 이동하고 결과를 표시한다.
- 증거: [34-mobile-equipment.png](evidence/34-mobile-equipment.png) · [48-mobile-actual-pause.png](evidence/48-mobile-actual-pause.png) · [52-mobile-first-bonus.png](evidence/52-mobile-first-bonus.png) · [53-mobile-bonus-close-attempt.png](evidence/53-mobile-bonus-close-attempt.png) · [64-mobile-battle-items.png](evidence/64-mobile-battle-items.png) · [96-natural-normal-pause.png](evidence/96-natural-normal-pause.png)

### MO-17

- [ ] **P2 / 기획·정보 설계** — 휴식에는 현재 보드·SP·지원 상태 요약이 없어 재개할 상황을 읽기 어렵다.
- 개선 방향: 중요 상태를 짧게 요약한다.
- 증거: [34-mobile-equipment.png](evidence/34-mobile-equipment.png) · [48-mobile-actual-pause.png](evidence/48-mobile-actual-pause.png) · [52-mobile-first-bonus.png](evidence/52-mobile-first-bonus.png) · [53-mobile-bonus-close-attempt.png](evidence/53-mobile-bonus-close-attempt.png) · [64-mobile-battle-items.png](evidence/64-mobile-battle-items.png) · [96-natural-normal-pause.png](evidence/96-natural-normal-pause.png)

### MO-18

- [ ] **P2 / 디자인 평가** — X와 ‘계속하기’가 같은 복귀 동작을 맡아 두 행동의 차이가 없다.
- 개선 방향: 주 복귀 행동과 닫기 체계를 단순하게 한다.
- 증거: [34-mobile-equipment.png](evidence/34-mobile-equipment.png) · [48-mobile-actual-pause.png](evidence/48-mobile-actual-pause.png) · [52-mobile-first-bonus.png](evidence/52-mobile-first-bonus.png) · [53-mobile-bonus-close-attempt.png](evidence/53-mobile-bonus-close-attempt.png) · [64-mobile-battle-items.png](evidence/64-mobile-battle-items.png) · [96-natural-normal-pause.png](evidence/96-natural-normal-pause.png)

### MO-19

- [ ] **P2 / 기획·정보 설계** — 재개 뒤 즉시 전투가 움직이며 다시 상황을 읽는 짧은 준비 단계가 없다.
- 개선 방향: 전투 상태 확인 후 재개하는 선택을 검토한다.
- 증거: [34-mobile-equipment.png](evidence/34-mobile-equipment.png) · [48-mobile-actual-pause.png](evidence/48-mobile-actual-pause.png) · [52-mobile-first-bonus.png](evidence/52-mobile-first-bonus.png) · [53-mobile-bonus-close-attempt.png](evidence/53-mobile-bonus-close-attempt.png) · [64-mobile-battle-items.png](evidence/64-mobile-battle-items.png) · [96-natural-normal-pause.png](evidence/96-natural-normal-pause.png)

### MO-20

- [ ] **P2 / 기획·정보 설계** — 보상·장비·아이템·휴식이 거의 같은 프레임이라 중요도·위험도가 구분되지 않는다.
- 개선 방향: 업무 유형에 맞는 제목·본문·주 행동 위계를 통일한다.
- 증거: [34-mobile-equipment.png](evidence/34-mobile-equipment.png) · [48-mobile-actual-pause.png](evidence/48-mobile-actual-pause.png) · [52-mobile-first-bonus.png](evidence/52-mobile-first-bonus.png) · [53-mobile-bonus-close-attempt.png](evidence/53-mobile-bonus-close-attempt.png) · [64-mobile-battle-items.png](evidence/64-mobile-battle-items.png) · [96-natural-normal-pause.png](evidence/96-natural-normal-pause.png)

<a id="rs"></a>

## 당직 결과·정산 — 15개

### RS-01

- [ ] **P1 / 기획·정보 설계** — 연수 완료 결과인데 큰 제목은 일반적인 ‘당직 종료’라 완료한 과정이 즉시 구분되지 않는다.
- 개선 방향: ‘첫 연수 완료’를 명확히 표시한다.
- 증거: [88-mobile-wave10-state.png](evidence/88-mobile-wave10-state.png) · [89-natural-lobby-after-settlement-reload.png](evidence/89-natural-lobby-after-settlement-reload.png) · [settlement-reload-check.txt](evidence/settlement-reload-check.txt)

### RS-02

- [ ] **P2 / 기획·정보 설계** — 생명 잔여·놓친 적 정보가 없어 어떻게 방어했는지 복기하기 어렵다.
- 개선 방향: 핵심 방어 결과를 함께 제시한다.
- 증거: [88-mobile-wave10-state.png](evidence/88-mobile-wave10-state.png) · [89-natural-lobby-after-settlement-reload.png](evidence/89-natural-lobby-after-settlement-reload.png) · [settlement-reload-check.txt](evidence/settlement-reload-check.txt)

### RS-03

- [ ] **P2 / 기획·정보 설계** — WAVE 숫자가 도달·완료 중 어느 기준인지 설명이 없다.
- 개선 방향: 기록 집계 기준을 명확히 한다.
- 증거: [88-mobile-wave10-state.png](evidence/88-mobile-wave10-state.png) · [89-natural-lobby-after-settlement-reload.png](evidence/89-natural-lobby-after-settlement-reload.png) · [settlement-reload-check.txt](evidence/settlement-reload-check.txt)

### RS-04

- [ ] **P1 / 기획·정보 설계** — +53코인의 산정 근거가 표시되지 않는다.
- 개선 방향: 웨이브·처치·군단장 등 실제 산정 항목을 요약한다.
- 증거: [88-mobile-wave10-state.png](evidence/88-mobile-wave10-state.png) · [89-natural-lobby-after-settlement-reload.png](evidence/89-natural-lobby-after-settlement-reload.png) · [settlement-reload-check.txt](evidence/settlement-reload-check.txt)

### RS-05

- [ ] **P1 / 기획·정보 설계** — 보상이 이미 지급된 상태인지 추가 수령이 필요한지 명시가 없다.
- 개선 방향: 지급 완료 상태를 분명히 표시한다.
- 증거: [88-mobile-wave10-state.png](evidence/88-mobile-wave10-state.png) · [89-natural-lobby-after-settlement-reload.png](evidence/89-natural-lobby-after-settlement-reload.png) · [settlement-reload-check.txt](evidence/settlement-reload-check.txt)

### RS-06

- [ ] **P2 / 기획·정보 설계** — 상단 총잔액 58과 이번 +53의 관계를 사용자가 추론해야 한다.
- 개선 방향: 정산 전후 잔액을 한 번에 보여준다.
- 증거: [88-mobile-wave10-state.png](evidence/88-mobile-wave10-state.png) · [89-natural-lobby-after-settlement-reload.png](evidence/89-natural-lobby-after-settlement-reload.png) · [settlement-reload-check.txt](evidence/settlement-reload-check.txt)

### RS-07

- [ ] **P2 / 기획·정보 설계** — 최고 기록이 저장됐지만 신기록 여부를 결과에서 읽을 수 없다.
- 개선 방향: 최고·이번 기록을 비교한다.
- 증거: [88-mobile-wave10-state.png](evidence/88-mobile-wave10-state.png) · [89-natural-lobby-after-settlement-reload.png](evidence/89-natural-lobby-after-settlement-reload.png) · [settlement-reload-check.txt](evidence/settlement-reload-check.txt)

### RS-08

- [ ] **P2 / 기획·정보 설계** — 당직 중 장비·합성·스킬 사용의 주요 성과가 남지 않는다.
- 개선 방향: 실제 의사결정과 연결되는 간단한 회고 정보를 제공한다.
- 증거: [88-mobile-wave10-state.png](evidence/88-mobile-wave10-state.png) · [89-natural-lobby-after-settlement-reload.png](evidence/89-natural-lobby-after-settlement-reload.png) · [settlement-reload-check.txt](evidence/settlement-reload-check.txt)

### RS-09

- [ ] **P2 / 기획·정보 설계** — 어떤 편성으로 얻은 결과인지 결과 화면에 팀 요약이 없다.
- 개선 방향: 이번 팀을 함께 기록한다.
- 증거: [88-mobile-wave10-state.png](evidence/88-mobile-wave10-state.png) · [89-natural-lobby-after-settlement-reload.png](evidence/89-natural-lobby-after-settlement-reload.png) · [settlement-reload-check.txt](evidence/settlement-reload-check.txt)

### RS-10

- [ ] **P2 / 기획·정보 설계** — 군단장 2라는 수만 있어 누구를 막았는지 회상하기 어렵다.
- 개선 방향: 군단장 이름·아이콘을 요약한다.
- 증거: [88-mobile-wave10-state.png](evidence/88-mobile-wave10-state.png) · [89-natural-lobby-after-settlement-reload.png](evidence/89-natural-lobby-after-settlement-reload.png) · [settlement-reload-check.txt](evidence/settlement-reload-check.txt)

### RS-11

- [ ] **P2 / 기획·정보 설계** — 연수 완료 후 새롭게 할 수 있는 행동을 설명하지 않는다.
- 개선 방향: 정식 당직·훈련·채용의 연결을 안내한다.
- 증거: [88-mobile-wave10-state.png](evidence/88-mobile-wave10-state.png) · [89-natural-lobby-after-settlement-reload.png](evidence/89-natural-lobby-after-settlement-reload.png) · [settlement-reload-check.txt](evidence/settlement-reload-check.txt)

### RS-12

- [ ] **P2 / 기획·정보 설계** — 다음에 목표로 삼을 웨이브·해금이 보이지 않는다.
- 개선 방향: 다음 한 가지 목표를 제안한다.
- 증거: [88-mobile-wave10-state.png](evidence/88-mobile-wave10-state.png) · [89-natural-lobby-after-settlement-reload.png](evidence/89-natural-lobby-after-settlement-reload.png) · [settlement-reload-check.txt](evidence/settlement-reload-check.txt)

### RS-13

- [ ] **P1 / 기획·정보 설계** — ‘정식 당직 시작’이 어떤 상태를 유지하고 무엇을 초기화하는지 설명이 없다.
- 개선 방향: 영구 강화와 전투 초기화 범위를 요약한다.
- 증거: [88-mobile-wave10-state.png](evidence/88-mobile-wave10-state.png) · [89-natural-lobby-after-settlement-reload.png](evidence/89-natural-lobby-after-settlement-reload.png) · [settlement-reload-check.txt](evidence/settlement-reload-check.txt)

### RS-14

- [ ] **P2 / 기획·정보 설계** — 바로 시작과 당직실로의 선택만 있어 편성을 바꾸려면 로비를 왕복해야 한다.
- 개선 방향: 재도전 전에 편성·강화를 점검하는 흐름을 검토한다.
- 증거: [88-mobile-wave10-state.png](evidence/88-mobile-wave10-state.png) · [89-natural-lobby-after-settlement-reload.png](evidence/89-natural-lobby-after-settlement-reload.png) · [settlement-reload-check.txt](evidence/settlement-reload-check.txt)

### RS-15

- [ ] **P2 / 디자인 평가** — 큰 고비 삽화에 비해 실제 플레이를 평가할 결과 정보의 비중이 작다.
- 개선 방향: 핵심 결과·보상·다음 행동의 시각적 위계를 올린다.
- 증거: [88-mobile-wave10-state.png](evidence/88-mobile-wave10-state.png) · [89-natural-lobby-after-settlement-reload.png](evidence/89-natural-lobby-after-settlement-reload.png) · [settlement-reload-check.txt](evidence/settlement-reload-check.txt)
