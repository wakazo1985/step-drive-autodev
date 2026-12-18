# 02 制作詳細ロードマップ（01収集中・採用未確定）

2026-12-18 要件改訂。正本 ROADMAP.md a5b51b9bf3451a931edee83c9e7b8c2da57763bc、GAME_REQUIREMENTS.md 7fe2d2c012bc32c3c94018611a7ba7d0be312a5b。Windows PCスタンドアロンゲームを対象とし、ブラウザゲーム・Webサイトでのプレイは対象外。01の合格までゲーム本体の制作・検証・配布は開始しない。過去のWeb用参照ソースと試験は履歴であり、Windows版の採用・合格には再評価が必要。

## 2026-12-18 PC向けの未採用候補
- [Godot Windows出力](https://docs.godotengine.org/en/stable/tutorials/export/exporting_for_windows.html)・[Godot音声同期](https://docs.godotengine.org/en/stable/tutorials/audio/sync_with_audio.html)・[godot-vrm](https://github.com/V-Sekai/godot-vrm)、[UniVRM](https://github.com/vrm-c/UniVRM)などを01で比較し、VRM0/1・ローカル音源/AI推論・配布版の実取得/起動試験・ライセンスで選ぶ。採用済みではない。
- [librosa](https://github.com/librosa/librosa)、[Essentia](https://github.com/MTG/essentia)、[EDGE](https://github.com/Stanford-TML/EDGE)等を、任意楽曲の拍・オンセット・曲構造→5難易度譜面とAI骨格出力→共通時刻同期の候補として実取得・検証する。Windows推論・合法重み・VRM変換を確認。

## 実取得根拠（旧環境での履歴・PCへの採用未確定）
- research/source-examples/stepfever/conductor.ts blob 10a041bf3517c2efedb8b6d2f1bc694bc944e6f6、上流 religa/stepfever commit bfc323222aae35bbc9a35c7ec2ab7ccf3d0a9268。MIT (既存 research/source-examples/stepfever/LICENSE)。core 0.1.0、TypeScript ESM、valibot ^1.0.0、tsc/vitest。依存固定と実行未確認。
- 静的検査 [["audio clock",true],["pause resume",true],["miss callback",true],["success callback",true]]。実行試験0。Conductor.handleRelease は lift 専用でホールド終点の保証なし。isComplete は全ノーツ処理済みであり曲終了とは異なる。update は全ノーツ走査、負荷未測定。
- 音声時計: https://www.w3.org/TR/2021/REC-webaudio-20210617/ と https://developer.mozilla.org/en-US/docs/Web/API/AudioContext/getOutputTimestamp 、https://github.com/WebAudio/web-audio-api/issues/2461 （2026-04-02 Firefox時計更新粒度の報告）。https://developer.mozilla.org/ja/docs/Games/Techniques/Audio_for_Web_Games 。音声出力時刻と描画時刻を区別し、旧Web向け参考。PCでは採用エンジンの音声時計・出力遅延を独立検査。固定遅延閾値なし。
- VRM候補 research/technical-evidence-vrm-dance.md blob 38005039b981b2f9a9be36ca97e74a76e884b1f2。足滑り候補 research/quality-methods.md blob 2443810281817e37e8710d6cd369633944e799d1。両者採用未確定。

## 作業順・入力・出力・検査（暫定、パスは設計候補）
|順|入力・依存|制作成果候補|局所合格条件と失敗時対応|
|---|---|---|---|
|1|Windows PCエンジン候補・固定依存・権利・推論環境|エンジン設定・依存固定・Windows実行ファイルビルド/起動手順|固定版でWindows実行ファイルをビルド・起動、失敗時依存解決|
|2|任意のローカル楽曲・解析/譜面生成コード・検証曲3件と独立拍時刻|音声取込、解析、5難易度生成、曲ID/保存、共通時間データ|検証用3曲から15譜面を実生成して読込・拍/BPM/offset/hold整合、低信頼/異常入力処理、再起動後に復元|
|3|Conductor候補、音声実装、入力正解|src/rhythm、src/audio、src/input|方向/D F J K/ゲームパッド/タッチ、同時押し、hold、採点、ポーズ復帰を入力列で照合。holdと曲終了の欠落は別実装候補を収集してから補う|
|4|VRM0/1実体、採用候補のPC用VRM固定依存|src/avatar|全身表示・差替え、骨格欠落を検出|
|5|左右支持ラベル、全身モーション、変換実装|src/dance|無入力両脚待機、方向/連打/同時押し/コンボ、MISS中断と再成功、床と重心を映像・独立データで照合|
|6|音響特徴・AI実コード・重み・権利・Windows推論環境|曲別AI振付生成・骨格出力・VRM変換・曲ID/演奏時刻との連携|持込楽曲→実推論→全身骨格→VRM適用と音楽同期。入力成功/MISSの切替を確認。未取得なら着手不可、補間をAIと呼ばない|
|7|音源追加・拍解析コード・正解、SE、画面素材|src/library、src/ui|楽曲取込→自動譜面・AI振付生成→選曲、全画面遷移、音量、補正、全身と4レーン視認、結果再挑戦|
|8|上記全成果と実入力|02局所試験ログ・版固定|Windows実行ファイルで持込楽曲→生成・VRM・入力で開始から結果まで、成功/MISS/再成功、失敗修正と回帰。03へ独立試験入力を渡す|

未取得: VRM実体、AI重み、実モーション、3曲/SE、15譜面、独立正解、全依存、03/04計画。現段階では詳細計画の部分成果であり01合格ではない。次回は判定/ホールド実装と固定テストを取得して実行可能性を補う。


## 2026-12-16 A実取得に基づく追記（01中・02着手禁止）
- 4レーン判定候補の上流 StepFever JudgmentEngine: research/source-examples/stepfever/judgment-engine.ts (blob 99c2830eb34a2bf10b7f3613c155074f9e408846), MIT。Node.js 22.16.0 / TypeScript変換後に実関数13件を実行し13件PASS。tests/fixtures/stepfever-judgment-engine-node.json (4c51c8a2dc130cceda43dede159d5d2471f039f4)。Eの別方式再計算 evidence/01-E-functional-results.json。hold終点・同時押し・曲終了・Windows PC実音声時計・製品独自品質閾値は未検証、開発採用は未確定。
- 音楽3曲の候補：research/source-examples/hyak-bgm/{hyak_synth.py,build_track_ep1_fullver.py,build_track_ep4_fullver.py,build_track_ep5_fullver.py}（固定上流commit 0ec68c92558fe2cb3007d74b932ca0947bde3cb1, CC0 LICENSE同ディレクトリ）。宣言BPM 180/200/210、生成実行にPython/NumPy/SciPyが必要。**WAV/MP3実体は0件**。コード収集を楽曲3曲取得合格に数えない。
- 02の具体的音楽受入手順（01の残件）：固定ソースを権利に従い取得→依存版・生成実行ログ・WAVファイルハッシュ・実曲長と拍を記録→合法配布先を確定→検証用各曲の自動生成5譜面・曲別AI振付・独立時刻入力と判定結果を確保してから02実装を開始。03/04計画は存在するが独立試験と権利条件の補完が必要。


## 2026-12-18 A｜PCネイティブ取得成果による詳細追記（02未着手）
根拠: `research/coordination/source-collection/phase01-A/sources/godot-demo-projects-4.7-6ad6167/SOURCE_MANIFEST.json`、`research/coordination/source-collection/phase01-A/evidence/20261218-godot-native-audio.json`、担当A～Dの2026-12-18最新台帳（確認main 848fc7baedc84df14cefa8f5d81c5cdffedf1c9f）。
|作業順候補|実入力・依存|成果候補・検査ゲート|
|---|---|---|
|1 エンジン選定|Godot4.7デモGDScript MIT、B Godot-VRM/UniVRM、Windows対応資料・依存|Windowsで両VRM版/VRMA、AIローカル推論・音源・入力・配布を同時実証するまで採用未確定。Godot VRMA stub、Unity Playerファイル選択FAILを解消|
|2 音源取込・時刻|runtime loader、Conductor、OneEuroFilter、合成WAV/MP3/Vorbisと破損/Opus入力|正常拡張子/内容を検証、null時の状態保全とエラーUI、共通曲時刻・offset・pause/resume/可変BPM。Linux局所12/13、Windows実音声と修正ルート再試験が必要|
|3 譜面と入力|C SRGL .NET 6ファイル・simfile候補、D hold14 fixture|4レーン/同時押し/hold離上・再押下/コンボ/曲終了/切断復帰の実コード・期待値・Windows入力試験。単一キー公式デモはそのまま不可|
|4 楽曲解析→生成→保存|実音源3曲・独立BPM/拍/オンセット、解析ライブラリ・難易度生成/ID/保存実体（未確保）|任意曲→5難易度→曲ID/時間で音源・譜面・AIを保存、再読込/再解析。正解15譜面/AI推論が用意できるまで方式未確定|
|5 全身ダンス/画面|BのVRMA2件/姿勢fixture、CのGDQuest・Phantom Camera、Dの接地評価|VRM実モデル、VRMA変換、方向・待機・連打・MISSと独立支持脚データ、視認性・独自UI/背景/カメラを確保してから制作|
01未合格。原本まだ依存の一部と局所試験のみ。
