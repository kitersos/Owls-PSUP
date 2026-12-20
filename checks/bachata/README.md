# Owl's PSUP — PS4 source experiment

## 한국어

PSUP 내부에서 실행하는 PS4 에뮬레이션 시험 브랜치입니다. 공개 Bachata 계열 소스를 고정 커밋 `be6bc2e9c60799e071dd2fafa6216e8d80ec619c`에서 빌드하며, 공식 APK와 동일한 버전이라고 보장하지 않습니다.

S26 Ultra에서 이스 오리진 안내창은 ×로 닫혔습니다. 한국어 글꼴 텍스처 높이가 GPU 한도인 16,384픽셀을 넘어 17,974픽셀이 되어, 32픽셀 한글은 유지하고 64픽셀 중복을 줄였습니다. 실기 재검증을 기다리고 있습니다. 이스의 로딩 정지와 슈퍼로봇대전 V의 전투 대사 깨짐은 조사 중입니다. 정식 배포판은 아닙니다.

CI에는 공개 소스, 패치와 빌드 절차만 올립니다. 게임, 세이브, 계정 정보, 콘솔 시스템 파일과 서명 키는 포함하지 않습니다.

## English

This branch tests PS4 emulation inside PSUP. It builds public Bachata-related source at pinned commit `be6bc2e9c60799e071dd2fafa6216e8d80ec619c`; equivalence to the official APK is not guaranteed.

On the S26 Ultra, Cross dismissed the Ys Origin dialog. The Korean font atlas reached 17,974 pixels in height against a GPU limit of 16,384. This experiment retains 32 px Korean glyphs and avoids duplicating them at 64 px. Device verification is pending. Ys loading stalls and corrupted Super Robot Wars V battle dialogue remain under investigation.

CI contains public source, patches and build recipes only. Games, saves, account data, console system files and signing keys are excluded.

## 中文

本分支用于测试在 PSUP 内运行的 PS4 模拟功能。构建采用公开的 Bachata 相关源码，固定提交为 `be6bc2e9c60799e071dd2fafa6216e8d80ec619c`，不保证与官方 APK 完全一致。

在 S26 Ultra 上，按 × 可以关闭《伊苏：起源》的提示框。韩文字体图集高度达到 17,974 像素，超过 GPU 的 16,384 像素限制。本次保留 32 像素韩文字形，减少 64 像素重复加载，等待真机验证。《伊苏：起源》加载停滞和《超级机器人大战 V》战斗对话乱码仍在调查中。本分支并非稳定发行版。

CI 仅包含公开源码、补丁和构建流程，不包含游戏、存档、账号信息、主机系统文件或签名密钥。
