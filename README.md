# Owl’s PSUP

Android ARM64 휴대용 기기에서 PS1, PS2, PS3, PSP 게임을 관리하고 PS4·PS5에 리모트 플레이로 접속하는 비공식 앱입니다. 이 저장소는 APK와 변경 내역을 배포합니다.

**[최신 APK 받기](https://github.com/kitersos/Owls-PSUP/releases/latest)** · [전체 버전](https://github.com/kitersos/Owls-PSUP/releases) · [문제 신고](https://github.com/kitersos/Owls-PSUP/issues)

## 설치 및 시작

1. 릴리스에서 이름이 **Owls-PSUP-**로 시작하는 APK를 받습니다. GitHub에서 자동 생성하는 Source code ZIP에는 앱이 들어 있지 않습니다.
2. 기존 설치가 있다면 삭제하지 않고 같은 서명의 APK로 업데이트합니다. 앱을 삭제하면 앱 내부에 저장된 데이터가 지워질 수 있습니다.
3. 가로 화면에서 좌우로 기종을 선택합니다. Y로 게임 폴더를 지정하고 위아래로 게임을 고른 뒤 A로 실행합니다. 게임과 같은 이름의 PNG 또는 JPG 파일을 옆에 두면 목록에 표시됩니다.
4. START로 설정을 엽니다. **업데이트 확인 → 지금 확인**에서 GitHub 정식 릴리스를 확인합니다. 하루 한 번 자동 확인은 사용자가 선택할 수 있습니다. 새 버전은 브라우저로 내려받고 Android에서 설치를 확인합니다.

## 지원 범위

| 기종 | 0.11에서 확인할 점 |
| --- | --- |
| PS1 | PCSX-ReARMed HLE. 필터, 셰이더, GPU 확대 및 배속 설정 |
| PS2 | ARMSX2 Vulkan 1×. 엔진 교체 후 실게임 호환성 검증 중 |
| PS3 | ARMSX3. 최초 펌웨어 설치와 셰이더 컴파일에 시간이 걸릴 수 있음 |
| PSP | PPSSPP 기반. ISO 및 CSO 등 지원 |
| PS Vita | 실험 단계. 현재 그래픽 초기화 문제로 플레이 미지원 |
| PS4 / PS5 | 내부망 리모트 플레이. 외부망은 수동 주소 방식으로 실증 전 |

Retroid Pocket 4 Pro의 Android 13 ARM64 환경을 기준으로 개발했습니다. 다른 기기에서는 실행 여부와 성능이 달라질 수 있습니다. PS2 BIOS와 PS3 펌웨어, 기종별 인트로 자료가 포함되어 있습니다. 시스템 파일은 해당 기종 최초 실행 시 준비됩니다. 게임 파일, 사용자 계정, 세이브 데이터는 포함하지 않습니다.

## 리모트 플레이

집에서 본체와 기기를 같은 네트워크에 연결한 뒤 **새 콘솔 등록**을 선택합니다. 계정 ID와 본체에서 표시한 페어링 번호를 입력합니다. 이메일이나 PSN 비밀번호를 입력하지 마세요. 기종별로 본체 한 대의 연결 정보가 앱 내부에 저장됩니다. 등록된 콘솔 메뉴에서 해제할 수 있습니다.

- **내부망 접속하기**로 저장된 본체에 연결합니다.
- **외부망 접속하기**는 미리 구성한 VPN 또는 직접 연결 가능한 IPv4 주소와 DDNS를 사용합니다. PSN 자동 접속 및 자동 포트 설정은 지원하지 않습니다.
- 영상 위를 탭하거나 뒤로가기를 눌러 계속하기, PS 버튼, 연결 종료를 선택합니다.

문제를 신고할 때 기기 모델과 Android 버전, 증상이 발생하는 단계를 적어 주세요. 계정 ID, IP 주소, 등록 번호, 연결 키와 게임 파일은 게시하지 마세요.

## 외부 프로젝트

[PCSX-ReARMed](https://github.com/libretro/pcsx_rearmed) · [ARMSX2 3.0.3](https://github.com/ARMSX2/ARMSX2/tree/3.0.3) · [ARMSX3 1.9.1](https://github.com/ARMSX2/ARMSX3/tree/1.9.1) · [PPSSPP](https://github.com/hrydgard/ppsspp) · [Vita3K](https://github.com/Vita3K/Vita3K) · [Chiaki 2.2.0](https://f-droid.org/packages/com.metallic.chiaki/) · [SDL](https://github.com/libsdl-org/SDL)

각 프로젝트와 자산의 권리는 해당 권리자에게 있습니다. Sony Interactive Entertainment의 공식 제품이 아닙니다.
