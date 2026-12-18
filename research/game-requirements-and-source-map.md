# STEP DRIVE 01 必須機能と実取得の対応（暫定）

## 現行PC向け詳細計画の保存・再取得照合（2026-12-18、工程01未合格）
- `plans/02-production-roadmap.md` blob `180c06c55eead0e8c28d312db6d41f5d1a7518c7`
- `plans/03-verification-roadmap.md` blob `84e9a6cd0a7dcb031e8b0002f838ca992c7958a6`
- `plans/04-completion-roadmap.md` blob `9f298b6f8d78a49d8b4cdacf3ff364f968671eba`
3ファイルともPCゲーム向け改訂本文をmainから再取得して一致。現段階の計画は実物・Windows実行・独立正解不足により採用未確定。

## 現行の製品要件（2026-12-18）
- 正本 ROADMAP.md a5b51b9bf3451a931edee83c9e7b8c2da57763bc、GAME_REQUIREMENTS.md 7fe2d2c012bc32c3c94018611a7ba7d0be312a5b。対象はWindows PC実行ファイルで起動するデスクトップゲーム。以前のWeb関連実ソース・試験記録は取得証拠として保持し、PC向け採用可否は未確認。Web実機動作・静的配信を合格条件にしない。
- 任意のローカル音源の読込・解析（拍/オンセット/構造）、曲ID・共通演奏時刻による5難易度自動譜面と曲別AI振付の生成・同期・ローカル保存/再利用を必須とする。3曲15譜面は最低検証対象。Windows対応エンジン・VRM・推論重み・PC音声/入力・ビルド・配布・実機の検証証拠は不足。
- 以下は前回の取得状況と局所試験の履歴。実取得物のPC適用確認と現在の要件への対応をABCD収集後に更新する。

当時の正本：[{"path":"ROADMAP.md","sha":"9ed58df06c531c5ab382bed6e9f5977aca71c9bb"},{"path":"GAME_REQUIREMENTS.md","sha":"c72bf6475fd8db5e23f8f386c0bb5fcab0822114"}]

取得済みソースの実blob SHA（モデル・曲・重みの取得済みを意味しない）：

- research/source-examples/three-vrm/VRMHumanoid.ts 8d6e4c1ac64442dee26f77494050c6487e84d3f1
- research/source-examples/stepfever/judgment-engine.ts 99c2830eb34a2bf10b7f3613c155074f9e408846
- research/source-examples/kimodo/foot_skate.py 2e1b77c862beacbdd72265e855b2f77b6e8cbec2

|工程01必須対象|確認済み候補の実パス/sha|利用可否|
|---|---|---|
|4レーンのリズムゲーム|`research/source-examples/stepfever/judgment-engine.ts` (99c2830e), `tests/fixtures/stepfever-judgment-engine-node.json` (4c51c8a2)|判定関数Node実試験13/13 PASS。全4レーン、hold、曲終了は未検証|
|音声時計・BPMと同期|`research/source-examples/stepfever/conductor.ts` (10a041bf)|音楽同期実装候補。Web Audio実機音声時計・描画遅延は未検証|
|入力方式|`research/source-examples/stepfever/bfc32322-InputManager.ts` (04b207f1)|コード実体あり。方向/DFJK/パッド/タッチ4方式の統合試験なし|
|譜面形式・読み込み|`research/source-examples/stepfever/sm-parser.ts` (7ff44b75)|パーサ実体あり。正常/異常・BPM/hold/15譜面の実試験は未検証|
|曲追加・自動譜面生成|未確保：生成コード・音楽オンセット正解・生成譜面|実生成・比較試験0件|
|VRoid/VRM読込|`research/source-examples/three-vrm/basic.html` (af7f380d), `three-vrm/VRMHumanoid.ts` (8d6e4c1a)|コード例のみ。VRM0/1モデル本体・読み込み実行は未検証|
|待機中の両足リズム動作|未確保：左右独立支持と両足待機のクリップ/処理/正解|実取得・実験なし|
|入力で変化する全身ダンス|`research/source-examples/three-vrm-animation/createVRMAnimationClip.ts` (caee0b26)|クリップ変換候補。方向・連打・同時押し・MISS連動の実素材なし|
|モーションリターゲティング|`research/source-examples/three-vrm-animation/createVRMAnimationClip.ts` (caee0b26)|VRMアニメーション生成の候補。複数体型・骨長の適合は未検証|
|足接地・重心・IK|`research/source-examples/kimodo/foot_skate.py` (2e1b77c8)|足滑り評価候補のみ。足IK・接地補正・独立支持ラベルは未確保|
|リアルタイムAIダンス|未確保：利用可能な推論コード＋合法重み＋ブラウザ/ローカル推論実測|AI推論実行0件。単なる補間は代替にしない|
|ダンスの自然さ|`research/quality-methods.md` (評価式の調査のみ)|全身参照振付・接地意図独立正解・映像比較なし|
|楽曲・SE|`research/source-examples/hyak-bgm/` にCC0原文＋生成ソース3曲（180/200/210BPM）|生成コード5ファイル取得済み。WAV/MP3実ファイル0件・SE0件・生成実行0件|
|ゲーム画面・カメラ・背景・照明|`research/source-examples/three-vrm/basic.html` (af7f380d)|ブラウザ描画参考例のみ。全身＋4レーン完成UIなし|
|Windows PCビルド・配布環境|`plans/04-completion-roadmap.md`（PC向け改訂）|Windows実行ファイル/依存・クリーン環境起動・配布物読込は未検証。旧Web配信は対象外|
|譜面と操作の正解|`tests/fixtures/stepfever-judgment-engine-node.json` (4c51c8a2), `evidence/01-E-functional-results.json` (629b8b29)|判定関数Node13PASS・E再計算13PASS。hold/同時押し/曲終了正解なし|
|VRoidの正しい身体動作|未確保：独立接地/支持脚/滑走意図ラベル＋VRM0/1モーション対|性能と身体自然さは未検証|
|音楽とダンスの同期|未確保：拍付き実音楽＋同期付き全身モーション・期待着拍|独立同期実測0件|
|足滑り・自然さ・性能|`research/source-examples/kimodo/foot_skate.py` (2e1b77c8), `research/quality-methods.md`|式の調査と局所算術再現あり。製品閾値は未設定、独立正解不足|
|独立したWindows PC検証|未確保：実機テストランナー・入力再生ログ・実VRM・GPU/音声/ゲームパッド・実行ファイル|Nodeやブラウザ局所試験をWindows PC実機成功としない|
|公開・権利監査|`research/licenses-and-compatibility.md` (be4758f3), `hyak-bgm/LICENSE.txt` (6b10969f)|取得コードMIT/Apacheと3曲生成ソースCC0の原文あり。素材本体・AI重み権利未監査|
|`plans/02-production-roadmap.md`|`plans/02-production-roadmap.md` (6e6d3ebc)|存在・部分詳細、実取得素材への追記が必要。工程02は未着手|
|`plans/03-verification-roadmap.md`|`plans/03-verification-roadmap.md` (90383d2e)|存在・部分詳細、独立期待値・実動作条件を補完要。工程03は未着手|
|`plans/04-completion-roadmap.md`|`plans/04-completion-roadmap.md` (d6814191)|存在・部分詳細、公開条件・実素材権利が未確定。工程04は未着手|
|`evidence/01-roadmap-traceability.md`|未確保|候補参照のみ・実検証未完了|
|01 調べる・集める|`assets/manifest.json` (8982c310), `evidence/01-source-acquisition.json` (65819d97)|一部取得・局所試験のみ。全必須成果未完了・E FAIL|
|02 制作|工程02の実装には未着手|工程01未完了のため着手禁止|
|03 検証|工程03の本体総合検証には未着手|工程01未完了のため着手禁止|
|04 完成|工程04の公開には未着手|工程01未完了のため着手禁止|

