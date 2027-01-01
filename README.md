# Owl’s PSUP

Android ARM64 기기에서 PS1·PS2·PS3·PSP·PS Vita·PS4(알파) 게임을 실행하고 PS3·PS4·PS5에 리모트 플레이로 연결하는 비공식 앱입니다. 이 저장소는 APK와 변경 내역을 배포합니다.

**[최신 APK 받기](https://github.com/kitersos/Owls-PSUP/releases/latest)** · [0.17.1 변경 내역](https://github.com/kitersos/Owls-PSUP/releases/tag/v0.17.1) · [문제 신고](https://github.com/kitersos/Owls-PSUP/issues)

## 0.17.1 Beta · PS4 Emulation Alpha

**한국어** — PS4·PS5 리모트에서 물리패드 연결 시 중앙 탭으로 PS·터치 버튼만 표시하고, 패드가 없으면 전체 가상패드를 표시합니다. 누르는 동안 유지하며 손을 뗀 뒤4초 동안 입력이 없으면 숨깁니다. APK 빌드·서명과 입력 로직을 확인했으며 실제 리모트 연결 검증은 아직입니다. [변경 내역](https://github.com/kitersos/Owls-PSUP/releases/tag/v0.17.1).

**English** — PS4/PS5 Remote Play shows only PS and touch buttons after a center tap when a gamepad is connected, and the full virtual pad otherwise. Held controls stay visible and hide after four idle seconds following release. Build/signature and input logic checked; live remote-session validation pending. [Release notes](https://github.com/kitersos/Owls-PSUP/releases/tag/v0.17.1).

**简体中文** — PS4/PS5远程游玩连接实体手柄时，轻点中央仅显示PS与触摸键；未连接时显示完整虚拟手柄。按住时保持显示，松开后空闲四秒隐藏。已检查构建、签名及输入逻辑，实际远程会话尚待验证。[更新说明](https://github.com/kitersos/Owls-PSUP/releases/tag/v0.17.1)。

## 0.17 Beta · PS4 Emulation Alpha

**한국어** 기종별 옵션과 물리 패드 버튼 매핑을 추가했습니다. 실기 검증 전 피드백을 받습니다.

**English** Platform-specific settings and physical controller remapping. Hardware feedback welcome. This build has not been tested on devices.

**简体中文** 新增分平台设置与实体手柄按键映射。此版本尚未经过真机测试，欢迎反馈。

## 설치 및 시작

1. 릴리스의 **Owls-PSUP-0.17.1.apk**를 받습니다. GitHub가 자동 생성하는 Source code ZIP에는 앱이 없습니다.
2. 기존 앱을 삭제하지 말고 업데이트로 설치하세요. 같은 패키지와 서명을 유지합니다.
3. 좌우로 기종을 선택하고 Y로 게임 폴더 또는 설치·관리를 엽니다. 목록에서 게임을 골라 A로 실행합니다.
4. START로 기종별 설정을 열고, 게임 중 뒤로가기로 실행 메뉴를 엽니다.
5. 앱을 열 때 새 정식 버전이 있으면 팝업을 표시합니다. 설정 → 업데이트 확인에서 수동 확인도 가능합니다.

PS2 BIOS·PS3 펌웨어·비타 펌웨어/폰트/기본 앱·기종별 인트로를 포함합니다. 최초 실행 때 필요한 시스템을 준비합니다. 게임, 사용자 세이브, 계정, 등록 키는 포함하지 않습니다.

## 0.16 Beta · PS4 Alpha

**한국어** — PS3 ARMSX3 1.9.7 / PS2 ARMSX2 3.0.4. 기종별 앱 내부 2배 보간은 기본 꺼짐인 시험 기능입니다. 리모트는 물리패드 사용 시 중앙 탭으로 PS 버튼을 표시하며, 비타는 뒤로가기 메뉴에서 PS 버튼만 켜고 끕니다. 앱 안에서 업데이트를 다운로드·검증하고 Android 설치 화면으로 진행합니다. [검증 범위와 미해결 항목](https://github.com/kitersos/Owls-PSUP/releases/tag/v0.16)을 함께 확인하세요.

**English** — Updated PS3/PS2 cores, optional internal 2× interpolation (experimental, off by default), controller-aware Remote Play PS controls and a Vita Back-menu PS-only toggle. Updates download and verify in-app before the Android installer. See [validation and pending items](https://github.com/kitersos/Owls-PSUP/releases/tag/v0.16).

**简体中文** — 更新 PS3/PS2 核心；添加默认关闭的应用内 2 倍实验补帧、识别实体手柄的远程 PS 按键，以及 Vita 返回菜单中的 PS 键独立开关。更新在应用内下载、验证后打开 Android 安装界面。请阅读[验证范围与待解决事项](https://github.com/kitersos/Owls-PSUP/releases/tag/v0.16)。

## 0.14 게임 목록·조작·화면 설정

- 게임 내부 제목 또는 PS1·PS2 디스크 제품 코드로 실제 게임명을 표시합니다. 인식 결과와 표지 위치를 저장하며 새 게임·변경 파일만 다시 읽습니다. 설정 → 게임 제목 전체 다시 인식으로 다시 검사할 수 있습니다.
- PS2 메모리카드의 종류·이름·용량을 직접 정하고 1·2번 슬롯에 선택합니다. 기존 ECC 포함 `.ps2` 카드도 원본을 보관한 복사본으로 가져옵니다. 8/16/32/64MB와 128/256/512/1024MB(시험)를 선택합니다.
- Retroid Pocket 4 Pro에서 8MB 카드의 생성·포맷·일반 저장·재실행 후 불러오기를 확인했습니다. 128MB도 실제 128MB 포맷, 사용자 일반 저장·재실행 후 불러오기를 확인했습니다. 모든 게임·더 큰 용량의 호환성을 보장하는 결과는 아닙니다.
- 전 기종 필터·셰이더의 선택과 적용 경로를 연결했습니다. 설정 창도 게임 중 메뉴와 같은 남색 패널로 통일했습니다.
- 전 에뮬에 1~8배 목표 배속 선택을 넣었습니다. PS1·PS2·PSP 배속을 연결했고 PS3는 다음 실행에 적용되는 시험 기능입니다. 현재 비타 엔진은 배속 API 미지원으로 안내 후 1배로 동작합니다. 실제 속도는 게임·기기 성능에 따라 달라집니다.
- 레트로이드 내장 Nintendo 배열을 자동으로 맞추며 전 기종 공통 수동 선택도 지원합니다. B→×, A→○, Y→□, X→△입니다. 외장 Xbox·PlayStation 패드까지 일괄 뒤집지 않습니다.
- PS1 출력 확대는 내부 렌더링과 별개인 `후처리 확대`로 이름을 바꿨습니다.

PS3 리모트 성능 실험 후보는 이번 공개판에서 제외하고 기존 공개 엔진을 유지했습니다. 셰이더·배속은 게임별 피드백을 받고 있습니다. 자세한 지원 범위는 [0.14 안내](https://github.com/kitersos/Owls-PSUP/releases/tag/v0.14)를 확인해 주세요.

PS1 제목 데이터는 [libretro-database](https://github.com/libretro/libretro-database)의 Redump 계열 자료에서 제품 코드·제목을 추린 것입니다. 파생 데이터는 CC BY-SA 4.0으로 제공하며 원본 출처·변경 내용·라이선스와 제목 데이터 ZIP을 릴리스에 첨부합니다. PS2 제목은 이미 포함된 ARMSX2 GameIndex 자료를 사용합니다.

## 0.13.3 PS2 폴더형 메모리카드

PS2 탭 → Y(폴더 및 설정) → 메모리카드에서 기존 카드, 기존 ECC 포함 8MB 카드의 복사 전환, 새 폴더형 카드를 선택합니다. 기본값은 기존 카드이며 다음 게임 실행부터 1번 슬롯에 적용합니다. 2번 슬롯은 기존 설정을 유지합니다.

원본·백업을 보관하며 이미 준비한 폴더 카드를 덮어쓰지 않습니다. 원본 카드와 폴더형 카드는 전환 이후 서로 다른 저장본이며 새 저장이 자동 동기화되지는 않습니다. [지원 규격과 사용 안내](https://github.com/kitersos/Owls-PSUP/releases/tag/v0.13.3)를 확인해 주세요.

자동 검사·빌드·서명을 검증했습니다. 실제 Android 코어 변환과 게임별 일반 저장·불러오기는 추가 실기 확인이 필요합니다. 게임 목록 폴더 탐색과는 별개의 기능입니다.

## 0.13.2 텍스처 가져오기 수정

- 밤울의 게임·세이브와 별도 위치에 있는 텍스처 팩과 적용 설정을 함께 가져옵니다.
- PSV → 비타 설치 및 관리 → 텍스처 팩 가져오기 · 사용 설정에서 텍스처만 추가로 가져오거나 게임별 사용을 켜고 끕니다. 다음 게임 실행부터 적용합니다.
- 폴더 선택 시 **☰ → BAM OWL 최상위**를 선택하세요. ux0 안이 아니라 textures와 config.yml이 있는 위치입니다.
- 기존 팩은 기본으로 유지하며 교체를 선택하면 백업합니다. [자세한 사용 안내](https://github.com/kitersos/Owls-PSUP/releases/tag/v0.13.2)를 첨부했습니다.
- 설정·경로와 가져오기 보존·백업·복구 및 회귀 검사를 통과했습니다. 실제 기기의 복사·텍스처 표시는 추가 확인 중입니다.

## 0.13.1 제보 수정

- 비타 `.psvita` 메타데이터의 타이틀 ID로 설치된 게임을 찾는 경로를 추가했습니다.
- PSUP의 PSV 게임 폴더와 외부 프론트엔드 실행을 지원합니다. 게임은 PSUP에서 먼저 설치하거나 밤울 게임·세이브 가져오기로 옮겨 주세요.
- [사용 안내와 ES-DE 설정 예시](https://github.com/kitersos/Owls-PSUP/releases/tag/v0.13.1)를 첨부했습니다.
- 파일 파싱·설치 경로·실행 인수 검사와 APK 서명을 검증했습니다. 외부 프론트엔드 실기 확인은 추가로 필요합니다.

제보 수정은 검증을 마치면 배포하고, 성능 변경은 실기에서 효과를 확인한 뒤 배포합니다. 0.14는 기존 공개 에뮬 엔진을 유지하며 화면·입력·배속 연결과 게임 목록을 수정했습니다.

## 0.13 주요 변경

- PS3 리모트의 등록·내부망 영상·물리 패드 조작을 실제 본체에서 확인했습니다.
- L2·R2는 트리거, L3·R3는 스틱 클릭으로 연결합니다. 트리거·방향키와 스틱 입력을 함께 사용할 때 입력이 풀리는 경로를 보완했습니다.
- PS3 리모트의 렌더러 자원 누적으로 종료되는 문제와 AAC 오디오 처리를 보완했습니다.
- PS 버튼은 PS3·PS4·PS5 리모트 화면에 표시합니다. PS3 리모트 뒤로가기 메뉴에서 수신 해상도와 화면 보정을 확인합니다.
- PS4·PS5 본체 그림을 추가하고 리모트 세 기종을 구분선 오른쪽에 모았습니다.
- PS1 GPU 확대 시 화면 방향, PS2 원본 비율·전체 화면 설정을 보완했습니다.
- PS3 타이틀·그림 표시, 밤울 게임·세이브 가져오기, 기종별 해상도 배율 설정을 개선했습니다.

## 지원 범위

| 기종 | 엔진 및 범위 |
| --- | --- |
| PS1 | PCSX-ReARMed HLE, 필터·셰이더·배율·배속 |
| PS2 | ARMSX2 기반, 게임별 호환성과 성능은 기기에 따라 다름 |
| PS3 | ARMSX3 기반, 처음 실행 시 펌웨어 설치·컴파일 필요 |
| PSP | PPSSPP 기반, 물리 패드와 아날로그 스틱 |
| PS Vita | 밤울 Vita3K 기반, PSV 탭에서 설치·관리 및 밤울 데이터 가져오기 |
| PS3 리모트 | 시험 기능, 실기 등록·내부망 게임 영상·물리 패드 확인 |
| PS4 / PS5 리모트 | 내부망과 수동 외부 주소 연결, PSN 자동 연결. PS5는 사용자 실기 확인, PS4 PSN 외부망은 추가 검증 중 |

Retroid Pocket 4 Pro를 기준으로 개발합니다. 다른 기기·게임은 실행 여부와 성능이 다를 수 있습니다. 지원하는 코어의 강제 저장·불러오기와 기종별 렌더링 배율은 해당 실행 메뉴에서 설정합니다. 화면 비율과 내부 렌더링 배율은 별개입니다.

## PS3 리모트

1. PS3에서 설정 → 리모트 플레이 설정 → 기기 등록 → PS Vita를 선택합니다.
2. PSUP의 PS3 리모트 → 새 기기 등록을 엽니다. 본체 번호는 기기에 직접 입력하고 Register를 누릅니다.
3. 등록 후 PS3의 네트워크 → 리모트 플레이에서 접속 대기합니다.
4. PSUP → 등록된 기기에 연결 → Connect via Private Network를 선택합니다. 같은 공유기에 연결되어 있어야 합니다.
5. 리모트 화면의 PS 버튼으로 콘솔 홈 메뉴를 사용합니다. 뒤로가기의 연결 종료는 스트림을 종료합니다.

PS3의 외부망 연결은 PSUP에서 검증하지 않았습니다. 게임별 리모트 지원 여부에 따라 동작합니다. 현재 시험 게임은 480×272를 수신했으며 XMB에서는 864×480도 확인했습니다. 클라이언트가 높은 해상도를 요청해도 본체가 더 낮은 원본을 보낼 수 있습니다. 화면 보정은 원본 해상도를 높이는 기능이 아닙니다. 게임별 소리·장시간 연결과 새 PS 바로가기는 추가 실기 확인이 필요합니다.

PS3 등록 정보는 앱 내부의 지속 저장소에 보관합니다. 개발 시험판의 임시 저장소는 첫 실행 때 이전합니다.

## PS4·PS5 리모트

집에서 같은 공유기에 연결한 뒤 새 콘솔 등록을 진행합니다. 수동 등록의 계정 ID는 이메일이 아닌 Chiaki용 Account ID입니다. [계정 ID 확인](https://psn.flipscreen.games/)을 이용할 수 있습니다. 본체에서 표시한 페어링 번호는 앱에 직접 입력합니다.

- 내부망은 저장된 본체로 연결합니다.
- 외부망은 PSN 자동 연결 또는 VPN·직접 연결 가능한 IPv4/DDNS 주소를 사용합니다.
- PS5 PSN 자동 연결은 사용자 실기에서 확인했습니다. PS4 PSN 외부망 연결은 추가 검증 중입니다.
- PS 버튼은 스트리밍 중에도 화면에 표시합니다. 화면 탭 또는 뒤로가기로 리모트 메뉴를 엽니다.

## 문제 제보

기기 모델, Android 버전, 기종, 게임 이름, 증상과 발생 단계를 적어 주세요. 계정 정보, 등록 번호, 연결 키와 게임 파일은 게시하지 마세요.

## 외부 프로젝트

[PCSX-ReARMed](https://github.com/libretro/pcsx_rearmed) · [ARMSX2](https://github.com/ARMSX2/ARMSX2) · [ARMSX3](https://github.com/ARMSX2/ARMSX3) · [PPSSPP](https://github.com/hrydgard/ppsspp) · [Vita3K](https://github.com/Vita3K/Vita3K) · [Chiaki](https://f-droid.org/packages/com.metallic.chiaki/) · [chiaki-ng](https://github.com/streetpea/chiaki-ng) · [SDL](https://github.com/libsdl-org/SDL)

각 프로젝트와 자산의 권리는 해당 권리자에게 있습니다. Sony Interactive Entertainment의 공식 제품이 아닙니다.
