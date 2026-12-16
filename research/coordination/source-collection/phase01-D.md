# STEP DRIVE 01｜担当D 公開技術・データ収集台帳

担当以外のファイルを変更せず、実調査結果をこのファイルに蓄積する。URL発見とファイル取得・実検証は区別する。

## 2026-12-16｜独立接地ラベルを持つ公開データセットの候補
- 原典：Virginia Tech `vt-vl-lab/footskate_reducer` `DATASET.md`、固定commit `1bf72e52838a2629e59128d6a49025077303b799`、blob SHA `6aa6f05071f5a5c04bcfd5357adc7f1472653e37`。https://github.com/vt-vl-lab/footskate_reducer/blob/1bf72e52838a2629e59128d6a49025077303b799/DATASET.md 。GitHub原文とSHA確認済み。
- データ定義：左つま先・左かかと・右つま先・右かかとの4位置、接地=1、非接地=0、未注釈=-1。テスト用の独立接地ラベルとOpenPose出力を説明。公開ダウンロード先は同文書のGoogle Drive/VTサーバー。アーカイブの実ダウンロードと内部検査は未実施。
- 用途：VRoidダンスの交互支持足、床接地、足滑り検証のラベル候補。意図的な滑走と通常接地の区別が付与されていることは未確認。
- 権利：この固定版のGitHubルートに`LICENSE`ファイルを確認できず、文書はHuman3.6M由来映像の再配布制約を明記している。従ってコード/動画/ラベルの商用利用・同梱は未確認として扱い、GitHubへデータ本体を複製しない。
- 次の調査：接地ラベルの実アーカイブ検査、意図的滑走の独立真値、データの利用条件/再配布権利、ダンス/BPM同期に使える別の独立データ。


## 2026-12-16｜ブラウザ入力遅延の分解・計測漏れ
- 原典固定commit 94b3b4bced9d63b4ff6bfb8290bf1f505daa00bb（2026-11-09）。https://raw.githubusercontent.com/GoogleChrome/web-vitals/94b3b4bced9d63b4ff6bfb8290bf1f505daa00bb/src/attribution/onINP.ts と https://raw.githubusercontent.com/GoogleChrome/web-vitals/94b3b4bced9d63b4ff6bfb8290bf1f505daa00bb/src/onINP.ts、LICENSE、package.json の4原文を取得。package version 6.2.3、license Apache-2.0、runtime dependencies {}。ライセンス原文冒頭:                                   Apache License                            Version 2.0, January 2004                   。コードの複製は今回行わない。
- W3C 2026-12-13 Working Draft https://www.w3.org/TR/event-timing/ と日本語 https://developer.mozilla.org/ja/docs/Web/API/PerformanceEventTiming 、イベント分類 https://developer.mozilla.org/en-US/docs/Web/API/PerformanceEventTiming/interactionId を比較。入力待ち・同期ハンドラ処理・次描画待ちを分ける。durationは8ms丸め、標準104ms以上の報告、web-vitals既定40msのため高速イベントの全数計測には不適。ゲームパッドのポーリングは別計測が必要。INPはゲームの合格閾値ではない。
- 失敗事例 https://github.com/GoogleChrome/web-vitals/issues/788 （2026-08-24、closed、PR #789）：同じ描画グループの先行イベントで負の入力遅延が生じる。固定版の attribution/onINP.ts は Math.max で開始時刻、Math.min で処理終了を補正。同期モーダル問題 #492 もコード内に記載。合成入力では物理入力時刻差を再現できないという報告あり。
- 局所JS算術試験（上流TS実行ではない）: [{"input":[100,90,110,32],"expected":[0,10,22],"actual":[0,10,22],"pass":true},{"input":[100,105,140,32],"expected":[5,27,0],"actual":[5,27,0],"pass":true},{"input":[100,105,110,32],"expected":[5,5,22],"actual":[5,5,22],"pass":true}]。単位ms、入力順 startTime, group.processingStart, group.processingEnd, duration、出力順 inputDelay, processingDuration, presentationDelay。3件中3件一致。実ブラウザ、VRM描画、物理入力から画面発光までの測定は未実施。STEP DRIVEでは全入力ログと音声時計・描画フレームを突合し、物理入力/画面は外部撮影等で独立測定する候補。次はゲームパッド timestamp と高速度撮影の正解取得法を調査。品質閾値は未確定。