未充足：実VRM0/1、全身モーション、AI重み、3曲、15譜面、SE、独立支持脚正解、Windows PC実機・ビルド/配布試験・任意楽曲の生成/同期。各行を採用済み扱いしない。


## 2026-12-16 A実証更新
- 上記対応表は静的コードコピー・実行済み局所試験・未取得素材を明確に分離。機能名だけで関連しないコードを「取得済み」としない。
- Node.js v22.16.0で上流JudgmentEngineを転写差分なしでTypeScript変換・実行、git blob一致後13/13 PASS。Eは同じfixtureを独立算術で13/13 PASS。Web Audio/hold/実譜面/ゲーム本体試験とは区別。
- 3曲分はCC0生成ソースまで固定commitで取得、WAV/MP3は未生成。曲・譜面・VRM・全身モーション・AI重み・独立正解の必要件数を縮小しない。


## 2026-12-18 A｜ネイティブ候補とABCDの更新（旧履歴より優先）
根拠: `research/coordination/source-collection/phase01-A/sources/godot-demo-projects-4.7-6ad6167/SOURCE_MANIFEST.json`、`research/coordination/source-collection/phase01-A/evidence/20261218-godot-native-audio.json`、担当A～Dの2026-12-18最新台帳（確認main 848fc7baedc84df14cefa8f5d81c5cdffedf1c9f）。
|要件|取得/確認済み|残件|
|---|---|---|
|音源・音声時計|公式Godot原典33件（依存部分）、局所13中12一致/1FAIL、合成入力5件|破損ファイルUI、Windows実音声・可変BPM、3実曲/15譜面・曲ID/保存|
|4レーン・採点・入力|C SRGL 6件、D hold 14case、Gamepads.js 5/7|hold離上、同時押し/切断・再接続、実機、点数・曲終了|
|VRM・AI|B Godot-VRM4、UniVRM4、既存VRMA2・姿勢fixture|VRMA stub/Player選択、複数VRM実表示、合法重みと実推論、全身振付|
|画面・演出|C GDQuest Godot3とPhantom Camera Godot4 部分ソース|Windows全身/4レーン、選曲/タイトル/コンボ/背景・カメラ実試験|
|独立検証|D GroundLink4、XJAudioLatencyTester3、hold14構造|左右実測・意図ラベル、Windows音声/映像/入力測定、上流実行|
|02/03/04詳細計画|3本の追加根拠・作業条件・検査ゲートを更新|採用・品質・Windows実配布未確定|
今回も01未合格。素材数を縮小しない。
