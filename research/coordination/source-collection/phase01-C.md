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


## 2026-12-16｜Phaser v3.90.0 タッチ中断とMIT原文
- 固定版原典4件をGitHub APIで実取得。https://github.com/phaserjs/phaser/blob/v3.90.0/src/input/touch/TouchManager.js blob 59b5711387b7fd0a7ca3abacaff971bb1668b1aa、https://github.com/phaserjs/phaser/blob/v3.90.0/src/input/Pointer.js blob b8bceded9b6134691072b9603dbb62fbe9dce387、https://github.com/phaserjs/phaser/blob/v3.90.0/src/input/InputManager.js blob a2f94ff586744f4bfc7e54631e48a2d594593f44。
- 前節のライセンス取得失敗を別パスで解消。https://github.com/phaserjs/phaser/blob/v3.90.0/LICENSE.md blob 48792fed249c6ac1ef1b491f4b22dc8f30af7c12。MIT原文で商用・改変・再配布可、著作権と許諾表示の保持が条件と確認。依存は前節のeventemitter3等、ブラウザDOM。タグのcommitは未取得、blobは確認済み。コード複製なし。
- TouchManagerのonTouchCancel/onTouchCancelWindowはdefaultPreventedとenabledを確認してmanagerへ転送。InputManagerはchangedTouchesのidentifierとactiveなpointerを照合してtouchcancelを呼ぶ。Pointer.touchcancelはbuttons=0、primaryDown=false、wasCanceled=true、active=falseにする。通常離上とキャンセルを区別する情報がある。
- 公式版別設定 https://phaser.io/oss/docs/api-documentation/3.90.0/typedef/types-core ではinput.activePointers既定1、windowEvents既定true。4点同時操作候補はactivePointers=4。https://docs.phaser.io/api-documentation/3.90.0/class/input-touch-touchmanager と照合。独立資料 https://developer.mozilla.org/ja/docs/Web/API/Element/touchcancel_event と https://developer.mozilla.org/ja/docs/Web/API/Element/pointercancel_event は画面回転・ジェスチャー・同時入力上限等による中断を説明。過去の修正事例 https://github.com/phaserjs/phaser/blob/master/changelog/v3/3.18/CHANGELOG-v3.18.md はiOSドック操作による押下残留をwindowのtouchcancel監視で修正したと記録（変更履歴本文、個別Issue/PR未取得）。
- STEP DRIVEへの適用候補：4指を別identifierで押下→4レーン有効、1指cancel→その指由来のレーンのみ解除、残り3指維持、全cancel→全タッチ由来解除、領域外離上→残留なし、同レーンのキーボード入力は維持。キャンセルを通常LIFT成功にするかは未決定。代替はネイティブPointer Eventsとpointer capture。実機・ブラウザ実行試験0件、論文・個別Issue/PR未確認。採用確定ではない。次は4点同時入力の実機/ブラウザ試験と音源・譜面素材の確保。


## 2026-12-16｜Kenney Interface Sounds 1.0
- 新規課題：選曲・決定・戻る・成功/MISS用SE候補。公式 https://kenney.nl/assets/interface-sounds は2020年公開1.0、100素材、CC0と明記。作者自身の配布 https://opengameart.org/content/interface-sounds （2020-02-26）も100 OGG、音量正規化、CC0、任意クレジットと確認。商用・再配布候補。個別ファイルの権利原文はZIP取得後照合する。
- 具体的ファイル候補：confirmation_001.ogg、error_001.ogg、click_001.ogg、back_001.ogg、tick_001.ogg。第三者一覧 https://gamerankreport.com/assets/kenney-interface-sounds （2026-12-09更新）および日本語資料 https://pixelartvfx.com/ja/audio-scenes/ で照合。後者のconfirmation_001は0.29秒と掲載、実測ではない。第三者の再加工版は原典と同一視しない。
- 取得経路： https://github.com/Mcamento8/open-game-sfx-index/blob/main/SOURCES.md が掲載する公式ZIP https://kenney.nl/media/pages/assets/interface-sounds/fa43c1dd4d-1677589452/kenney_interface-sounds.zip 。今回 curl -L --max-time 15 -f -o /tmp/kenney_interface.zip を実行したが exit 6: Could not resolve host: kenney.nl。実音源取得0、デコード試験0、SHA未取得。ZIPの固定ハッシュ未確認。依存候補はOGG Vorbis対応デコーダ/Web Audio、ブラウザ実機未確認。
- 次：作者配布の別経路からZIPを取得し、ライセンス同梱文、各音源SHA256、ffprobeで長さ・サンプルレート・チャンネル、ブラウザdecodeAudioData、連打・同時発音と曲/SE別音量を検証。成功/MISSへの割当は候補で採用未確定。3曲15譜面は別途必要。Issue/PR/論文・実利用者の独立動作例は未確認。検索語3種、実ダウンロード試行1件失敗。バイナリ複製なし。


