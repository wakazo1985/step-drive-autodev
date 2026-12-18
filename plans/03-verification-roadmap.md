# 03 検証詳細ロードマップ（01収集中・未確定）
2026-12-18 要件改訂。正本 ROADMAP.md a5b51b9bf3451a931edee83c9e7b8c2da57763bc、GAME_REQUIREMENTS.md 7fe2d2c012bc32c3c94018611a7ba7d0be312a5b。Windows PCスタンドアロンゲームを対象とし、ブラウザゲーム・Webサイトでのプレイは対象外。01の合格までゲーム本体の制作・検証・配布は開始しない。過去のWeb用参照ソースと試験は履歴であり、Windows版の採用・合格には再評価が必要。
## 根拠
- StepFever固定commit bfc323222aae35bbc9a35c7ec2ab7ccf3d0a9268 の packages/core/src/judgment/engine.ts と packages/core/tests/judgment.test.ts、LICENSE を今回全文取得。MIT。judgeHit/checkMiss/isInHitWindow/getTimingError は秒単位とoffsetを扱う。ホールド終点の状態機械は含まれない。上流vitestの期待値は境界の参照候補であり製品閾値ではない。実行未実施。
- https://github.com/stepmania/stepmania/blob/5_1-new/src/Player.cpp は押下状態・hold独立判定・pause時の更新停止を扱う。C++コードをWindowsでのエンジン/依存/権利の適合を検証して採否決定する。固定版取得未実施。
- https://p.eagate.573.jp/game/ddr/ddrworld/howto/how_basic.html?id=mode は終点まで押す仕様。https://w.atwiki.jp/iamkenzen/pages/302.html はDDRとStepManiaの同時hold集計差・途中離上猶予の利用者解説。https://github.com/stepmania/stepmania/releases はliftとholdの区別を記載。猶予値・集計方式は未決定。
- research/quality-methods.md e1929331faacbe78fc1b2f4c47198d76c98f813c: Kimodo式の無接地ゼロ問題、UnderPressureの限定研究ライセンスと独立足圧候補。商用公開物への同梱不可、実データ未取得。
## 実行順・入力・出力・判定
|順|必須入力|試験と証拠|合格条件・修正|
|---|---|---|---|
|1|02固定版、Windows配布候補、依存lock、01権利台帳|クリーンなWindows PCで実行ファイルの初回起動・GPU/入力/音声環境・版・ハッシュ・起動ログ|再現起動、差異解消|
|2|未知の検証用3曲から実生成した15譜面、独立拍/オンセット・入力時刻列|全成功/全MISS/混合、同時押し、連打、hold始点/途中離上/終点、offset、BPM変化のイベント列|独立期待値一致、holdとlift区別、重複判定なし。猶予と得点仕様は01で確定|
|3|実音源、音声時計、4入力方式|ポーズ再開、フォーカス喪失、切断、タッチ、曲終了と結果の時刻ログ|入力固着なし、音声と判定の対応、曲終了まで結果を誤表示しない|
|4|VRM0/1実体、骨格対応、独立支持ラベル|モデル差替え、無入力両足、方向/連打/同時押し/コンボ、MISS中断と再成功の全身映像・骨格軌跡|左右支持と全身連動、接地・床・重心を独立正解で照合。無接地を滑りゼロ合格にしない|
|5|AI重み、実推論環境、実モーション、拍ラベル|推論入力出力・時間・骨格・着拍・遷移・負荷、12振付×3BPM案の実素材対応|実推論を確認、補間と区別。数値閾値は01根拠で確定、未取得は未検証|
|6|全画面、追加曲、SE、生成譜面|タイトルから再挑戦、設定保持、全身と4レーン視認、任意の追加曲の取込・解析・5難易度の譜面生成・全身AI振付生成・曲IDと演奏時刻での同期、再起動後復元、異常音源・低信頼解析と独立正解比較|必須画面・操作・素材が欠けない|
|7|失敗ログと修正版|同一入力の再実行、全既合格ケース回帰、長時間プレイ、独立E判定|未解消FAIL・未検証を合格にしない。04へ固定版と証拠を渡す|
## 未確定事項
Windows PC実機、実機ゲームパッド、独立hold期待値、独立接地データ、VRM、AI、音源・譜面が未取得または未検証。テストランナー・出力パス・数値閾値は01実取得に従い確定する。今回の成果は03計画の部分制作であり03実行ではない。


## 2026-12-16 A追記：実行済みの局所判定試験の引継ぎ（03未着手）
- 入力 fixture: tests/fixtures/stepfever-judgment-engine-node.json SHA 4c51c8a2dc130cceda43dede159d5d2471f039f4。上流固定commit bfc323222aae35bbc9a35c7ec2ab7ccf3d0a9268、関数judgeHit/checkMiss/isInHitWindow/getTimingError。Node実行13件PASS、Eの独立算術再計算13件PASS（evidence/01-E-functional-results.json SHA 629b8b292bcfbf6fd175ac54066e4e8a58f5bcb7）。**これは03総合検証ではなく01の技術候補検査**。
- 01で未確保の検証入力: 3実音源、15譜面、同時押しとhold始終点・早離上の独立期待値、複数VRMモデル、左右支持/接地/意図的滑走の独立ラベル、実モーション、AI実推論、ゲームパッド/タッチ実機、Windows実行ファイル起動・ローカル曲取込。すべてUNVERIFIEDとし、局所13件の成功だけでPASSにしない。
- 音源候補の生成スクリプト3曲とCC0原文の取得は進行したが、生成WAVハッシュ・拍の実測と画面同期は未実施。03の数値閾値は独立根拠取得まで未確定。


## 2026-12-18 A｜局所診断・独立試験引継ぎ（03未着手）
根拠: `research/coordination/source-collection/phase01-A/sources/godot-demo-projects-4.7-6ad6167/SOURCE_MANIFEST.json`、`research/coordination/source-collection/phase01-A/evidence/20261218-godot-native-audio.json`、担当A～Dの2026-12-18最新台帳（確認main 848fc7baedc84df14cefa8f5d81c5cdffedf1c9f）。
- 13診断ケース・実入力音声5件・再現runner、Linux headless実行12一致/1不一致（元loaderの壊れたWAVでnull例外）。WAV PCM、MP3、Vorbis、破損、OpusをWindows配布候補で再試験し、異常時のUI/状態保全、音源の長さ/曲ID保持を確認。局所診断の閾値は製品判定に流用しない。
- 物理時計：D XJAudioLatencyTester上流.NET Framework 4.8/NAudio 2.2.1を補完しWindowsでWASAPI/WinMMの往復遅延を測定。実出力/映像/入力の遅延は分離、別音声デバイス・可変BPM/長時間/ポーズ・配布版で照合。往復値を出力遅延と誤認しない。
- C SRGLはhold離上/再押下が欠落、Gamepads.js切断/再接続2FAIL。Dの14ケースは構造のみ合格なのでWindows実装で独立期待値と再実行し、4レーン同時押し・曲終了・得点を追加。
- B VRMA実再生未検証、Godot-VRM stub、UniVRMのPlayer選択不足。D GroundLink実測左右荷重・滑走意図未取得。AI実推論、3曲×5難易度、実VRM/カメラ・映像・接地・操作全体が未検証。独立データと実行版が揃うまで03合格不可。
