# Owl's PSUP — PS4 / Build 14

한국어 — 역전재판 123의 시간 변환 반복을 조사합니다. 날짜별 시차 계산과 결과 구조체 크기를 수정한 실험판입니다. 게임 진행 여부는 검증 중입니다.

English — Test the local time conversion output layout and date-specific offsets during Ace Attorney Trilogy loading. Gameplay validation pending.

中文 — 针对《逆转裁判 123》加载时反复转换时间的现象，测试转换结果结构和按日期计算时差的修改。等待真机验证。

ABI reference — [Gih-pt, shadPS4 PR 5848](https://github.com/shadps4-emu/shadPS4/pull/5848). This experiment uses libc calendar conversion on the [pinned ARM64 core](https://github.com/zenithblue-oss/shadps4-arm64/tree/be6bc2e9c60799e071dd2fafa6216e8d80ec619c). No console files, games or saves are uploaded.