## 2026-12-16｜Kenney SE代替取得・実バイト確認
- https://github.com/hipdiscovery/Free-Sound-Effects/blob/master/catalog.json blob 0576b5a7f9e32acd9253295fa848ea4684b768f6 を取得。作者の配布 https://opengameart.org/content/interface-sounds と第三者の検証記録 https://github.com/hipdiscovery/Free-Sound-Effects/blob/master/docs/SOURCES.md （2026-10-20確認）、https://www.enginesofcreation.gold/marketplace/kenney-interface-sounds を照合。後者の公開ZIP SHA256は f2193d072726d6758a5f7871b2dcc54dcce0d5c35c6f0a62f92549b327c81232（今回実測なし）。
- https://github.com/hipdiscovery/Free-Sound-Effects/blob/master/licenses/kenney-interface.txt blob 1fc5acf8243a8ac899403e7297f8c5efdc4258f2 を実取得。Kenney 1.0、2020-02-11、CC0、商用可、任意クレジット。第三者保存の原文であり公式ZIPとの直接照合は未実施。licenses/kenney-interface-review.json は404。
- 個別OGGは同リポジトリ audio/kenney-interface/ 以下。UTF-8取得はINVALID_ARGUMENT 400、base64指定で再試行。実結果（bytesは復号バイト数、oggは先頭4バイト、sha256/duration/channelsはカタログ値で独立実測ではない）：[{"file":"back_001.ogg","sha":"06c5e72c4fd2773438de35ce26bd90caad730031","bytes":6997,"expected":6997,"ogg":"OggS","sha256":"07db973f79f6ae0f2edc34561e7592e24d0577455919fb602cb8ecc0da991dcf","duration":0.063878,"channels":1},{"file":"click_001.ogg","sha":"7ca77c7186126ce177640aad0c7ccc4c59bf4446","bytes":4876,"expected":4876,"ogg":"OggS","sha256":"ccfb7fa0cccdd9faec0eb16033c732b1e308d139d80f799161495d58f7adcdb9","duration":0.100023,"channels":1},{"file":"confirmation_001.ogg","sha":"78f119c626bd8e9c18a19c0c9175d3e37d3a7a22","bytes":8968,"expected":8968,"ogg":"OggS","sha256":"063564703b6094d70718a3e787a55cc9141611e4ecd6b6637f8828f79b4a8c3a","duration":0.289841,"channels":1},{"file":"error_001.ogg","sha":"c146db9a36b6809c5d05e02df34039d52627a72f","bytes":7373,"expected":7373,"ogg":"OggS","sha256":"46e67425d16339772e8d328fb36a49426c9467418686e11beeb71ff84b0f6433","duration":0.164558,"channels":2},{"file":"tick_001.ogg","sha":"e5827a019cab63151000cc06e581c1ea53ef1e6a","bytes":4497,"expected":4497,"ogg":"OggS","sha256":"9d057b918024c787bbe6c00beed13a7ef72a3fa0c259add3cef36582792f4230","duration":0.02322,"channels":1}]。
- 適用候補：決定、MISS、クリック、戻る、拍確認。依存はVorbis対応Web Audioデコーダ、ブラウザ実機未確認。第三者利用例 https://github.com/ishaanrajiv/snake-rs/blob/main/CREDITS.md はKenney素材をWAVに変換して使用と記載（実動作未確認）。固定commit未取得、blob固定。独立SHA256・音声デコード・試聴・論文/Issue/PR・3曲15譜面は未確認。次はハッシュ実測とデコード、楽曲候補。バイナリの対象repoへの複製なし。


## 2026-12-17｜SE実バイトのOgg構造・CRC・再生時間検査
- 前節の同一配布経路から5音源をBase64で再取得し、RFC 3533 (2003-05) https://www.rfc-editor.org/rfc/rfc3533 と https://wiki.xiph.org/VorbisStreamLength の仕様に従い、局所JSでページ境界、CRC（多項式0x04c11db7）、識別ヘッダー、終端granule、論理ストリーム数を検査。単一ストリームのgranule/rateを算出。日本語参考 https://openanyfile.org/ja/viewers/ogg-inspector 。連結・開始トリムの一般化は未検証。
- 実測結果: [{"file":"back_001.ogg","sha":"06c5e72c4fd2773438de35ce26bd90caad730031","bytes":6997,"rate":44100,"ch":1,"granule":2817,"seconds":0.06387755102040817,"pages":3,"crcBad":0,"eos":true,"streams":1},{"file":"click_001.ogg","sha":"7ca77c7186126ce177640aad0c7ccc4c59bf4446","bytes":4876,"rate":44100,"ch":1,"granule":4411,"seconds":0.10002267573696146,"pages":3,"crcBad":0,"eos":true,"streams":1},{"file":"confirmation_001.ogg","sha":"78f119c626bd8e9c18a19c0c9175d3e37d3a7a22","bytes":8968,"rate":44100,"ch":1,"granule":12782,"seconds":0.28984126984126984,"pages":4,"crcBad":0,"eos":true,"streams":1},{"file":"error_001.ogg","sha":"c146db9a36b6809c5d05e02df34039d52627a72f","bytes":7373,"rate":44100,"ch":2,"granule":7257,"seconds":0.1645578231292517,"pages":3,"crcBad":0,"eos":true,"streams":1},{"file":"tick_001.ogg","sha":"e5827a019cab63151000cc06e581c1ea53ef1e6a","bytes":4497,"rate":44100,"ch":1,"granule":1024,"seconds":0.023219954648526078,"pages":3,"crcBad":0,"eos":true,"streams":1}]
- CRC・終端・単一ストリーム条件一致 5/5。PCMデコード・試聴・SHA256・公式ZIP同一性・固定commit・論文/Issue/PRは未確認。権利・依存は前節参照。ゲーム実装なし。次は3曲15譜面の権利確認と実取得、音声デコード。


