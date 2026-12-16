# STEP DRIVE 01 必須機能と実取得の対応（暫定）

正本：[{"path":"ROADMAP.md","sha":"9ed58df06c531c5ab382bed6e9f5977aca71c9bb"},{"path":"GAME_REQUIREMENTS.md","sha":"c72bf6475fd8db5e23f8f386c0bb5fcab0822114"}]

取得済みソースの実blob SHA（モデル・曲・重みの取得済みを意味しない）：

- research/source-examples/three-vrm/VRMHumanoid.ts 8d6e4c1ac64442dee26f77494050c6487e84d3f1
- research/source-examples/stepfever/judgment-engine.ts 99c2830eb34a2bf10b7f3613c155074f9e408846
- research/source-examples/kimodo/foot_skate.py 2e1b77c862beacbdd72265e855b2f77b6e8cbec2

|工程01必須対象|確認済み候補の実パス/sha|利用可否|
|---|---|---|
|4レーンのリズムゲーム|research/source-examples/stepfever/judgment-engine.ts @ 99c2830eb34a2bf10b7f3613c155074f9e408846|候補参照のみ・実検証未完了|
|音声時計・BPMと同期|research/source-examples/stepfever/judgment-engine.ts @ 99c2830eb34a2bf10b7f3613c155074f9e408846|候補参照のみ・実検証未完了|
|入力方式|research/source-examples/stepfever/judgment-engine.ts @ 99c2830eb34a2bf10b7f3613c155074f9e408846|候補参照のみ・実検証未完了|
|譜面形式・読み込み|research/source-examples/stepfever/judgment-engine.ts @ 99c2830eb34a2bf10b7f3613c155074f9e408846|候補参照のみ・実検証未完了|
|曲追加・自動譜面生成|research/source-examples/stepfever/judgment-engine.ts @ 99c2830eb34a2bf10b7f3613c155074f9e408846|候補参照のみ・実検証未完了|
|VRoid/VRM読込|research/source-examples/three-vrm/VRMHumanoid.ts @ 8d6e4c1ac64442dee26f77494050c6487e84d3f1|候補参照のみ・実検証未完了|
|待機中の両足リズム動作|未確保|候補参照のみ・実検証未完了|
|入力で変化する全身ダンス|research/source-examples/three-vrm/VRMHumanoid.ts @ 8d6e4c1ac64442dee26f77494050c6487e84d3f1|候補参照のみ・実検証未完了|
|モーションリターゲティング|research/source-examples/three-vrm/VRMHumanoid.ts @ 8d6e4c1ac64442dee26f77494050c6487e84d3f1|候補参照のみ・実検証未完了|
|足接地・重心・IK|research/source-examples/three-vrm/VRMHumanoid.ts @ 8d6e4c1ac64442dee26f77494050c6487e84d3f1|候補参照のみ・実検証未完了|
|リアルタイムAIダンス|research/source-examples/three-vrm/VRMHumanoid.ts @ 8d6e4c1ac64442dee26f77494050c6487e84d3f1|候補参照のみ・実検証未完了|
|ダンスの自然さ|research/source-examples/three-vrm/VRMHumanoid.ts @ 8d6e4c1ac64442dee26f77494050c6487e84d3f1|候補参照のみ・実検証未完了|
|楽曲・SE|research/source-examples/stepfever/judgment-engine.ts @ 99c2830eb34a2bf10b7f3613c155074f9e408846|候補参照のみ・実検証未完了|
|ゲーム画面・カメラ・背景・照明|未確保|候補参照のみ・実検証未完了|
|ブラウザ・公開環境|未確保|候補参照のみ・実検証未完了|
|譜面と操作の正解|research/source-examples/stepfever/judgment-engine.ts @ 99c2830eb34a2bf10b7f3613c155074f9e408846|候補参照のみ・実検証未完了|
|VRoidの正しい身体動作|未確保|候補参照のみ・実検証未完了|
|音楽とダンスの同期|research/source-examples/three-vrm/VRMHumanoid.ts @ 8d6e4c1ac64442dee26f77494050c6487e84d3f1|候補参照のみ・実検証未完了|
|足滑り・自然さ・性能|research/source-examples/kimodo/foot_skate.py @ 2e1b77c862beacbdd72265e855b2f77b6e8cbec2|候補参照のみ・実検証未完了|
|独立したブラウザ検証|research/source-examples/kimodo/foot_skate.py @ 2e1b77c862beacbdd72265e855b2f77b6e8cbec2|候補参照のみ・実検証未完了|
|公開・権利監査|未確保|候補参照のみ・実検証未完了|
|`plans/02-production-roadmap.md`|未確保|候補参照のみ・実検証未完了|
|`plans/03-verification-roadmap.md`|未確保|候補参照のみ・実検証未完了|
|`plans/04-completion-roadmap.md`|未確保|候補参照のみ・実検証未完了|
|`evidence/01-roadmap-traceability.md`|未確保|候補参照のみ・実検証未完了|
|01 調べる・集める|未確保|候補参照のみ・実検証未完了|
|02 制作|未確保|候補参照のみ・実検証未完了|
|03 検証|research/source-examples/kimodo/foot_skate.py @ 2e1b77c862beacbdd72265e855b2f77b6e8cbec2|候補参照のみ・実検証未完了|
|04 完成|未確保|候補参照のみ・実検証未完了|

未充足：実VRM0/1、全身モーション、AI重み、3曲、15譜面、SE、独立支持脚正解、実ブラウザ試験。各行を採用済み扱いしない。
