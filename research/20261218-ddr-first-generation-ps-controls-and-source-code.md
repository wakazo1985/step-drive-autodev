# STEP DRIVE｜初代DDR 第5回 家庭用PS仕様・演出公開コードの実取得

2026-12-18 JST。作業位置：01-C（画面・演出）、01-A（同期・判定）参照。対象は1999-04-10日本PS初代（SLPM-86222）、初代ACは比較対象。mainのROADMAP.md（a5b51b9bf3451a931edee83c9e7b8c2da57763bc）、GAME_REQUIREMENTS.md（7fe2d2c012bc32c3c94018611a7ba7d0be312a5b）と[第4回](20261218-ddr-first-generation-primary-evidence.md)を再取得。Windows独立実行、任意曲、VRM全身、入力反応、5難易度を維持する。今回の成果は収集用でゲーム本体には変更を加えない。

## 1. 日本版PSの追加史料：2000年3月の実プレイ由来のFAQ
_Crono_、v1.0、2000-03-09 https://gamefaqs.gamespot.com/ps/378204-dance-dance-revolution/faqs/7049 。本文188〜193行の日付、339〜375行の初代限定仕様、275〜296行の日本輸入版の説明から対象を照合。公式取扱説明書ではなく、独立したプレイヤー資料として扱う。1999年11月のJTKauffman FAQ https://gamefaqs.gamespot.com/ps/378204-dance-dance-revolution/faqs/5013 、国内版資料 https://w.atwiki.jp/gcmatome/pages/3329.html 、発売前展示記事 https://ascii.jp/elem/000/000/315/315217/ と区別して参照。既存のPS映像観察に追加する。

| 確認対象 | FAQ本文・新規確認事項 |
|---|---|
| 設定（301〜335行） | 音声出力のステレオ/モノラル、ゲーム全体難度、ボタン/矢印/MISSとの振動連動または無効、キー設定、メモリーカード保存・読込・自動保存 |
| 難度と選曲（339〜375行） | モードで選べる曲群を分ける仕組み、楽曲単位の譜面種類、左右上下を反転する効果。既存正本の5難易度に置換しない |
| ゲーム中の判定（387〜409行） | 判定種類と連続成功の数、各判定で色を区別。上位2評価の連続でコンボ、他の評価は中断。正確な時間幅・得点式は未記載 |
| 家庭用アレンジ（414〜427行） | 基本モードに比べて衣装と追加の失敗種別があり、記録も別管理されると記述 |
| 練習（491〜525行） | 速度変更、開始/終了小節の指定、プレイ後に小節ごとの判定を確認、再挑戦、メニューへ戻る。速度値は段階表示で速度比は不明 |
| 保存記録（526〜553行） | 曲・譜面別の最高得点・ランク・最大コンボ、曲別/全体成績、モード別記録 |
| 編集（557〜576行） | 元譜面を選択して編集、保存前の離脱確認。任意曲解析による自動生成とは別機能 |

FAQにランクSSとS最高の相互矛盾した記述（228〜238、393〜408行）がある。PS映像でSを確認した既存報告は維持するがSS条件は確定しない。正本未指定のランク閾値・家庭用固有モード等の追加は行わない。説明書のオンライン入手を検索したが取引ページ・他版説明書が中心で、対象品番の本文は確認できず購入なし。1999年同時代Web Japan https://web-japan.org/kidsweb/ja/archives/cool/99-04-06/musicgames-j.html の9〜12行は音楽同期、家庭用専用入力、メモリーカード利用の当時の背景を補足するが、AC連携の製品版を初代と断定しない。https://www.gavas.jp/products/detail.php?product_id=7349 は品番・家庭用アレンジの存在を補助確認。米国PS版、Disney Mix、後年ソフトの資料は初代日本版固有の証拠から除外した。

## 2. 制作に使える一般技術：GDQuestの2D Rhythm Game 19ファイル（MITコード）
公開ソース https://github.com/gdquest-demos/godot-2d-rhythm/tree/73dbc74d103f774e4ae1afd164e793ee83b4601e 、固定commit 73dbc74d103f774e4ae1afd164e793ee83b4601e。原文 LICENSE、README、project.godot、関連スクリプト16本を取得。3曲の既存音源・画像・譜面は取得しない。ライセンスはソースMIT、同梱楽曲CC BY 4.0の区別を確認。採用候補として収録するが、Godot 3系のAPIとタッチ/マウス向け実装であるため、Godot 4や4レーンの完成実装とみなさない。