## 2026-12-17｜BeatSense ブラウザBPM解析候補
- 新規原典3件を取得。https://github.com/heditrigui/beatsense/blob/main/docs/tempo.js blob 6c98e07bd6c22eb25c115d38f661604565dd9844、https://github.com/heditrigui/beatsense/blob/main/docs/track.js blob 119a0251b4ab87d80bf43b639b6c4ed2acbfd471、https://github.com/heditrigui/beatsense/blob/main/LICENSE blob 7be49e2c89ef9aeb51055e0f3a87905816d59197。2026年著作権表記、MIT原文取得済み、商用・改変・再配布可（著作権・許諾表示保持）。mainのcommit/リリース版未確認、blobで内容識別。
- TempoDetector.feed はモノラルPCMを入力、32kHz以上で2分の1に間引き、1024点FFT/128サンプルhop、スペクトルフラックスと自己相関で周期を推定。estimate は4秒未満や無信号でnull、既定12秒窓、80〜160 BPMへ倍半分補正、bpm/confidence/periodSec/lastBeatAgoSecを返す。50〜220 BPM探索。TrackAnalyzer は6秒から3秒間隔で推定し、confidence>=0.15の中央値を返す。曲全体の拍時刻列や4レーン譜面は出力しない。依存は同梱tempo.js/key.js、ブラウザまたはNode。key.js未取得。READMEは外部依存なしと説明 https://github.com/heditrigui/beatsense 。原典実行0件。
- 比較： https://mtg.github.io/essentia.js/docs/api/Essentia.html のBeatTrackerDegaraは拍時刻列を出力し、OnsetDetectionGlobalはオンセット強度を出力する。こちらは仕様確認のみ、ライセンス・WASM実体未取得。BeatSenseはBPM初期候補とテンポ変化検出に適用可能性あり、正確な譜面生成には拍位置・オンセットの別検証が必要。倍半分誤認、短曲、無音、変速、ステレオ逆相を試験候補とする。製品閾値・採用未決定。
- 楽曲候補：作者公開 https://opengameart.org/content/shine-blitz （2018-02-25、zesona、CC0、140 BPMタグ、shineblitz.ogg 1.3MB）、https://opengameart.org/content/music-loop-variations （2014-04-29、obscure music、CC0、100 BPM、6ループ、ZIP22MB）、https://opengameart.org/content/5-chiptunes-action の第三者検証 https://github.com/TMHSDigital/Free-Game-Dev-Assets/blob/main/catalog/audio/subspaceaudio-5-chiptunes.md （2026-09-23、5 WAV、作者INFO.txtのCC0記録）。音源実取得0、BPM実測なし、15譜面なし。CC0表示上は商用・再配布可だが個別原音と同梱権利の確認が必要。独立利用者コメントはmusic-loop-variationsにあるが実動作証拠ではない。
- 検索3種（日本語/英語）、原典3件、実行試験0件。論文・Issue/PR直接確認未実施。次はBeatSense固定commit/key.js/外部テスト取得と既知BPMの実行比較、楽曲実取得。正本2件と既存台帳取得済み。ゲーム制作・素材複製なし。


## 2026-12-17｜BeatSense 外部テスト期待値と拍評価の補完
- 新規原典3件を実取得: https://github.com/heditrigui/beatsense/blob/main/docs/key.js blob 5dc91db167bee7ce0911de3d8ef0b48e42fb4294、https://github.com/heditrigui/beatsense/blob/main/web-tests/tempo.test.js blob 1f56c2f46f2815a348e0cf3dfc31c26c1293d506、https://github.com/heditrigui/beatsense/blob/main/web-tests/track.test.js blob 132f541c21101ad788121808f3a8a73fd4589843。前節のMIT条件（商用・再配布可、表示保持）を参照。main固定commit未取得。key.jsはtempo.jsのFftに依存、Node/CommonJSとブラウザ対応。track.test.jsには追加のdocs/midi.js依存あり、未取得。Node標準test/assertを利用。
- tempo.test.jsの外部期待値: 44100/48000Hzそれぞれ128 house、92 hip-hop、174 DnB（110–220範囲）、103 BPM jitter 8ms、72 ballad、82/85/100/115/124/135/140/150/158 BPM、無音と2秒音源はnull、440Hz定常音はnullまたはconfidence<0.25。120 BPM・12.25秒入力の拍位相は0.25秒前±0.06秒。fold(64,80,160)=128、fold(174,60,120)=87。原典の許容1 BPMは製品合格閾値ではない。
- track.test.js: 124 BPM 30秒で推定時刻6,9,12,15,18,21,24,27,30秒、96 BPMでchunk1000/8192の曲線一致、110→130 BPM各20秒で18秒地点110・末尾130、5秒120 BPMで推定1件。downmixは左右平均なので逆相入力の消失を別途試験する。原典実行0件、期待値の静的取得のみ。
- 独立評価候補 https://github.com/mir-evaluation/mir_eval/blob/main/mir_eval/beat.py の公開本文でf_measure、cemgil、continuity、半倍テンポ/裏拍比較を確認。https://mir-eval.readthedocs.io/latest/api/beat.html の仕様と照合。既定の冒頭5秒除外はゲーム開始時の評価には不適切な可能性があり別集計する。固定版・ライセンス・依存の実取得は未実施、採用保留。研究 https://doi.org/10.1080/09298210701653252 (2008-05-31オンライン公開、140抜粋・40人の拍注釈) と https://arxiv.org/abs/2605.12287 (2026-05-12、倍半分・連続性・完全失敗の分析) の概要を確認。論文全文・データ権利未取得。日本語/英語3検索語、個別Issue/PR・独立利用者事例未確認。
- 適用: BPMのみ一致しても譜面の拍位置が正しいとは限らないため、拍時刻列の評価を別にする。次は原典Nodeテスト実行、midi.js取得、独立拍注釈・3曲15譜面の実取得。ゲーム制作なし。


