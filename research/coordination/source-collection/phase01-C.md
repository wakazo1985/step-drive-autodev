# STEP DRIVE 01｜担当C 公開技術・データ収集台帳

担当以外のファイルを変更せず、実調査結果をこのファイルに蓄積する。URL発見とファイル取得・実検証は区別する。

## 2026-12-16｜SSC譜面の難易度別タイミングテスト
- 公開テスト譜面：StepFever `tests/fixtures/ssc-samples/test-per-chart-timing.ssc`、固定commit `bfc323222aae35bbc9a35c7ec2ab7ccf3d0a9268`、blob SHA `0f0fe1ae9999ecf69889ba70410176c554549ca4`。https://github.com/religa/stepfever/blob/bfc323222aae35bbc9a35c7ec2ab7ccf3d0a9268/tests/fixtures/ssc-samples/test-per-chart-timing.ssc 。原典を取得してテキスト中の譜面定義とSHAを確認。
- ライセンス：同固定版LICENSEはMIT（blob `ad2e4e0dd70d0134fa2692be492f7edc16a476d8`）。https://github.com/religa/stepfever/blob/bfc323222aae35bbc9a35c7ec2ab7ccf3d0a9268/LICENSE 。
- テスト観点：曲共通BPM/offsetと難易度別BPM・offset上書き、STOP、複数チャートをパーサが正しく保持するか。STEP DRIVEの3曲15譜面として採用済みではない。ゲーム本体/パーサの実テストは今回未実施。
- 外部参考：StepManiaのSSC形式は譜面個別のタイミング等を扱う。https://github-wiki-see.page/m/stepmania/stepmania/wiki/ssc （非公式ミラーのため原典コード検証を優先）。
- 次の調査：同時押し・ホールド始終点・liftと停止/曲終了の期待値、Web Audio時刻整合、3曲15譜面/SEの合法な実素材。


## 2026-12-16｜独立譜面検査 simfile 2.1.1（C）
- 固定版 v2.1.1（PyPI公開2023-01-08）、Git tree SHA e8f4b050280e68c8f46eff830e8f4f7a06f66842。https://github.com/garcia/simfile/tree/v2.1.1 。今回GitHub APIで原典4ファイルを取得した。
- 実装 https://github.com/garcia/simfile/blob/v2.1.1/simfile/notes/group.py blob b8b88c66d77bbdd22f0d5ba69cdba4ae17bde2bd。group_notes は join_heads_to_tails=True で列ごとに始終点を結合し、既定の RAISE_EXCEPTION で孤立始点・終点を拒否する。JOIN_ALL で同拍の異種ノーツもまとめる。ungroup_notes は逆変換。既定では結合しないので明示設定が必要。
- 外部期待値 https://github.com/garcia/simfile/blob/v2.1.1/simfile/notes/tests/test_group.py blob f0d5da54f648ca6aa2250af2c42791398f50839b。正常結合、同拍結合、異常譜面の例外、孤立ノーツの保持/除去、逆変換のテスト宣言13件を確認（実行0件）。
- 権利 https://github.com/garcia/simfile/blob/v2.1.1/LICENSE.md blob 0ad58fe28bfcc4da71e50f7c950a3494e51786c1。MIT、商用・再配布可、著作権・許諾表示保持。楽曲や外部譜面の権利は別途確認。
- 依存 https://github.com/garcia/simfile/blob/v2.1.1/setup.py blob 2d9932eef77672fa999a8b6e35cd1e17d4e76b04。Python >=3.6、msdparser~=2.0.0、fs~=2.4.15、テスト依存pyfakefs。配布パッケージはテストを除外するため原典タグから試験する。ブラウザ直接実行ではなくオフライン独立検査候補。
- 交差資料 https://docs.simfile.dev/en/main/about-simfiles.html はStepManiaが孤立始点をタップ化し終点を捨てる互換挙動を説明。https://docs.simfile.dev/en/main/reading-writing.html は付属Springtimeにも孤立終点があると報告（今回譜面自体は未取得）。https://w.atwiki.jp/iamkenzen/pages/291.html （2023-01-17）も2/3の対とLの離上を説明。別実装 https://github.com/jhaco/SMFile_Parser は変更BPMを除外する履歴があり、汎用独立検査候補としては制約あり。Issue/PR・論文の直接確認は未実施。
- 再現候補（自作の期待入力、実行未実施）：4行1小節で 2000/0101/3000/0000 は列0のbeat0→2ホールドとbeat1の列1,3同時押し。3000/0000/0000/0000 は孤立終点、2000/0000/0000/0000 は孤立始点で例外を期待。Python環境で固定版を導入し group_notes を list 化して比較する。3曲15譜面やゲームの判定実測を取得したわけではない。
- 次：固定版の依存導入と上記3入力の実行、BPM/offset独立期待値、入力切断時の離上処理。正本 ROADMAP blob 9ed58df06c531c5ab382bed6e9f5977aca71c9bb、GAME_REQUIREMENTS blob c72bf6475fd8db5e23f8f386c0bb5fcab0822114。


