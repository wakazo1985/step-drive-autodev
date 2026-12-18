# STEP DRIVE 工程01→02/03/04 根拠追跡（現時点の未合格を維持）

## 現行PC向け詳細計画の保存・再取得照合（2026-12-18、工程01未合格）
- `plans/02-production-roadmap.md` blob `180c06c55eead0e8c28d312db6d41f5d1a7518c7`
- `plans/03-verification-roadmap.md` blob `84e9a6cd0a7dcb031e8b0002f838ca992c7958a6`
- `plans/04-completion-roadmap.md` blob `9f298b6f8d78a49d8b4cdacf3ff364f968671eba`
3ファイルともPCゲーム向け改訂本文をmainから再取得して一致。現段階の計画は実物・Windows実行・独立正解不足により採用未確定。

## 現行の要件照合（2026-12-18）
正本 ROADMAP.md a5b51b9bf3451a931edee83c9e7b8c2da57763bc、GAME_REQUIREMENTS.md 7fe2d2c012bc32c3c94018611a7ba7d0be312a5b。Windows PC実行ファイルの配布、任意持込楽曲の5難易度譜面・曲別AI振付の自動生成・曲ID/演奏時刻同期・ローカル保存を必須とする。旧ブラウザ検証/配信の合格条件は廃止。現時点の旧参照表は取得/試験の履歴であり、PC版の全要件対応・実機試験・ビルド/配布試験は未合格。下記の旧SHAは当時の証拠を識別するため保持。詳細計画の改訂後も実取得内容が不足しているため01未合格。

対象：`ROADMAP.md` の工程01 A～D全機能群（21件）。存在確認と利用可能性・実試験は区別する。

## 正本・実成果SHA
- `ROADMAP.md` — `9ed58df06c531c5ab382bed6e9f5977aca71c9bb`
- `GAME_REQUIREMENTS.md` — `c72bf6475fd8db5e23f8f386c0bb5fcab0822114`
- `research/game-requirements-and-source-map.md` — `9c08b08b3e1035c7af7b4d2ab44a8b5171ecca41`
- `assets/manifest.json` — `8982c310fc72585a769636215260b53f86fdc84f`
- `evidence/01-source-acquisition.json` — `65819d97b1cc38adc7057e42c999798ae1d0bd2f`
- `plans/02-production-roadmap.md` — `dc64c596a492987a1cec45bf772b8ee5e9428d3d`
- `plans/03-verification-roadmap.md` — `e68f35cda08f5db56b86b861cd7cc99ab61ab695`
- `plans/04-completion-roadmap.md` — `4bf5e5b5f328c061f03c49806b1a0cb4c9dec789`