## 2026-12-17｜mir_eval 0.8.2 固定版・外部期待値
- 新規原典5件を固定タグ0.8.2から実取得。https://github.com/mir-evaluation/mir_eval/blob/0.8.2/mir_eval/beat.py blob 21211a07f9cf5d2c7f60a20f4774a3bab61c2435、同タグ mir_eval/util.py blob 15e812ea9ac677ac31ce30db1aa96e4a1ae39074、tests/test_beat.py blob 11afea70d12452d75fe1305cb2b1f8dcea6ea079、LICENSE.txt blob ae0c0b8eb2b3ac302264f925c4c58892c7759722、setup.cfg blob bc6f82bc77688fe9fed3de3b4dfef223d162208b。setup.pyも取得（blob 7f1a1763ca9cebc7bc16576d353d3284ee5d3c7d）。計6件。リリース https://github.com/mir-evaluation/mir_eval/releases の短縮commit 8db0b38、完全SHA・公開年未確認。
- MIT原文（2014 Colin Raffel）確認、商用・改変・再配布可、著作権・許諾表示保持。setup.cfgはPython>=3.7、numpy>=1.15.4、scipy>=1.4.0、decorator、試験用pytest等。ブラウザ直接動作ではなく独立オフライン評価候補。LICENSEとpyproject.tomlは404、正しいLICENSE.txt/setup.cfgで解消。
- 固定版f_measureは一対一のイベント対応をutil.match_eventsで求め、既定窓0.07秒。cemgil既定sigma 0.04秒。trim_beatsは5秒未満を除くためゲーム開始区間を別評価する。前節のmain版と区別。外部期待値 tests/test_beat.py: 0..9秒をtrimすると5..9秒、同一拍列は全6指標1、空列は警告と0、逆順/2次元/過大時刻はValueError、continuity([6,6],[6,7])とcontinuity([6,6],[6.5,7])は0。製品判定窓ではない。
- 局所JSで原典trim期待値のみ照合: [5,6,7,8,9]、期待[5,6,7,8,9]と一致1/1。Python原典実行ではない。tests/data/beatディレクトリ取得はUNKNOWN Action failed、data/beatは404。個別fixture未取得。
- 外部検索3語、リリース・仕様・原典照合。独立論文本文、日本語資料、個別Issue/PR・利用者事例は今回未取得。次はfixtureの個別パス取得、Python実行、独立拍注釈と3曲15譜面。採用確定なし、ゲーム制作なし。


## 2026-12-17｜Beat This! 独立拍注釈
- 固定タグv1.1の原典2件取得: https://github.com/CPJKU/beat_this_annotations/blob/v1.1/README.md blob 802fdbfd104eed651c05ad84fba840797d111b23、同タグ LICENSE blob 50eee312368a2fad9fa1ebd46f882172999d8694。2024 Institute of Computational Perception MIT原文（ソフトウェア・文書の商用/再配布可、表示保持）。第三者由来の個別注釈と楽曲の権利は別途確認、音源再配布不可否未確定。固定commit未取得。READMEは原典論文の引用を要求し、RWCの一部変換誤りを警告。main READMEの修正説明と固定タグREADMEの警告が異なるためRWCを正解として無条件使用しない。
- 論文 https://arxiv.org/abs/2407.21658 (2024-07-31) の概要確認: DBNなしの拍/小節頭検出はF1改善を報告する一方、難しいジャンルと連続性評価の弱点を認める。独立評価 https://music-ir.org/mirex/wiki/2026%3AAudio_Beat_Tracking_Results と https://www.music-ir.org/mirex/wiki/2026%3AAudio_Beat_Tracking はGTZAN 999曲等の評価と開発用利用禁止を記載。評価用データを調整用に流用しない。別研究 https://github.com/fosfrancesco/md_beat_this/blob/main/README.md はv1.1注釈に対応する予測列とmir_evalによる再評価手順を公開。第三者実装例 https://github.com/Inc-G/music_beat_tracking はGTZAN/Ballroom利用と定速制約を記載、実行未確認。
- 個別注釈取得はgtzan/gtzan_blues_00000.beats.txt、gtzan/blues.00000.beats.txt、gtzan/gtzan_blues_00000/track.beats.txt、track.beats、track.txt、gtzan/gtzan_blues_00000.beats が404、gtzanディレクトリはUNKNOWN Action failed。実注釈0件、音源0件、実行0件。代替候補 https://huggingface.co/datasets/m-a-p/GTZAN/blob/main/GTZANBeatTracking.train.jsonl の公開本文で秒単位beat/downbeat・tempo・meterを確認したがファイル全体未取得、学習分割であり独立評価用には採用しない。Python/numpy/mir_evalは別研究の評価依存、注釈自体はテキスト。次は正確なファイル一覧から個別注釈取得、原権利照合、独立評価実行。3曲15譜面は未確保。検索3語、個別Issue/PR・論文全文未確認。ゲーム制作なし。


## 2026-12-17｜Beat This! v1.1.0 評価再現コードと分割条件
- 固定タグv1.1.0から新規原典3件実取得。https://github.com/CPJKU/beat_this/blob/v1.1.0/pyproject.toml blob 90ada6abbdbac1bb5783b677bbd2e97ae400c993、同タグ LICENSE blob 741094027c09a66d7d06c45d62e5dac33a7317ad、launch_scripts/compute_paper_metrics.py blob 3af8294258999e130d282fef141ff8d161a725e7。リリース https://github.com/CPJKU/beat_this/releases の短縮commit ad79748、完全SHA・公開年未確認。MIT原文2024 JKU、商用・改変・再配布可、表示保持。モデル重みは公式READMEでもMIT表記だが未取得、学習音源権利は別。Python、numpy>=1.20、torch>=2、torchaudio、einops、rotary-embedding-torch、soxr、評価にはpytorch_lightning等。ブラウザ直接実行ではない。
- 原典compute_paper_metrics.pyはtrain/val/test分割、--eval_trim_beatsによる冒頭除外秒数変更、--gpu負値でCPU選択、単一モデル/複数seed平均標準偏差/k-fold評価、k-fold重複曲assert、write_predictionsで拍時刻と拍番号をNPZ出力。STEP DRIVEの独立拍評価・開始区間別評価候補。CPUでの16-mixed精度互換は未試験。原典実行0件。
- 前回の注釈取得障害への別経路: https://github.com/fosfrancesco/md_beat_this/blob/main/README.md の具体例 ballroom_Albums-AnaBelen_Veneo-01.beats.txt を利用し、固定タグのballroom/同名ファイルを取得試行したが404。https://github.com/CPJKU/beat_this_annotations/tree/v1.1/gtzan のWeb閲覧も失敗。個別注釈実取得0件。代替 https://huggingface.co/datasets/m-a-p/GTZAN/blame/main/GTZANBeatTracking.val.jsonl の公開本文でblues.00000/00001の拍列・小節頭・BPMを確認、全体205320 bytes、CC BY 4.0表記。ただし原音の権利・分割独立性は未確認、全体実取得なし。採用保留。
- 独立比較 https://music-ir.org/mirex/wiki/2025%3AAudio_Beat_Tracking_Results はBeatThis基準値の論文との差を評価曲数999対993と説明。学習済み評価曲を含む結果には印が付く。https://music-ir.org/mirex/wiki/2026%3AAudio_Downbeat_Estimation_Results は冒頭5秒を除外しない小節頭評価を明記。評価条件が異なる数値を直接比較しない。検索4語（日本語/英語）、論文全文・個別Issue/PR・独立利用者実行事例未確認。次は注釈の正確なパスまたは正規配布アーカイブ取得、3曲15譜面の権利確認済み実素材、原典実行。ゲーム制作・素材複製なし。