## 2026-12-16｜ゲームパッド観測欠落と独立試験候補
- W3C Gamepad 原典 index.html 全文104601文字取得。固定commit ee8c1dd960618d4f2c18e53d8e0854bc45fa2817（2026-11-19）。https://github.com/w3c/gamepad/blob/ee8c1dd960618d4f2c18e53d8e0854bc45fa2817/index.html 。timestamp はデータ更新の高分解能時刻で物理スイッチ時刻ではない。仕様の複製権利は未確認のため原文を同梱しない。
- WPT固定commit 5141ef60b747c10413752b1768317c30788b1d0a（2026-12-16）。https://github.com/web-platform-tests/wpt/blob/5141ef60b747c10413752b1768317c30788b1d0a/gamepad/getgamepads-polling-manual.html （blob 4330fec5a59340856ed24d37849f4896c0b584c6）と同ディレクトリ events-manual.html（blob cbade65a8fbd8e51e840981cda9aa0a13c4f9d2e）を全文取得。前者は15ms setInterval で navigator.getGamepads() の非null検出、後者は接続・切断イベントのindex一致をassert。依存 /resources/testharness.js, testharnessreport.js、実ゲームパッドとブラウザが必要。遅延試験ではない。LICENSE.md全文取得、BSD-3-Clause、商用・再配布可（著作権表示・条件・免責保持、無断推薦禁止）。今回は原典を複製しない。
- 比較資料： https://developer.mozilla.org/ja/docs/Web/API/Gamepad/timestamp （2024-07-29更新、対応記述に矛盾あり）、https://joycheck.github.io/joycheck/docs/controller-polling-rate.html （rAF観測の限界）、https://solasu.pages.dev/input-diagnostics/ （物理遅延の測定不可）、https://bugzilla.mozilla.org/show_bug.cgi?id=2055749 （timestamp更新の不安定報告、最終INVALID、現行Firefoxの確定不具合とはしない）、https://www.setupcheck.tech/en/tools/controller-polling-rate-test （更新間隔と物理ポーリングを区別）。利用者実測値の独立再現・論文照合は未実施。
- 局所JS合成試験（上流実行ではない）：[{"name":"短押し消失","samples":[0,16.667],"events":[{"t":5,"v":true},{"t":10,"v":false}],"expected":[false,false],"actual":[false,false],"pass":true},{"name":"長押し検出","samples":[0,16.667,33.333],"events":[{"t":5,"v":true},{"t":25,"v":false}],"expected":[false,true,false],"actual":[false,true,false],"pass":true},{"name":"同一timestampでも状態変化","samples":[0,1],"events":[{"t":0.5,"v":true}],"expected":[false,true],"actual":[false,true],"pass":true}]。単位ms。3件の期待状態列と一致。3件目は同一timestampを仮定して状態列のみ比較したモデルで、実timestampの再現ではない。短押しが観測間に完結すれば状態ポーリングでは消失する反例。STEP DRIVEではtimestampだけで更新を捨てず状態差も確認し、実機で短押し・同時押し・切断・復帰を測る。rAF間隔と物理入力から画面までの遅延を別指標にする。品質閾値未設定。
- 未確認：実機WPT、物理入力と画面の独立測定、実VRM負荷下の観測欠落、仕様文書の再配布条件。次は外部光学計測の公開実装と校正データを取得する。


## 2026-12-16｜外部光学計測と入力遅延の測定境界
- Open-Source-LDAT 固定commit 8e0173e42369316ef7b38d9b7735b61706cdbbb2 (2026-02-21)。https://github.com/S4N-T0S/Open-Source-LDAT/tree/8e0173e42369316ef7b38d9b7735b61706cdbbb2 。固定rawの src/main.cpp (69100文字), include/config.h (5343), platformio.ini (1125), LICENSE (35149) 全文取得。fastAnalogRead と明暗閾値による検出ループ、warmup timeout、設定のOLED由来閾値を確認。GPL-3.0原文とヘッダの3以降許諾を確認。商用利用可能だが配布時GPL条件・対応ソース等が必要。今回は複製せず外部測定器候補とする。Teensy 4.1、Arduino/PlatformIO、Adafruit GFX/SSD1306、Bounce2、光センサー、物理マウス経路が必要。依存版はiniで固定されていない。SDログ既定無効。ブラウザ内で動くコードではない。物理マウスを省くDirectモードはマウス内部遅延を含まない。ゲームパッド・タッチの物理入力計測への適合は未確認。
- 実利用者報告 https://github.com/S4N-T0S/Open-Source-LDAT/issues/1 は測定後メニューに戻れずリセットが必要だった事例とログ要望、https://github.com/S4N-T0S/Open-Source-LDAT/issues/2 は直接HID方式のゲーム内利用要望とマウス個体遅延の問題。API本文取得済み、修正の実機再現は未実施。
- 比較： https://github.com/OSRTT/OSLTT と https://github.com/OSRTT/OSLTTDocs/blob/main/index.md は外部トリガ・音声測定・生データ保存の候補。https://github.com/jtl06/BLT はSTM32、光センサー、マイク入力とUSB起点を区別する候補。https://sid.onlinelibrary.wiley.com/doi/full/10.1002/jsid.1104 は高速度撮影の時間分解能と手作業解析の限界を説明。https://docs.nvidia.com/holoscan/sensor-bridge-e2e-latency-tool/performance/limitations は光検出器自体の応答と固定位置の重要性を説明。比較候補はWeb本文確認のみ、固定版・権利原文・実機未確認。日本語・英語・校正限界の3検索を実施したが日本語独立資料は今回確保できず。
- 局所JS算術試験（合成フレーム差、上流ファームウェア実行ではない）: [{"fps":240,"n":3,"expected":12.5,"actual":12.5,"pass":true},{"fps":120,"n":3,"expected":25,"actual":25,"pass":true},{"fps":1000,"n":3,"expected":3,"actual":3,"pass":true}]。単位ms。撮影のフレーム間隔は240fpsで約4.167ms、120fpsで約8.333ms。両イベントを最初の観測フレームで記録する理想条件では差の量子化誤差は1フレーム未満だが露光・ローリングシャッター・可変fps・検出閾値は別途校正が必要。STEP DRIVEでは入力起点、画面上の測定位置、明暗閾値、表示モード、VRM負荷、欠測を記録し、ブラウザログと外部測定を区別する。合格閾値は設定しない。機材購入なし、物理計測・ファームウェアビルド・実ブラウザ試験未実施。次は既存カメラで使えるフレーム時刻解析と音声/映像同期の校正資料を調査。