## 工程01機能群と未完了の追跡
|工程01の必須機能群|現在の候補・証拠（ソースマップに記載の内容）|02実装の準備|03独立試験の準備|04権利・公開|
|---|---|---|---|---|
|4レーンのリズムゲーム|`research/source-examples/stepfever/judgment-engine.ts` (99c2830e), `tests/fixtures/stepfever-judgment-engine-node.json` (4c51c8a2)（判定関数Node実試験13/13 PASS。全4レーン、hold、曲終了は未検証）|未確定：実体と依存の適用証拠要|未確定：独立の入力・期待値・実行ログ要|未確定：素材別許諾と配信条件要|
|音声時計・BPMと同期|`research/source-examples/stepfever/conductor.ts` (10a041bf)（音楽同期実装候補。Web Audio実機音声時計・描画遅延は未検証）|未確定：実体と依存の適用証拠要|未確定：独立の入力・期待値・実行ログ要|未確定：素材別許諾と配信条件要|
|入力方式|`research/source-examples/stepfever/bfc32322-InputManager.ts` (04b207f1)（コード実体あり。方向/DFJK/パッド/タッチ4方式の統合試験なし）|未確定：実体と依存の適用証拠要|未確定：独立の入力・期待値・実行ログ要|未確定：素材別許諾と配信条件要|
|譜面形式・読み込み|`research/source-examples/stepfever/sm-parser.ts` (7ff44b75)（パーサ実体あり。正常/異常・BPM/hold/15譜面の実試験は未検証）|未確定：実体と依存の適用証拠要|未確定：独立の入力・期待値・実行ログ要|未確定：素材別許諾と配信条件要|
|曲追加・自動譜面生成|未確保：生成コード・音楽オンセット正解・生成譜面（実生成・比較試験0件）|未確定：実体と依存の適用証拠要|未確定：独立の入力・期待値・実行ログ要|未確定：素材別許諾と配信条件要|
|VRoid/VRM読込|`research/source-examples/three-vrm/basic.html` (af7f380d), `three-vrm/VRMHumanoid.ts` (8d6e4c1a)（コード例のみ。VRM0/1モデル本体・読み込み実行は未検証）|未確定：実体と依存の適用証拠要|未確定：独立の入力・期待値・実行ログ要|未確定：素材別許諾と配信条件要|
|待機中の両足リズム動作|未確保：左右独立支持と両足待機のクリップ/処理/正解（実取得・実験なし）|未確定：実体と依存の適用証拠要|未確定：独立の入力・期待値・実行ログ要|未確定：素材別許諾と配信条件要|
|入力で変化する全身ダンス|`research/source-examples/three-vrm-animation/createVRMAnimationClip.ts` (caee0b26)（クリップ変換候補。方向・連打・同時押し・MISS連動の実素材なし）|未確定：実体と依存の適用証拠要|未確定：独立の入力・期待値・実行ログ要|未確定：素材別許諾と配信条件要|
|モーションリターゲティング|`research/source-examples/three-vrm-animation/createVRMAnimationClip.ts` (caee0b26)（VRMアニメーション生成の候補。複数体型・骨長の適合は未検証）|未確定：実体と依存の適用証拠要|未確定：独立の入力・期待値・実行ログ要|未確定：素材別許諾と配信条件要|
|足接地・重心・IK|`research/source-examples/kimodo/foot_skate.py` (2e1b77c8)（足滑り評価候補のみ。足IK・接地補正・独立支持ラベルは未確保）|未確定：実体と依存の適用証拠要|未確定：独立の入力・期待値・実行ログ要|未確定：素材別許諾と配信条件要|
|リアルタイムAIダンス|未確保：利用可能な推論コード＋合法重み＋ブラウザ/ローカル推論実測（AI推論実行0件。単なる補間は代替にしない）|未確定：実体と依存の適用証拠要|未確定：独立の入力・期待値・実行ログ要|未確定：素材別許諾と配信条件要|
|ダンスの自然さ|`research/quality-methods.md` (評価式の調査のみ)（全身参照振付・接地意図独立正解・映像比較なし）|未確定：実体と依存の適用証拠要|未確定：独立の入力・期待値・実行ログ要|未確定：素材別許諾と配信条件要|
|楽曲・SE|`research/source-examples/hyak-bgm/` にCC0原文＋生成ソース3曲（180/200/210BPM）（生成コード5ファイル取得済み。WAV/MP3実ファイル0件・SE0件・生成実行0件）|未確定：実体と依存の適用証拠要|未確定：独立の入力・期待値・実行ログ要|未確定：素材別許諾と配信条件要|
|ゲーム画面・カメラ・背景・照明|`research/source-examples/three-vrm/basic.html` (af7f380d)（ブラウザ描画参考例のみ。全身＋4レーン完成UIなし）|未確定：実体と依存の適用証拠要|未確定：独立の入力・期待値・実行ログ要|未確定：素材別許諾と配信条件要|
|Windows PCビルド・配布環境（旧Web証拠は参考）|`plans/04-completion-roadmap.md` (d6814191)（公開条件の計画のみ。実WebGL・CORS・WASM・配信試験なし）|未確定：実体と依存の適用証拠要|未確定：独立の入力・期待値・実行ログ要|未確定：素材別許諾と配信条件要|
|譜面と操作の正解|`tests/fixtures/stepfever-judgment-engine-node.json` (4c51c8a2), `evidence/01-E-functional-results.json` (629b8b29)（判定関数Node13PASS・E再計算13PASS。hold/同時押し/曲終了正解なし）|未確定：実体と依存の適用証拠要|未確定：独立の入力・期待値・実行ログ要|未確定：素材別許諾と配信条件要|
|VRoidの正しい身体動作|未確保：独立接地/支持脚/滑走意図ラベル＋VRM0/1モーション対（性能と身体自然さは未検証）|未確定：実体と依存の適用証拠要|未確定：独立の入力・期待値・実行ログ要|未確定：素材別許諾と配信条件要|
|音楽とダンスの同期|未確保：拍付き実音楽＋同期付き全身モーション・期待着拍（独立同期実測0件）|未確定：実体と依存の適用証拠要|未確定：独立の入力・期待値・実行ログ要|未確定：素材別許諾と配信条件要|
|足滑り・自然さ・性能|`research/source-examples/kimodo/foot_skate.py` (2e1b77c8), `research/quality-methods.md`（式の調査と局所算術再現あり。製品閾値は未設定、独立正解不足）|未確定：実体と依存の適用証拠要|未確定：独立の入力・期待値・実行ログ要|未確定：素材別許諾と配信条件要|
|独立したWindows PC検証（旧Web証拠は参考）|未確保：Playwright等の実ブラウザ環境・入力再生ログ・実VRM（Node局所試験をブラウザ成功としない）|未確定：実体と依存の適用証拠要|未確定：独立の入力・期待値・実行ログ要|未確定：素材別許諾と配信条件要|
|公開・権利監査|`research/licenses-and-compatibility.md` (be4758f3), `hyak-bgm/LICENSE.txt` (6b10969f)（取得コードMIT/Apacheと3曲生成ソースCC0の原文あり。素材本体・AI重み権利未監査）|未確定：実体と依存の適用証拠要|未確定：独立の入力・期待値・実行ログ要|未確定：素材別許諾と配信条件要|