## 2026-12-17｜hyak CC0 楽曲生成原典・拍グリッド
- 新規原典4件をmainから実取得: https://github.com/uncle-sheepsky/hyak-cc0-bgm/blob/main/README.md blob b1c1ed953771bf9408c7d17090543a14c5e20bf3、LICENSE blob 6b10969f92dea3c7cb2c6303c36fdb90920affb3、src/hyak_synth.py blob ac8c2045eb17250b60910143c0f4ec3db1c56c1f、src/build_track_ep3_fullver.py blob 405e613f4f84db85b94830cdbda40858e3c1370d。master指定4件は404 No commit found for the ref master、mainで解消。完全commit未取得。作者のCC0 1.0原文とREADMEの商用・再配布許諾を確認。生成コードはPython/NumPy/SciPy、SR=44100、固定乱数seed。コード自体への許諾範囲は別途確認。作者による外部サンプルなし・決定論の説明は未実証。
- ep3原典は180 BPM、4/4、120小節、160秒。bar_time(bar,sub)=bar*BAR+sub*BEAT/2、placeはround(t*SR)で配置。lay_drumsは4拍キック・8分ハット、lay_halftimeは小節頭キックと第3拍クラップ。40–47、84–91小節はハーフタイム、イントロ0–3は通常キックなし。拍グリッドと実オンセットは別物であり、20ms先行するimpactも存在する。静的計算で480拍、7056000サンプル、拍間14700サンプル、8分7350サンプル。原典実行・音源取得0件。譜面生成・拍同期の期待値候補で、独立人手注釈ではない。
- 作者のリリース https://github.com/uncle-sheepsky/hyak-cc0-bgm/releases と統合配布 https://github.com/uncle-sheepsky/duru-ai-cc0-bgm を照合。旧6曲は180/200/210 BPM、統合版は17曲との作者説明。2026-07-15のep2権利変更は統合版の許諾を参照し旧版と混同しない。独立比較 https://github.com/glebmatz/cascade は音源ハッシュ不一致時に譜面同期を保証しない設計を公開、実コード未取得・採用未定。検索3語、独立論文・Issue/PR・利用者実行例未確認。次はep1/ep4生成原典とMANIFEST、実音源3曲の取得・ハッシュ・デコード、15譜面の確保。ゲーム制作・バイナリ複製なし。


## 2026-12-17｜統合CC0配布のep1/ep4生成原典と難易度研究
- 統合版mainから原典3件取得: https://github.com/uncle-sheepsky/duru-ai-cc0-bgm/blob/main/src/build_track_ep1_fullver.py blob ebcc385f220aa0adfe14ee928f6886c3c37be51f、同src/build_track_ep4_fullver.py blob 5860e87f5c1244f1814831c4437a31e98148c22f、README.md blob a4ae87ea519054f527bebd8b4920ef47a0bce70e。READMEは生成スクリプトもCC0と明記、商用・再配布可。ep1/3/4は外部サンプルなしの作者オリジナルとの説明。Python/NumPy/SciPy、hyak_synth依存。完全commit未確認、実行なし。
- ep1: 180 BPM、120小節、160秒、480拍。bar_timeとplaceで8分単位・サンプル丸め、40–47/84–91小節はハーフタイム。ep4: 200 BPM、132小節、158.4秒、528拍、btとplace、44.1kHz前提で6985440サンプル、拍間13230サンプル。8–39/52–83小節等はハーフタイム、51小節から52小節直前まで16音のスネアロール、20ms先行impact。BPM半分誤認と密度変化の検証候補。静的計算であり音源測定ではない。
- 統合版MANIFEST.txtは404、旧版から取得したMANIFEST.txt blob 391f625628d2732d7046d3ca7fe5cad5c75828fd の対象行（作者公表値、独立ハッシュ未測定）: ["hyak-ep1-rhythm.flac         160.000000","hyak-ep3-suika.flac          160.000000","hyak-ep4-blackhole.flac      158.400000","ce1d3282d3f7f43161158c5ca1c465ab7266eb6f281213d543bfcf47ddc81316 *flac/hyak-ep1-rhythm.flac","37dabeac19d33d30196e8b5898aff51983146a652f4265a81217026b06e2dcf4 *flac/hyak-ep3-suika.flac","acd5072a9861d9db8c6214badc0aff9922ad2b7ab0d82af6f9477093b86e6662 *flac/hyak-ep4-blackhole.flac","843ddc7ba6f90c0121334f4749b565b8f3f2dac0bec4ec8df10dabd62006b6d1 *mp3/hyak-ep1-rhythm.mp3","fb684210e4dbe26b80928d07c02a6948699eb669397c760b68a7618c5165aadd *mp3/hyak-ep3-suika.mp3","ac50a39d42691f6c4f8433ac5496ea2ce5ea406570faa067ef578b39dda68743 *mp3/hyak-ep4-blackhole.mp3"]。
- 独立研究: https://doi.org/10.1250/ast.44.49 (2023-03-01、北海道大学、低難度向け疎な譜面生成)、https://ojs.aaai.org/index.php/AIIDE/article/download/36808/38946 (2025、TCP、オンセット・拍量子化・局所パターン整合性)、https://arxiv.org/abs/2610.14955 (2026-10-10、ゲーム間転移が常に改善するわけではない)。概要確認のみ、コード・権利・実行未確認。別素材候補 https://opengameart.org/content/free-rhythm-game-music-pack-1 (2021-09-30、CC0表記、122–190 BPMの10曲、WAV大容量、実取得なし)。5難易度の密度とパターン整合性を別評価する候補。検索3語、個別Issue/PR・利用者実行例未確認。原典4件、音源0、実行0。次は3曲の実音源・独立ハッシュ・デコードと15譜面。ゲーム制作なし。


