# Owl's PSUP — PS4 source experiment

## 한국어

PSUP 내부에서 실행하는 PS4 에뮬레이션 시험 브랜치입니다. 공개 Bachata 계열 소스를 고정 커밋 `be6bc2e9c60799e071dd2fafa6216e8d80ec619c`에서 빌드하며, 공식 APK와 동일한 버전이라고 보장하지 않습니다.

현재 변경은 PSUP의 가상·물리 패드 입력을 PS4 시스템 대화상자에도 전달합니다. 패치 줄바꿈 오류를 수정했으며, 새 빌드의 S26 Ultra 실기 검증은 아직 완료되지 않았습니다. 이전 시험판은 로봇대전 V의 로고와 이스 오리진의 시스템 창을 표시했습니다. 실제 게임 진행 검증은 별도이며, 이 브랜치는 정식 배포가 아닙니다.

CI에는 공개 소스, 패치와 빌드 절차만 올립니다. 게임, 세이브, 계정 정보, 콘솔 시스템 파일과 서명 키는 포함하지 않습니다.

## English

This branch tests PS4 emulation inside PSUP. It builds public Bachata-related source at pinned commit `be6bc2e9c60799e071dd2fafa6216e8d80ec619c`; equivalence to the official APK is not guaranteed.

The current change also forwards PSUP touch and physical controller input to PS4 system dialogs. Patch line endings have been corrected. S26 Ultra validation of the new build is pending. The previous test build displayed Super Robot Wars V logos and a Ys Origin system dialog. Gameplay remains a separate validation step. This branch is not a stable release.

CI contains public source, patches and build recipes only. Games, saves, account data, console system files and signing keys are excluded.

## 中文

本分支用于测试在 PSUP 内运行的 PS4 模拟功能。构建采用公开的 Bachata 相关源码，固定提交为 `be6bc2e9c60799e071dd2fafa6216e8d80ec619c`，不保证与官方 APK 完全一致。

本次修改将 PSUP 的虚拟按键和实体手柄输入传递给 PS4 系统对话框。补丁换行符已修正，新构建尚待 S26 Ultra 真机验证。此前测试版本已显示《超级机器人大战 V》的标志画面及《伊苏：起源》的系统对话框。实际游戏过程仍需单独验证。本分支并非稳定发行版。

CI 仅包含公开源码、补丁和构建流程，不包含游戏、存档、账号信息、主机系统文件或签名密钥。
