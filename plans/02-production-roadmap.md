# 02 制作詳細ロードマップ（01収集中・採用未確定）

2026-12-16 A。正本 ROADMAP.md 9ed58df06c531c5ab382bed6e9f5977aca71c9bb、GAME_REQUIREMENTS.md c72bf6475fd8db5e23f8f386c0bb5fcab0822114。01合格まで実装禁止。

## 実取得根拠
- research/source-examples/stepfever/conductor.ts blob 10a041bf3517c2efedb8b6d2f1bc694bc944e6f6、上流 religa/stepfever commit bfc323222aae35bbc9a35c7ec2ab7ccf3d0a9268。MIT (既存 research/source-examples/stepfever/LICENSE)。core 0.1.0、TypeScript ESM、valibot ^1.0.0、tsc/vitest。依存固定と実行未確認。
- 静的検査 [["audio clock",true],["pause resume",true],["miss callback",true],["success callback",true]]。実行試験0。Conductor.handleRelease は lift 専用でホールド終点の保証なし。isComplete は全ノーツ処理済みであり曲終了とは異なる。update は全ノーツ走査、負荷未測定。
- 音声時計: https://www.w3.org/TR/2021/REC-webaudio-20210617/ と https://developer.mozilla.org/en-US/docs/Web/API/AudioContext/getOutputTimestamp 、https://github.com/WebAudio/web-audio-api/issues/2461 （2026-04-02 Firefox時計更新粒度の報告）。https://developer.mozilla.org/ja/docs/Games/Techniques/Audio_for_Web_Games 。音声出力時刻と描画時刻を区別し、未開始のゼロ時刻・ブラウザ差を検査。固定遅延閾値なし。
- VRM候補 research/technical-evidence-vrm-dance.md blob 38005039b981b2f9a9be36ca97e74a76e884b1f2。足滑り候補 research/quality-methods.md blob 2443810281817e37e8710d6cd369633944e799d1。両者採用未確定。

## 作業順・入力・出力・検査（暫定、パスは設計候補）
|順|入力・依存|制作成果候補|局所合格条件と失敗時対応|
|---|---|---|---|
|1|固定依存・MIT原文・ブラウザ環境|package/lock、起動手順|固定版でビルド・起動、失敗時依存解決|
|2|実曲3件、拍・15譜面、パーサと正解|src/chart、assets manifest|全譜面読込・BPM/offset/hold整合、異常譜面拒否|
|3|Conductor候補、音声実装、入力正解|src/rhythm、src/audio、src/input|方向/D F J K/ゲームパッド/タッチ、同時押し、hold、採点、ポーズ復帰を入力列で照合。holdと曲終了の欠落は別実装候補を収集してから補う|
|4|VRM0/1実体、three-vrm固定依存|src/avatar|全身表示・差替え、骨格欠落を検出|
|5|左右支持ラベル、全身モーション、変換実装|src/dance|無入力両脚待機、方向/連打/同時押し/コンボ、MISS中断と再成功、床と重心を映像・独立データで照合|
|6|AI実コード・重み・権利・推論環境|src/inference|実入力→実推論→骨格出力。未取得なら着手不可、補間をAIと呼ばない|
|7|音源追加・拍解析コード・正解、SE、画面素材|src/library、src/ui|曲追加・自動譜面、全画面遷移、音量、補正、全身と4レーン視認、結果再挑戦|
|8|上記全成果と実入力|02局所試験ログ・版固定|実曲・VRM・入力で開始から結果まで、成功/MISS/再成功、失敗修正と回帰。03へ独立試験入力を渡す|

未取得: VRM実体、AI重み、実モーション、3曲/SE、15譜面、独立正解、全依存、03/04計画。現段階では詳細計画の部分成果であり01合格ではない。次回は判定/ホールド実装と固定テストを取得して実行可能性を補う。


## 2026-12-16 A実取得に基づく追記（01中・02着手禁止）
- 4レーン判定候補の上流 StepFever JudgmentEngine: research/source-examples/stepfever/judgment-engine.ts (blob 99c2830eb34a2bf10b7f3613c155074f9e408846), MIT。Node.js 22.16.0 / TypeScript変換後に実関数13件を実行し13件PASS。tests/fixtures/stepfever-judgment-engine-node.json (4c51c8a2dc130cceda43dede159d5d2471f039f4)。Eの別方式再計算 evidence/01-E-functional-results.json。hold終点・同時押し・曲終了・ブラウザ時計・製品独自品質閾値は未検証、開発採用は未確定。
- 音楽3曲の候補：research/source-examples/hyak-bgm/{hyak_synth.py,build_track_ep1_fullver.py,build_track_ep4_fullver.py,build_track_ep5_fullver.py}（固定上流commit 0ec68c92558fe2cb3007d74b932ca0947bde3cb1, CC0 LICENSE同ディレクトリ）。宣言BPM 180/200/210、生成実行にPython/NumPy/SciPyが必要。**WAV/MP3実体は0件**。コード収集を楽曲3曲取得合格に数えない。
- 02の具体的音楽受入手順（01の残件）：固定ソースを権利に従い取得→依存版・生成実行ログ・WAVファイルハッシュ・実曲長と拍を記録→合法配布先を確定→各曲5譜面・独立時刻入力と判定結果を確保してから02実装を開始。03/04計画は存在するが独立試験と権利条件の補完が必要。