## 2026-12-17｜4K譜面生成器の実装と再現性制約
- 新規候補 https://github.com/Shirakoko/rythm_game_score_generator 。既存全文に候補名なし。既定ブランチから原典6件実取得: README.md blob 32beaff9f3c60fcbc2b88d3baa53a6c540a6e510、requirements.txt 06e307eb761eef8868d95f07d6b77566163f7f44、generators/note_mapper.py b33b2eb16e5e15e361c014bb797af4af2d1e0609、generators/chart_serializer.py 2b68029f6c4703ba60f23587568eafc5638b3b86、analyzers/beat_analyzer.py 22b0c6067adfdb9bfda5e0b12591dab3b0a843d4、chart_generator.py 381d849ec9c226240558bc0c1392a2ee2c8abfce。完全commit・版・更新日未確認。READMEはMIT表記だがLICENSEとLICENSE.mdはHTTP404。商用・再配布の許諾原文未取得につき採用保留、コード複製なし。
- NoteMapper.generate は拍とオンセットの和集合をエネルギー依存確率で間引き、PatternEngineで窓ごとの配置を選択。_inject_holds は同レーン次ノーツの前に四分の一拍の余裕を設け、曲末も制限。ChartSerializer.build は同一秒のイベントを4列にまとめるが同時刻同レーンの重複は上書き、範囲検査なし。BeatAnalyzerはlibrosa.beat.beat_track/onset_detectを使用。ChartGeneratorはモノラル読み込み、構造解析結果segmentsをログに使うがmapperには渡さない。offsetはメタデータに格納するのみ。READMEのglobal random.seed提案と実装の独立random.Random()は不一致で、再現にはインスタンスのseed管理が必要。静的確認であり実行0件。
- READMEはPython3.11以上/Windows10・11、requirements.txtはPython3.13 required、librosa==0.11.0、pygame==2.6.1、customtkinter==5.2.2、pyinstaller==6.20.0。READMEのnumpy/scipy等と依存一覧に差あり。PatternEngine未取得。ブラウザ直接動作ではなくオフライン15譜面生成候補。4段階の表示ラベルと連続難易度0.1〜1.0を持つが5難易度の品質保証なし。
- 独立比較: https://doi.org/10.14943/doctoral.k15547 (北海道大学博士論文、2023-03-23、難易度調整)、https://jglobal.jst.go.jp/detail?JGLOBAL_ID=201902267920486240 (低難易度の時刻・方向選択研究、概要のみ)、https://www.slprits.com/pubs/tsujino-202202.pdf (ダンス譜面と身体認知、検索本文抜粋)、https://huggingface.co/datasets/stepmanai/ffr_charts (2025-07初版、4000超の象徴譜面、MITと配布者表記、音源なし、原譜面作者の許諾と実ファイル未確認)。密度だけでなく方向パターン、同時押し、ホールド重複、拍位置、再現性を別評価する。論文全文・個別Issue/PR・独立実行事例未取得。
- 旧hyakの正規リリース https://github.com/uncle-sheepsky/hyak-cc0-bgm/releases でv1、短縮commit 0ec68c9、FLAC/MP3配布を再確認したが実音源取得0、ハッシュ実測0。次は音源実取得、PatternEngineと許諾原文、固定commit、生成器実行、15譜面の独立検査。検索3語、原典6件、実行0件。ゲーム制作なし。


## 2026-12-17｜PULSEGRID 実ファイル引継ぎ・依存補完
固定原典 https://github.com/ctbot000/rhythm-game/tree/1a42d2e082cdf3890b4fca886484973db49df0e2 。MIT原文を担当ディレクトリに保持。商用・再配布可（著作権・許諾表示保持）。保存先 `research/coordination/source-collection/phase01-C/sources/pulsegrid/`。原典とmainの全文・blob SHA照合結果（UTF-8 bytes）:
- `js/chart.js` 5ddfed1b151a66566f9d7812c6bab2da33ce7e90 / 13291 bytes / 一致
- `js/game.js` 890b4685473167603a89988f47be1124713ec719 / 30248 bytes / 一致
- `js/songs.js` 40b41fd43fb4b862c1a55a582d9081f189a41b37 / 16165 bytes / 一致
- `js/audio.js` 939c49ba5ab32e0d0215dfe1604611874217d870 / 14887 bytes / 一致
- `LICENSE` 47b67fff5caaef0baa32a2a43c0f20ccf668ca36 / 1065 bytes / 一致
- `js/storage.js` a2692f5466b378156850b5a59e74b5aec768132e / 2778 bytes / 一致
- `js/main.js` 42754ec53caae77fa4bec78885291f04d0d33f3d / 15916 bytes / 一致
今回 storage.js/main.js の新規保存処理後、集計用TextEncoderが未定義で例外となったため再取得で照合した。既存5件は新規件数に含めない。READMEは依存なしのブラウザES modules、Web Audioを説明。判定・採点の独立比較: https://sm.waiei.net/citmin/theme.html は同時押しを1コンボにする設定とホールドNGのコンボ扱いの差を記載、https://itgwiki.dominick.cc/en/software/stepmania-judgements は判定窓のテーマ差を説明。STEP DRIVE採用値ではない。実行試験0、実音源0、15譜面未確保。HTML/CSS・実機入力・境界試験・独立期待値は残件。