| ファイル（固定版を実取得） | 読み取った処理 | STEP DRIVE向けの適用条件 |
|---|---|---|
| Events.gd / RhythmGameDemo.gd | 拍、判定、選曲、曲終了の通知とVFX生成 | 音声共通時刻、振付との連携、連続判定のイベント順序 |
| Synchronizer.gd | 音源再生位置＋ミックス後時間−出力遅延から半拍を通知 | 可変BPM、任意曲、停止・再開、飛び越した拍の補償 |
| UIMetronome.gd / UIScore.gd | 拍に応じた拡縮、得点通知から表示更新 | コンボ・SE・背景・照明を独立したイベントから駆動 |
| UITrackSelector.gd / TrackTiles.gd / TrackTile.gd / SelectArea.gd / DragDetector.gd | 楽曲情報、プレビュー音、選択位置への滑らかな移動、距離に応じた拡縮/透過 | 独自の画面デザイン、キーボード/ゲームパッド、空リスト、短曲、連続切替 |
| TrackData.gd | 曲名・音声参照・BPM・アイコン・作者のデータ | 任意曲ファイルから読み込み、永続曲ID、解析結果保存 |
| UITrackPlaying.gd / UITrackFinished.gd | 選択後にプレイUI表示、終了時のフェード、戻る操作 | 正確な曲終了・最終判定・リトライ・集計 |
| VFXScore.gd / HitSpawner.gd / HitBeat.gd | 判定に応じた演出・ノーツ生成・判定処理 | 4キー、時間差での判定、ホールド、同時押しとMISS中断を別途実証 |

既存コードを静的確認した問題点：
- Synchronizerは一処理で最新半拍だけ通知する。そのためフレーム間で複数の半拍を通過すると途中の通知が欠け得る。_load_trackで直前半拍のリセットも見当たらない。
- UITrackSelectorはプレビュー開始を30秒固定。30秒に満たない任意曲、連続切替は実測・対策が必要。TrackDataは固定OGG指定。
- HitSpawnerは生成対象スタックが空になると終了イベントを発生させる。未判定ノーツが残る場合の制御を確認する必要がある。HitBeatは幾何学的な半径を判定に使用し、その閾値はDDRやSTEP DRIVEの判定幅に転用しない。
- Godot公式音声同期 https://docs.godotengine.org/en/stable/tutorials/audio/sync_with_audio.html にて音声クロック方式・長時間ドリフトの注意を照合。Godot 3→4移行 https://docs.godotengine.org/en/stable/tutorials/migrating/upgrading_to_godot_4.html でTween等の互換性問題を照合。
- 120 BPMの分岐をJS上で模擬した結果、時刻[0.25,0.5,1.25,1.5,0.25,0.5,1.75]で通知[1,2,5,6,7]、3/4半拍が欠落し、戻し後は7半拍まで通知しなかった。これは**元ソースを読んだ小規模な状態モデルの出力**であり、Godot本体あるいはWindows実機の動作試験ではない。

## 3. カメラワーク候補：Phantom Camera v0.12.1.1・8ファイル（MIT）
https://github.com/ramokz/phantom-camera/releases/tag/v0.12.1.1 、固定commit eca3b05b2124e6936b284b170eacd981b57da414（2026-12-02リリース）。公式 https://phantom-camera.dev/overview/what-is-this 、https://phantom-camera.dev/resource-types/phantom-camera-tween 、https://store.godotengine.org/asset/ramokz/phantom-camera/ と照合。原文LICENSE、plugin.cfg、3Dカメラ、ホスト、Tween Director、カメラ・Tween関連リソースの計8ファイルを実取得。初代DDRの固有映像やカメラ曲線を複製しない。

- phantom_camera_3d.gd: set_priority（2170行）、set_tween_resource（2185）、set_tween_duration（2194）、set_follow_target（2285）、set_look_at_target（2647）等。キャラクターに対する向き・追従・優先順位を管理する候補。
- phantom_camera_host.gd: _find_pcam_with_highest_priority（375行）、_tween_value_checker（675）、_pcam_tween（919）、_tween_interpolate_value（1183）等。複数視点の選択と遷移。
- tween_resource.gd / tween_director_resource.gd / phantom_camera_tween_director.gd: 遷移時間・イージング・視点間の条件。
- camera_3d_resource.gd: カメラ設定。画角・構図変更の研究候補。
- Godot 4向けプラグインであり、GDQuestの3系ソースと無変換で統合できない。全依存ファイル・Godot本体・VRMとの連動・Windows実機での追従・全身可視性、ビート同期、ターゲットボーン選択、連続切替、中断時の連続性は今回未検証。収集物は機能中核のソースであり完全インストール版ではない。複数視点・緩急・固定HUDを独自に検証する。

## 4. 保存・照合
- GDQuest 19ファイル、Phantom Camera 8ファイル（計27。両ライセンス・README・設定含む）。全ファイルについて取得時のblob SHAと固定版のGit treeエントリーが一致した。
- 保存先：`research/coordination/source-collection/phase01-C/sources/gdquest-godot-2d-rhythm-73dbc74/`、`research/coordination/source-collection/phase01-C/sources/phantom-camera-v0.12.1.1/`。原文のライセンスを保持する。コードだけを収集、既存ゲーム素材は転載せず、採用・移植・実行を行っていない。
- マニフェスト：同ディレクトリの SOURCE_MANIFEST.json（固定版・元のパスとblob・取得結果）。実行結果：同コレクションの evidence/20261218-ddr-source-static-inspection.json。
- 不足：実PSの連続映像/音声・説明書本文、正確な判定幅とスコア計算、コンボ音声トリガー・背景切替の精密測定、Windows環境で各機能のソース実行、AI振付連携、完全依存の取得と合格検証。工程01は未合格、正本や既存のゲームコードや自動実行設定は変更しない。