## 後続の詳細計画との相互照合（実ファイル存在は合格と別）
- 02: `plans/02-production-roadmap.md` SHA `dc64c596a492987a1cec45bf772b8ee5e9428d3d`。素材の実体が未確保のため、各機能の採用ソース/依存/試験の全件対応は未合格。
- 03: `plans/03-verification-roadmap.md` SHA `e68f35cda08f5db56b86b861cd7cc99ab61ab695`。独立支持脚・滑走意図などの真値とWindows実行ファイル・実機試験データが不足。
- 04: `plans/04-completion-roadmap.md` SHA `4bf5e5b5f328c061f03c49806b1a0cb4c9dec789`。公開権利、モデル/曲の実体、容量・Windowsクリーン環境配布版起動が未確定。
- 01の実際のゲーム素材アセット件数：`assets/manifest.json` の `assets` 配列 0件。原典コードのサンプル/生成器は完成ゲーム用素材とは数えない。

## 完了判定と自動タスク引継ぎ規則
1. Aはこの表・実取得台帳・最新mainを見て、欠落のある機能群をB/C/Dへ割り当てる。未取得を「URLを調査済み」と置換しない。
2. BはVRM/モーション/IK/AIモデル・重みと各ライセンス・実ファイル・可能な試験を収集する。
3. Cはリズム入力/音源3曲/15譜面/効果音/自動譜面生成の実物・試験入力を確保する。
4. Dは正解データ・測定コード・権利/互換性と03/04計画との整合を実検査する。
5. EはA～Dから独立に必須成果のSHAと実体・ライセンス・局所実行ログを取得し、全件揃わなければFAILを維持する。
6. 自動タスクの `completed` は工程合格の証拠にしない。各周の検査は具体的な成果パス+SHA+実験ログ+次の不足を残す。
7. A～Eの前回定時実行で操作が0件の実例があるため、ツール0件の回は証拠が増えない失敗として集計する。未実行を合格としない。

## 今回の照合限界
上の機能群行は正本から抽出し、現存するソースマップと照合した暫定結果。02/03/04の各個別作業への完全な一対一対応は、実素材と独立正解の不足により未確定。機能を削減したり工程の合格条件を変更したりするものではない。


## 2026-12-18 A｜収集実体→後続工程の参照更新
根拠: `research/coordination/source-collection/phase01-A/sources/godot-demo-projects-4.7-6ad6167/SOURCE_MANIFEST.json`、`research/coordination/source-collection/phase01-A/evidence/20261218-godot-native-audio.json`、担当A～Dの2026-12-18最新台帳（確認main 848fc7baedc84df14cefa8f5d81c5cdffedf1c9f）。
- 02: `plans/02-production-roadmap.md` にネイティブ音源・時計・SRGL・VRM・入力・AI/保存・UI・カメラの実入力/成果候補/条件・残件を追記。
- 03: `plans/03-verification-roadmap.md` にGodot診断実入力5、13ケースの結果（12一致・1FAIL）、Dの14 hold構造とWindows音声遅延実コード、独立接地/AI/実機未取得を追記。
- 04: `plans/04-completion-roadmap.md` にMIT/各エンジン利用条件、テスト音声と配布曲の区別、Windows配布前の権利・実証ゲートを追記。
- 旧表のWeb版候補、E旧試験は歴史的証拠。今回の最新のA～D集約はA台帳末尾と source-map 新規節。最新の製品条件を変更せず、Eを再開しない。01未合格。