## 2026-12-16｜BPM変化・停止・offsetの独立期待値（C）
- simfile v2.1.1 の追加原典3件を実取得。https://github.com/garcia/simfile/blob/v2.1.1/simfile/timing/engine.py blob 319340a758f9cd6f55e04d3245a97eba6aaf5f8e、https://github.com/garcia/simfile/blob/v2.1.1/simfile/timing/tests/test_engine.py blob 65d9925054ecd4695d0e4d427eebac5c6f49ddd6、https://github.com/garcia/simfile/blob/v2.1.1/simfile/timing/tests/helpers.py blob 29fda46ab83c85828f073cc0a48bb302009e58a8。権利・依存は前節の同一固定版MIT/Python条件を参照。今回ライセンス再取得なし。
- TimingEngine.time_at / beat_at / bpm_at / hittable の実装を確認。offsetの符号は反転、STOPは同拍の判定後、DELAYは判定前、warp内部は原則判定対象外だが停止/遅延との重複例外あり。初回BPMがbeat0以外ならValueError。負BPM等の互換処理は別検証。
- 独立比較： https://github.com/stepmania/stepmania/blob/5_1-new/src/NotesLoaderSM.cpp の公開本文で負BPM/負STOPをwarpへ変換する処理を確認（ブランチ参照、固定SHA未取得）。 https://docs.simfile.dev/en/main/changelog.html では負タイミングのSM→SSC変換がNotImplementedErrorになる制約を確認。日本語のSM仕様 https://w.atwiki.jp/iamkenzen/pages/282.html でoffsetとBPM変更の表記、利用者の編集手順 https://yuisin.com/stepmania/edit_opr.html で停止・offset微調整を照合。Issue/PR・論文の直接確認は未実施。
- 局所実試験：外部テストの入力 offset=-0.009, BPM=0:120,1:150,2:200,3:300, STOP=2.5:0.5,3:0.1 を使用。JSで区間ごとの拍数×60/BPMを積算し、対象拍より前のSTOPのみ加算。外部テストの期待秒と比較した結果（浮動小数点比較用1e-9秒、製品品質閾値ではない）：[{"beat":-1,"expected":-0.491,"actual":-0.491,"pass":true},{"beat":0,"expected":0.009,"actual":0.009,"pass":true},{"beat":0.5,"expected":0.259,"actual":0.259,"pass":true},{"beat":1,"expected":0.509,"actual":0.509,"pass":true},{"beat":1.5,"expected":0.709,"actual":0.709,"pass":true},{"beat":2,"expected":0.909,"actual":0.909,"pass":true},{"beat":2.5,"expected":1.059,"actual":1.059,"pass":true},{"beat":3,"expected":1.709,"actual":1.709,"pass":true},{"beat":4,"expected":2.009,"actual":2.009,"pass":true},{"beat":1000,"expected":201.209,"actual":201.209,"pass":true}]。10/10一致。これは独立算術試験でありPython原典やゲームの実行ではない。
- 適用：譜面から秒への変換・停止境界の検証入力として利用候補。逆変換、DELAY、warp、負BPM、実音源同期、Python実行は未検証。次はwarp/DELAYの外部期待値と入力切断時の離上処理。3曲15譜面・SE取得とは別。


## 2026-12-16｜Phaser v3.90.0 ゲームパッド切断
- 原典取得3件： https://github.com/phaserjs/phaser/blob/v3.90.0/src/input/gamepad/GamepadPlugin.js blob dd14c4a5170ca00273902ed2e69fce1a04d76aa9、https://github.com/phaserjs/phaser/blob/v3.90.0/src/input/gamepad/Gamepad.js blob 3c7f64649d5b01104039719df39a848a8e2e2d14、https://github.com/phaserjs/phaser/blob/v3.90.0/package.json blob 93559b9383a2766256113efa7b8ce2953df808fc。版3.90.0、依存eventemitter3 ^5.0.1、HTML5ブラウザ、ESM配布入口dist/phaser.esm.js。タグのcommit未取得。
- package.jsonとソースヘッダはMITを明示。商用・再配布はMITの著作権・許諾表示保持が条件。ただしLICENSEとlicense.txtの取得は両方404、原文未確認につき採用保留。コード複製なし。
- startListeners は接続/切断をキューへ入れ、refreshPads は navigator.getGamepads() のnull要素をskipする。update は切断イベントをemitするが当該分岐でボタン離上を合成しない。Gamepad.update は実ボタン値を同期する。したがって切断時の押下残留を防ぐには別途入力状態の解除を検証する必要がある。実機での残留は未確認。
- 公式版別仕様 https://docs.phaser.io/api-documentation/3.90.0/event/input-gamepad-events と https://docs.phaser.io/api-documentation/3.90.0/class/input-gamepad-gamepadplugin を照合。ガイド https://phaser.io/oss/docs/phaser/concepts/input の方向ボタンと接続イベント説明も確認。日本語・英語3検索語を使用したが独立Issue/PR/論文/利用者事例は未取得。
- STEP DRIVEの試験候補（未実行）：padの左・右同時押下中に切断→両レーンのpad由来状態を解除、同レーンにキーボード押下が残る場合はその状態を保持、再接続時に古い押下を引き継がない。切断を通常のlift成功として扱うかは未決定。フォーカス喪失とpointercancelも別途検証。代替はネイティブGamepad APIで入力状態を管理する方式。Phaser全体の採用決定ではない。実行試験0件、次は独立実装と実機試験手順・ライセンス原文取得。