## 2026-12-17 14:30｜PULSEGRID UI依存実体補完
- 固定commit 1a42d2e082cdf3890b4fca886484973db49df0e2 の未保存2件を取得、mainへ無改変保存し全文・blob一致2/2。MIT原文は既存 sources/pulsegrid/LICENSE (47b67fff5caaef0baa32a2a43c0f20ccf668ca36)。商用・再配布可、表示保持。既存chart.jsも取得確認（5ddfed1b151a66566f9d7812c6bab2da33ce7e90）。
- sources/pulsegrid/index.html 8341 bytes, b413aed6a39013f5d9e902c8a5490c893736b6c5, 原典 https://github.com/ctbot000/rhythm-game/blob/1a42d2e082cdf3890b4fca886484973db49df0e2/index.html, 保存commit dc7261ee5154b89d2adbe653e7a910685c8ecc08。画面・入力UIの依存。
- sources/pulsegrid/css/style.css 14451 bytes, d789f1dd47f6c799a2a929ae29be8f9484fc6435, 原典 https://github.com/ctbot000/rhythm-game/blob/1a42d2e082cdf3890b4fca886484973db49df0e2/css/style.css, 保存commit ee3013f55a34022749f7fcae3648659d6ecf39e6。画面表示依存。READMEはES modules・静的HTTP・Web Audio・外部依存なしと説明。ブラウザ実行未試験。
- 同期比較: https://www.w3.org/TR/webaudio-1.0/ と https://developer.mozilla.org/ja/docs/Web/API/AudioContext/getOutputTimestamp および https://github.com/WebAudio/web-audio-api/issues/2461 を確認。出力時刻ペアによる入力時刻写像と currentTime/outputLatency による近似は区別し、二重補正を避ける。https://github.com/takumayellow/syncadence-v2/blob/main/docs/research/03-web-audio-timing.md はSafari旧版の時刻尺度不具合を報告（原バグ未照合）。採用値未確定。検索2語、論文・実機試験未実施。次は既存chart.jsの境界・採点原典実行、ゲームパッド、SM/SSC、音源3曲15譜面。今回局所実行0、実素材0。正本2件・台帳取得済み。


## 2026-12-17 15:30｜PULSEGRID 判定・採点・譜面生成の局所試験
- 既存 chart.js blob 5ddfed1b151a66566f9d7812c6bab2da33ce7e90、固定原典 https://github.com/ctbot000/rhythm-game/blob/1a42d2e082cdf3890b4fca886484973db49df0e2/js/chart.js を使用。既存MIT原文保持。新規原典取得0件。raw.githubusercontent.comへのcurlはDNS解決失敗(6)、GitHub保存済み原典の再取得で代替。
- 実試験ログ・入力・手計算期待値・実出力: `phase01-C/evidence/pulsegrid-chart-local-20261217.json` blob 0d84e205608c43d2e03ed11d5213e4dbf9772a40、保存commit 6ad67d1531d808cbe8acefabf17701f88f562f6c、全文照合済み。V8上で原典のexportキーワードのみ除去してFunctionラッパーで実行。判定15、倍率4、得点4、ランク10、合成イベント譜面数3、計36/36一致。合成入力は試験専用で実楽曲・実譜面ではない。DOM・Web Audio・game.jsの入力/ホールド/結果処理は未実行。
- 比較資料 https://osu.ppy.sh/wiki/id/Gameplay/Judgement/osu%21mania はOD依存の判定幅と丸め、https://osu.ppy.sh/wiki/lv/Gameplay/Judgement/osu%21mania はホールド始終点の評価方式差、https://w.atwiki.jp/iamkenzen/pages/148.html はコンボ/精度とランクの別設計・丸めの利用者報告、https://github.com/stepmania/stepmania/blob/5_1-new/src/Player.cpp は判定窓設定を確認。既存タイトルの値は採用しない。論文・個別PRの追加取得なし。
- 残件: game.jsの実入力・最寄り選択・同時押し・ホールド・終了処理試験、独立期待値の拡充、SM/SSC、ゲームパッド、音源3曲、15譜面、SE。ゲーム本体変更なし。


## 2026-12-17 17:30｜MSD構文解析の実ソース保存
- 原典 https://github.com/garcia/msdparser/tree/v2.0.0 、2022-07-23公開版 https://pypi.org/project/msdparser/2.0.0/ 。MIT原文（Ash Garcia 2020）保持、商用・再配布可、表示保持。Python>=3.6とPyPI記載、dataclassesは3.7標準、3.6依存条件未確認。ブラウザ直接実行ではない。固定タグ、完全commit未確認。
- 保存先 `phase01-C/sources/msdparser-2.0.0/`、原典同名パス、UTF-8容量・blob・全文照合: [{"p":"LICENSE.md","sha":"db8966d9d21dc111c335421194b1ba43535d64bd","match":true,"bytes":1067,"imports":[]},{"p":"msdparser/__init__.py","sha":"0c61544289fb00fd9cc8922b066f3f215eaf424b","match":true,"bytes":294,"imports":["from .parser import MSDParserError, parse_msd","from .parameter import MSDParameter"]},{"p":"msdparser/parser.py","sha":"a7cd483a41be89cfc23acdf19def35560ac78300","match":true,"bytes":4187,"imports":["from io import StringIO","from typing import Iterable, Iterator, List, Optional, TextIO, Tuple","from .lexer import lex_msd, MSDToken","from .parameter import MSDParameter"]},{"p":"msdparser/lexer.py","sha":"0da16fcfc5b2679c1365c7c7f26b73afed0f627d","match":true,"bytes":7133,"imports":["from dataclasses import dataclass","import enum","from io import StringIO","import re","from typing import Iterator, List, Optional, TextIO, Tuple, cast"]},{"p":"msdparser/parameter.py","sha":"7afec14b576d60a8dc6c8969b47cb0c2fa0e27c2","match":true,"bytes":3149,"imports":["from dataclasses import dataclass","from functools import reduce","from io import StringIO","from typing import Optional, Sequence, TextIO"]}]
- parse_msdはfile/string/tokensの排他入力、escape処理、stray textの拒否/無視、BOM対応。SM/SSCの字句・構文層であり拍時刻変換やホールド検証は別途必要。比較: https://github.com/garcia/simfile (SM/SSCタイミング対応)、https://github.com/Terrance/SMParse (Web候補、許諾未確認)、https://github.com/stepmania/stepmania/blob/5_1-new/src/NotesLoaderSSC.cpp (BPM/STOP不正値処理)。https://github-wiki-see.page/m/stepmania/stepmania/wiki/Timing-Segments はSTOPとDELAYの同拍判定順の違いを説明。
- LICENSE/pyproject.tomlは404、LICENSE.mdで許諾確認。初回保存バッチはツール呼出上限で中断、再取得で5件の原典一致を確認。setup.py未保存。局所実行0、音源0、譜面0。次は依存設定・上流テスト・simfile時刻変換・独立期待値、実音源。ゲーム本体変更なし。


## 2026-12-17 18:30｜msdparser パッケージ依存補完
- v2.0.0 原典 https://github.com/garcia/msdparser/tree/v2.0.0 から未保存2件を取得しmainへ無改変保存、全文とblob一致2/2。既存MIT原文保持。`phase01-C/sources/msdparser-2.0.0/setup.py` 1095 bytes, blob 408dabd86b3fd19d34c3ae15abc54800a832b4f0, commit f2c0ca1e5c910e598cc537f9568971da958d85f3; `README.md` 1837 bytes, blob c0d3888e8016c69bb81ed5ec5d9a4d567c5da4ea, commit 77149f2bb4d34819f78ba9c30d229f1325945efb。原典同名パス。setup.py はsetuptools、README、py.typedを参照、install_requiresなし、Python>=3.6表記だがdataclassesの3.6条件未確認。py.typedは原典空ファイルのため未保存。setup.cfg、MANIFEST.in、tests/test_parser.py、tests/test_lexer.py、tests/test_parameter.py は404。上流テストの正確なパス未確定。
- 比較: https://docs.simfile.dev/en/v3/autoapi/simfile/timing/engine/index.html はEventTagのDELAY_ENDとSTOPの順序、warp境界の逆変換の曖昧性を明記。https://w.atwiki.jp/iamkenzen/pages/291.html の利用者資料もSTOPとDELAYの判定時刻差を説明。https://github.com/stepmania/stepmania/blob/5_1-new/src/NotesLoaderSSC.cpp は負の拍・非正の停止長を拒否する処理。構文解析のみではこれらの意味検査を保証しない。検索3語、局所実行0、実素材0、固定タグ完全commit未確認。次は上流テストの実パス、Python実行、simfile時刻変換実ソース。正本2件と既存台帳取得済み。ゲーム制作なし。


## 2026-12-17 19:30｜simfile 2.1.1 時刻変換原典
- 原典 https://github.com/garcia/simfile/tree/v2.1.1 、MIT原文 Ash Garcia 2022、商用・再配布可、表示保持。固定タグ、完全commit未確認。保存先 `phase01-C/sources/simfile-2.1.1/`、原典同名パス。取得・保存・照合結果: [{"p":"LICENSE.md","sha":"0ad58fe28bfcc4da71e50f7c950a3494e51786c1","match":true,"commit":"d7c6c79ac72dbff463e8972488093c3d3de96ba4","bytes":1068},{"p":"setup.py","sha":"2d9932eef77672fa999a8b6e35cd1e17d4e76b04","match":true,"commit":"f63e4970db3d2aafebeaddff7ee1f97ff24d7324","bytes":1602},{"p":"simfile/timing/engine.py","sha":"319340a758f9cd6f55e04d3245a97eba6aaf5f8e","match":true,"commit":"2788bb847b3a7663a524aa3230fb163b7eede50f","bytes":12153},{"p":"simfile/timing/__init__.py","sha":"12fda98b0c5a1483579cfe50bb47e48d7ebbcf66","match":true,"commit":"006d26055baca79244a942de4af4a909742f7b0e","bytes":6441}]
- setup.py: msdparser~=2.0.0, fs~=2.4.15, Python>=3.6, tests_require pyfakefs。既存msdparserと版条件一致。engine.py はEventTagで同拍DELAY_ENDをSTOPより前に配置、TimingState.time_untilは通常区間で拍差×60/BPM、warp中は0、停止終了イベントに停止秒を加算。Beatは文字列/float入力を1/48拍に丸める。ブラウザ直接動作不可。関連依存 simfile._private.generic、simfile.types、timing._private.timingsource 未保存。局所実行0件、実素材0件。
- 比較 https://docs.simfile.dev/en/main/changelog.html は負BPM/停止のSM→SSC変換がNotImplementedErrorになる制約とmsdparser依存修正を記載。https://docs.simfile.dev/en/v3/timing.html は新版のfake/warpとsplit timingを説明するが2.1.1の機能と混同しない。https://docs.simfile.dev/en/main/about-simfiles.html は孤立hold頭尾の扱いを説明。検索2語、独立論文・個別PR未確認。次は依存実体・局所試験・音源3曲15譜面。ゲーム本体変更なし。
