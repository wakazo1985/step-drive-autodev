# STEP DRIVE 01｜担当A 公開技術・データ収集台帳

担当以外のファイルを変更せず、実調査結果をこのファイルに蓄積する。URL発見とファイル取得・実検証は区別する。

## 2026-12-16｜Web Audioとゲーム進行時計の実装候補
- 原典：W3C Web Audio API 1.1 https://www.w3.org/TR/webaudio/ （仕様）。スケジュールされた音の時刻はAudioContext.currentTimeを基準にする。https://developer.mozilla.org/en-US/docs/Web/API/BaseAudioContext/currentTime に用途/ブラウザ精度の注意。公開仕様の閲覧でありコードの取得ではない。
- 公開コード：StepFever `packages/core/src/conductor/conductor.ts`、固定commit `bfc323222aae35bbc9a35c7ec2ab7ccf3d0a9268`、blob SHA `10a041bf3517c2efedb8b6d2f1bc694bc944e6f6`。https://github.com/religa/stepfever/blob/bfc323222aae35bbc9a35c7ec2ab7ccf3d0a9268/packages/core/src/conductor/conductor.ts 。同commitのLICENSEはMIT。GitHubからファイル実体とSHAを取得して確認。
- 適用候補：ゲームの曲位置・判定・BPMとキャラの全身ダンスを同じ音声基準に合わせるための参照。Web Audio連携・遅延補正・映像の実動作と公開条件は未検証。StepFeverの採用決定ではない。
- 次の調査：AudioContextのpause/resumeとノーツ/全身モーションの共通時刻、ブラウザのautoplayとoutputLatency、入力経路別のずれを実機で比較できる検証技術。


## 2026-12-16｜音声・入力・VRoid描画の共通時計とポーズ復帰（追加調査）
- 正本照合: ROADMAP.md blob 9ed58df06c531c5ab382bed6e9f5977aca71c9bb、GAME_REQUIREMENTS.md blob c72bf6475fd8db5e23f8f386c0bb5fcab0822114。既存StepFever調査を保持し、別実装の時計・画面遷移・復帰を調査。
- 原典: ctbot000/rhythm-game、固定commit 1a42d2e082cdf3890b4fca886484973db49df0e2（2026-09-11）。https://github.com/ctbot000/rhythm-game/tree/1a42d2e082cdf3890b4fca886484973db49df0e2 。取得方法: GitHub APIのcommits/HEADで固定版確認後、同版の4ファイル全文を取得。LICENSE blob 47b67fff5caaef0baa32a2a43c0f20ccf668ca36、MIT（著作権表示・許諾文保持で商用利用・改変・再配布可）。コードの許諾であり別素材の権利を保証しない。
- js/game.js blob 890b4685473167603a89988f47be1124713ec719 https://github.com/ctbot000/rhythm-game/blob/1a42d2e082cdf3890b4fca886484973db49df0e2/js/game.js#L115-L203 ：songTimeAt / songTimeOfEvent / start / pause / resume。_frame (L370-385) は毎フレーム音声時計を読み、描画・判定に渡す。DOMイベント時刻をperformance時計から音声時計に変換。js/chart.jsへのES module依存。
- js/audio.js blob 939c49ba5ab32e0d0215dfe1604611874217d870 https://github.com/ctbot000/rhythm-game/blob/1a42d2e082cdf3890b4fca886484973db49df0e2/js/audio.js#L45-L86 ：Web Audio初期化、音楽/SE別Gain、outputLatency優先・baseLatency代替、最大0.25秒に制限。L364-420のplayTimeline/_pump/stopTimelineは先読みスケジューラと発音停止。合成音楽用であり任意の実音源再生・VRM連動は未実証。
- js/main.js blob 42754ec53caae77fa4bec78885291f04d0d33f3d https://github.com/ctbot000/rhythm-game/blob/1a42d2e082cdf3890b4fca886484973db49df0e2/js/main.js#L250-L355 ：20拍のうち最初4拍を除く校正、中央値相当（偶数時は上側中央値）、最低5入力、±200ms制限。画面遷移・選曲・設定・結果の参考。上限値はこの実装の値でありSTEP DRIVEの品質基準にしない。
- 適用候補: 音声基準の曲位置を4レーン描画・VRoidの拍位相に共通供給し、入力イベントの時刻と描画時刻を区別。ポーズ時は音・ノーツ・モーションを一緒に停止し、再開時に同じ曲位置を参照する方式を比較する。原典は再開時に2拍巻き戻し、保持中ノーツをdoneにする仕様のため、要求に対する採否は未確定。原典の再開方法をそのまま採用しない。
- 仕様照合: https://www.w3.org/TR/webaudio-1.1/ のgetOutputTimestampは出力側contextTimeとperformanceTimeを対応させる。出力時刻を利用する方式ではoutputLatencyを再度引かない。currentTimeとの差を出力遅延の真値にしない。未処理時の両値0やsuspend中の外挿に注意。 https://developer.mozilla.org/en-US/docs/Web/API/AudioContext/outputLatency は2025年3月以降の最新ブラウザ対応を示すが旧版は要確認。
- 独立実例・反証: https://web.dev/articles/audio-output-latency のWebCodecs/AudioWorkletとcanvas映像同期デモは音声出力遅延を視覚側に反映する例。 https://github.com/WebAudio/web-audio-api/issues/2461 には2026-04-02付のFirefoxのcontextTime更新間隔・performanceTime対応に関する利用者報告がある。 https://bugzilla.mozilla.org/show_bug.cgi?id=2085696 は取得時ASSIGNEDで出力遅延分のperformanceTime誤差を扱う。 https://github.com/takumayellow/syncadence-v2/blob/main/docs/research/03-web-audio-timing.md は日本語の別リズムゲーム設計資料で、Safariの時刻単位不具合やイベント時刻の扱いを記載。後者は設計資料であり動作実証として数えない。ブラウザ不具合は対象版で再現確認が必要。
- 局所算術試験（原典式を手動転記したJavaScript、実ブラウザ/上流コード実行ではない）4/4一致: audioTime=12, audioStart=10, latency=.1, offset=20ms → 曲位置1.92秒; outputLatency=.4 → .25秒（原典の上限による150ms差、要注意）; outputLatencyなし/baseLatency=.02 → .02秒; performance時刻1000→1010msの入力変換 → 曲位置1.93秒。これらは合成入力の算術確認であり音声出力・判定品質の合格ではない。
- 未確認: 実ブラウザでの音声出力・Bluetooth/USB機器切替、タイムスタンプ精度、フレーム落ち、ポーズ時のホールド/振付状態、実VRM・実曲との同期。次回候補: ブラウザ実装のWeb Platform Tests、WebKitの修正原典、音声出力時計とAnimationMixerの絶対時刻制御の比較。今回の保存は調査記録のみ。外部コードや素材の複製、ゲーム制作、ロードマップ変更はなし。


## 2026-12-16｜音楽基準のAnimationMixer時刻制御と再開時のループ状態
- 正本取得: ROADMAP.md 9ed58df06c531c5ab382bed6e9f5977aca71c9bb、GAME_REQUIREMENTS.md c72bf6475fd8db5e23f8f386c0bb5fcab0822114。前回の音声時計調査に対する新規の描画側調査。
- 原典: https://github.com/mrdoob/three.js/tree/7332f52c48fc0748187a71fae1f9bd08adab4403 （dev、2026-12-16 01:53:19 UTC、package.json上0.187.0。公開npm版と同一とは未確認）。GitHub APIで以下4ファイル全文取得。
- https://github.com/mrdoob/three.js/blob/7332f52c48fc0748187a71fae1f9bd08adab4403/src/animation/AnimationMixer.js blob fc99de21179d2b97ba3d00a25023043d6b331da7。setTimeはmixer.timeと各action.timeを0、_loopCountを-1にしてupdate(time)を呼ぶ。公式 https://threejs.org/docs/pages/AnimationMixer.html によれば入力時刻はmixer.timeScaleの影響を受ける。ポーズ中timeScale=0のまま絶対時刻を指定する方式は要注意。
- https://github.com/mrdoob/three.js/blob/7332f52c48fc0748187a71fae1f9bd08adab4403/src/animation/AnimationAction.js blob 7aaf6e58fb8b7fe34886939b3ac9fb298710b28e。resetはpaused/enabled/time/loopCount/startTimeを初期化しfade/warpを停止する。startAtはmixerの全体時刻に対して開始を予約する。成功→MISS→次成功の状態遷移では単なる時刻設定とaction状態初期化を区別する必要がある。
- https://github.com/mrdoob/three.js/blob/7332f52c48fc0748187a71fae1f9bd08adab4403/LICENSE blob 8ada2a5f982916b0ba4b7a0aa7de347587e745d7 MIT、著作権・許諾文保持で商用利用・再配布可。VRMや振付素材は別権利。package.json blob c32256d0a31078d8a046ae749d0a7efa374def84、ES modulesおよびCJS配布入口、ブラウザ向け。three-vrmとの版互換は未確認。
- 反証: https://github.com/mrdoob/three.js/issues/35855 （2026-12-06）では旧setTimeがループ回数を保持し、有限反復の早期終了やPingPongの方向異常を起こすとの報告。今回取得したdevにはループ回数リセットが存在するため、旧報告を現devにそのまま適用しない。ただし同報告にある滑らかな補間の端点キャッシュ問題まで修正されたかは未確認。独立解説 https://salivity.github.io/three.js/article/manual-animation-mixer-stepping-with-set-time-in-three-js は絶対時刻による手動ステップの用途を説明するが、ゲームの状態遷移の安全性は保証しない。
- 適用候補: 音声時計からの経過差分をupdateに渡す通常再生と、明示的な再開/シーク時のみsetTimeを使う方式を比較。全フレームsetTimeで有限ループやfade/warpが正しく進むと仮定しない。フレーム欠落・ポーズ復帰・MISS直後・有限反復・PingPong・滑らかな補間・VRM物理更新を別々に検証する。今回の実取得4件、ソース静的確認のみ、実行試験0件。独立した実機報告・論文の追加確認、固定版の上流テスト実行、実VRMでの再現は未実施。次回は公開テストとthree-vrm依存版の照合を優先する。


## 2026-12-16｜VRM物理更新と音声時計の分離・依存版の照合
- 正本取得: ROADMAP.md 9ed58df06c531c5ab382bed6e9f5977aca71c9bb、GAME_REQUIREMENTS.md c72bf6475fd8db5e23f8f386c0bb5fcab0822114。既存の音声時計・Mixer調査に対する追加。
- 原典 three-vrm v3.6.1 固定commit 4478c349d62cc5537b94b64c473a1bc04ef30f65（2026-12-01 08:34:47 UTC）。以下5ファイル全文取得。
- https://github.com/pixiv/three-vrm/blob/4478c349d62cc5537b94b64c473a1bc04ef30f65/packages/three-vrm/package.json blob cfafd6ec5e0088ce3b54f28b412cbd8c4ed83f5e。peerDependencies three >=0.137、開発依存 ^0.186.0。ESM/CJS入口あり。VRM core、MToon、node constraint、springbone等に依存。広いpeer範囲は全組合せの動作保証ではない。前回のthree.js 0.187.0開発版より、まず公式例の0.186.0を比較基準にする候補。https://github.com/pixiv/three-vrm/releases/tag/v3.6.1 はWebGPU MToonNodeMaterialにr174以上を要求する。
- https://github.com/pixiv/three-vrm/blob/4478c349d62cc5537b94b64c473a1bc04ef30f65/packages/three-vrm/examples/basic.html blob af7f380de8beee8cef09a0bd90ef0b87d9402183。three@0.186.0と同版addonsのimportmap、GLTFLoader、VRMLoaderPlugin、WebGLRenderer、Timer.getDelta、VRM.update、描画の順序。モデルは別権利。VRMUtilsの頂点削減・骨格統合・モーフ統合も例示されるが本ゲームでの性能効果未測定。
- https://github.com/pixiv/three-vrm/blob/4478c349d62cc5537b94b64c473a1bc04ef30f65/packages/three-vrm/src/VRM.ts blob c85ce1ce58ffaaffa36c28994bc42d2138e5e456。update(delta)はcore→node constraint→springbone→materialの順。曲内絶対時刻をdeltaに直接渡さない。
- https://github.com/pixiv/three-vrm/blob/4478c349d62cc5537b94b64c473a1bc04ef30f65/packages/three-vrm-springbone/src/VRMSpringBoneJoint.ts blob a995ab39e9d9d4dc14fbfb6928a8427ff2ffc690。delta<=0は早期return。慣性項は前回との差に(1-dragForce)を掛け、剛性・重力項はdeltaに比例。過去状態を保持するため、曲位置のシークと物理更新は同一操作ではない。https://github.com/vrm-c/vrm-specification/blob/master/specification/VRMC_springBone-1.0/README.md の擬似コードとも整合。
- https://github.com/pixiv/three-vrm/blob/4478c349d62cc5537b94b64c473a1bc04ef30f65/LICENSE blob ed87d5f2705cf27f2bba838cfb7aebaba004ba49。MIT、著作権・許諾文保持で商用利用・改変・再配布可。モデル/楽曲/振付は別権利。
- 独立比較: https://github.com/vrm-c/UniVRM/issues/425 （2020-06-07、Unity版0.55.0）で高FPS時の揺れ異常と固定更新への変更を利用者が報告、開発者は0.56から選択可能と回答。https://github.com/vrm-c/UniVRM/issues/2411 （2024-08-24、0.125.0）でもFPS依存の報告。別ランタイムの報告でありthree-vrmでの再現証拠ではない。https://vrm.dev/api/springbone/vrm0/VRM_VRMSpringBone/ に手動更新方式あり。https://developer.mozilla.org/en-US/docs/Web/API/Window/requestAnimationFrame は背景タブで描画更新が停止する場合を説明。音声時計と物理更新を分け、復帰時の再同期・物理状態リセットまたは有限サブステップを比較する。固定刻みや上限の数値は未採用。
- 実取得5件、静的確認のみ。実行試験0件、論文追加照合なし。次回は同一モデル・同一振付で30/60/144Hzと背景復帰の比較に使える公開テスト、Timerのvisibility処理、springbone resetの固定版ソースを調べる。ゲーム制作・他ファイル変更なし。


## 2026-12-16 14時｜背景復帰時の負のdeltaとSpringBoneリセット
- 正本取得: ROADMAP.md 9ed58df06c531c5ab382bed6e9f5977aca71c9bb、GAME_REQUIREMENTS.md c72bf6475fd8db5e23f8f386c0bb5fcab0822114。既存台帳の物理更新調査を継承。
- Three.js r186 https://github.com/mrdoob/three.js/blob/r186/src/core/Timer.js blob 5c848a61f7b8ae9dea52478cfa00bfcebd480d55 全文取得。connect(document)はvisibilitychangeを登録し、可視復帰時reset()がperformance.now()を基準にする。update(timestamp)は指定された時刻を優先するため、復帰時のフレーム時刻がresetより古ければ負のdeltaが発生し得る。hidden中はdelta=0。ブラウザDOMとperformance APIに依存。r186のLICENSE blob 8ada2a5f982916b0ba4b7a0aa7de347587e745d7 全文取得、MIT（著作権・許諾文保持で商用・再配布可）。タグとblobを記録、タグのcommit日時は未確認。
- three-vrm v3.6.1固定commit 4478c349d62cc5537b94b64c473a1bc04ef30f65（2026-12-01） https://github.com/pixiv/three-vrm/blob/4478c349d62cc5537b94b64c473a1bc04ef30f65/packages/three-vrm-springbone/src/VRMSpringBoneManager.ts blob 2c0c76058fee0d067238197943e47713b5458bd7 全文取得。reset()は依存順にjointの行列更新とresetを実行。update(delta)は祖先行列・各joint・疎なチェーンの子行列を更新する。既存MIT確認済み版。曲位置復帰後の物理状態再初期化候補だが見た目の連続性は未検証。
- 独立実例 https://github.com/gamedev-skills/awesome-gamedev-agent-skills/blob/main/skills/web-engines/threejs-scene-setup/SKILL.md blob 13bf3cd1df7c4991ed583d3c5a449545177ae61a 全文取得（本文の検証日2026-12-14、mainのcommit未固定、ライセンス未確認につき転載・採用保留）。update()引数なしと非負clampを提案。関連報告 https://github.com/gamedev-skills/awesome-gamedev-agent-skills/issues/29 は検索で発見、原典issue本文は未取得。公式 https://threejs.org/docs/pages/Timer と比較し、引数省略が可能と確認。固定刻みの別分野比較 https://box2d.org/documentation/md_simulation.html および https://new.gafferongames.com/post/fix_your_timestep/ （2004年）では固定刻みとサブステップ、蓄積時間の管理を説明。Box2Dの数値をVRM品質基準に転用しない。日本語検索も実施したが独立日本語一次資料・学術論文の追加取得なし。
- 局所算術試験 3/3: [{"reset":1000,"frame":998,"expected":-0.002,"actual":-0.002},{"reset":1000,"frame":1003,"expected":0.003,"actual":0.003},{"reset":1000,"frame":1000,"expected":0,"actual":0}]。原典の差分式を手動転記した合成入力でありTimer本体・実ブラウザ実行ではない。負のdeltaを物理蓄積へ渡さない対策候補と、音声時計の曲位置をclampで捨てない設計を分離。背景復帰時に音声が継続した場合は曲位置を再取得し、停止した場合は同位置から再開する方式を比較。固定刻み・最大サブステップ・リセットの採用は未決定。
- 公開ファイル全文取得4件（うちライセンス1件）、算術試験3件、実VRM/ブラウザ試験0件。次回は上流Timerテスト、SpringBone joint.resetの具体的状態、30/60/144Hzの同一振付比較に使える実テストを探索。今回の変更は担当A台帳のみ。


## 2026-12-16 15時｜SpringBoneの復帰状態と固定刻みの比較
- 正本取得: ROADMAP.md 9ed58df06c531c5ab382bed6e9f5977aca71c9bb、GAME_REQUIREMENTS.md c72bf6475fd8db5e23f8f386c0bb5fcab0822114。既存の背景復帰調査に追加する新しい関数の確認。
- 既取得のthree-vrm v3.6.1固定版 VRMSpringBoneJoint.ts（blob a995ab39e9d9d4dc14fbfb6928a8427ff2ffc690）を再取得し、未記録のreset()を確認。初期ローカル回転へ戻し、親行列からworld行列を再計算し、center座標のcurrentTailを求めprevTailへ複製する。過去の慣性を消す処理であり、復帰前の揺れを保存する操作ではない。MIT確認済み版。既存URLの再掲は省略。
- 日本語一次資料 https://vrm.dev/release/112/v0.127.1/ はUniVRMの一時停止・初期回転へのリセット・再構築を区別する。https://vrm.dev/en/api/spring/spring_and_scaling/ はチェーンの順序依存と初期状態・実行中状態の違いを説明。Unity側の機能をthree-vrmに直接流用可能とはしない。https://github.com/vrm-c/UniVRM/blob/master/Packages/VRM/Runtime/SpringBone/VRMSpringBone.cs のWeb閲覧でLateUpdate/FixedUpdate/ManualUpdateの区別を確認（固定commit・ライセンス未取得、採用保留）。
- 独立研究 https://cal.cs.umbc.edu/Papers/Liu-2013-FSO/Liu-2013-FSO.pdf (Liu et al., 2013, Fast Simulation of Mass-Spring Systems) は固定刻みを使う別の陰的積分方式。https://www.sci.brooklyn.cuny.edu/~meyer/CISC3600/Materials/4_3Real_Time_Physics.pdf#page=52 の講義資料も描画と物理刻みを分離する方式を説明。論文・講義は検索で得た該当箇所のみ確認、全文取得・実装採用なし。
- 合成算術比較: 慣性項だけに毎更新0.9を乗じる単純モデルの1秒後の残存比 [{"hz":30,"remaining":0.04239115827521624},{"hz":60,"remaining":0.001797010299914434},{"hz":144,"remaining":2.575854686758998e-7}]。3条件を計算した。実SpringBoneの拘束・重力・剛性・衝突を省いたため、実際の髪の軌跡や品質を示さない。固定刻みで更新回数を揃える方式と、復帰時resetによる慣性消去を別々に評価する。音楽の時刻は物理刻みの累積で代用しない。
- 上流テスト候補 three.js r186 test/unit/src/core/Timer.tests.js の取得は404 NOT_FOUND。存在しないと断定せず、次回はツリーから実在するテストパスを探索する。公開ソース全文再取得1件、新規ファイル取得0件、算術比較3条件、実ブラウザ・実VRM試験0件。今回の変更は担当A台帳のみ。


## 2026-12-16 16時｜上流アニメーション回帰テストの実取得
- 正本取得: ROADMAP.md 9ed58df06c531c5ab382bed6e9f5977aca71c9bb、GAME_REQUIREMENTS.md c72bf6475fd8db5e23f8f386c0bb5fcab0822114。前回404だったTimerテストについて、https://api.github.com/repos/mrdoob/three.js/git/trees/r186?recursive=1 を取得。tree SHA 9b4a2ac29c63ccb43fd51c5661f2f873ac2c39b8、truncated=false。Timer名のテストはこのツリーに見当たらず、実在するAnimationMixer/Actionテストへ取得経路を変更。
- https://github.com/mrdoob/three.js/blob/r186/test/unit/src/animation/AnimationMixer.tests.js blob 6be0fe8d799d1ffc782ebcc1c144713793dc7ef0 全文取得。stopAllActionは2クリップを同時に再生後停止し、位置(0,0,0)、スケール(1,1,1)への復元と停止状態を期待する。MISS時に全停止すると姿勢が元へ戻る可能性を検証する材料。VRMの自然な待機復帰を保証しない。
- https://github.com/mrdoob/three.js/blob/r186/test/unit/src/animation/AnimationAction.tests.js blob fb399f38e431bd63fdc6cf91060bcaadf47c40fe 全文取得。reset、isRunning、startAt、LoopOnce/Repeat/PingPong、fadeIn/Out、crossFadeFrom/ToをQUnitで検査。crossFadeの期待重みは進行25/50/75%で新旧0.25/0.75、0.5/0.5、0.75/0.25。終了時1/0。startAt(2)はupdate(1)の1回目で未開始、2回目で開始を期待する。resetテストはstop経由であり任意の途中状態からの直接resetを網羅しない。単純Object3DとNumberKeyframeTrackの試験であり、VRM全身・接地・音楽との同期は別試験が必要。
- https://github.com/mrdoob/three.js/blob/r186/test/unit/README.md blob edf4bb7b574469f3dbc37ba2cb9a65e037026640 全文取得。npm install後、npm run test-unit または test-unit-headful。依存はQUnit、Three.jsソース、ブラウザ試験環境。r186のMITライセンスは既取得（著作権・許諾文保持で商用利用・改変・再配布可）。今回タグとblobで固定、commit日時は未確認。
- 独立資料: https://developer.mozilla.org/ja/docs/Web/API/Window/requestAnimationFrame は描画頻度がリフレッシュレートに依存し背景タブでは停止する場合を説明。https://developer.mozilla.org/en-US/docs/Web/API/Page_Visibility_API. はfocus/blurと実際の可視状態の区別を説明。日本語利用者事例 https://zenn.dev/tamatamatama/articles/138ac01b4413b9 （検索時約3か月前公開）はヘッドレスChromiumで2秒間のrAFが2回、起動条件変更後107～121回と報告するが、ゲーム時間の問題はそれだけでは解消しなかった。実機とヘッドレスの結果を混同しない。事例の再現・ライセンス未確認、コード転載なし。
- 新規公開ファイル全文取得3件、ツリー取得1件、実行試験0件。上流の期待値を取得したが実行済みではない。次回は固定版の実行環境・テスト依存と、音声時計を含む独立ブラウザ試験候補を調査。論文追加取得なし。今回の変更は担当A台帳のみ。


## 2026-12-16 17時｜仮想時計と実音声時計の独立検証
- 正本取得: ROADMAP.md 9ed58df06c531c5ab382bed6e9f5977aca71c9bb、GAME_REQUIREMENTS.md c72bf6475fd8db5e23f8f386c0bb5fcab0822114。既存台帳を取得し前回のアニメーション試験に追加。
- Playwright v1.64.0 の固定タグから4ファイル全文取得。https://github.com/microsoft/playwright/blob/v1.64.0/packages/playwright-core/src/server/clock.ts blob cc918367134fb3c52f03934ce94512a571043ab3 はfastForward/runForの操作をフレームへ伝達する。https://github.com/microsoft/playwright/blob/v1.64.0/packages/injected/src/clock.ts blob b4cda8de57678021a87a207dc2c5cda7bcdcf5f5 はrAF、performance等の仮想化を実装。AudioContextは今回確認した仮想化対象に含まれない。https://github.com/microsoft/playwright/blob/v1.64.0/package.json blob 0136810aa8b728041783ba653b8c9a757f744673 は内部開発環境Node>=20、version 1.64.0。https://github.com/microsoft/playwright/blob/v1.64.0/LICENSE blob df112373eb2e23e459bf93ec412be1764dc5a38b はApache-2.0、注入時計ソースにはBSD系の別著作権・再配布条件も存在。商用利用候補だが再配布時は該当通知・条件を維持する。タグのcommit日時未取得。
- 仕様 https://playwright.dev/docs/clock および https://playwright.dev/docs/api/class-clock : runForは期間中のコールバックを進め、fastForwardは期限到来タイマーを最大1回発火させる。前者は連続更新、後者は長時間中断の模擬候補。AudioContextの実出力時計や実FPSを仮想時計の進行と同一視しない。
- 反証 https://github.com/microsoft/playwright/issues/43214 はv1.63/1.64の初期化スクリプトと時計再生の順序で新ページが実時間に戻る報告。2026-10-08に#43224で閉鎖と検索結果に表示。修正済み配布版は未確認。独立比較 https://spotify.github.io/web-audio-bench/ はOfflineAudioContextで音声処理速度を測定するが実音声出力遅延とは異なる。
- 適用候補: 仮想時計による入力/状態遷移試験、実時計による音声/描画/VRM同期試験、オフライン音声処理試験を分離。仮想時計で1秒進めても音声出力が1秒進んだと判定しない。選曲画面からゲーム画面への遷移時の時計状態も検査対象とする。新規公開ファイル取得4件、実行試験0件。日本語検索も実施したが独立日本語資料・論文の取得なし。次回は修正PRの固定版とWeb Audioの上流試験を探索する。今回の変更は担当A台帳のみ。


## 2026-12-16 18時｜Web Audio再開時の独立上流試験と出力時計
- 正本取得: ROADMAP.md 9ed58df06c531c5ab382bed6e9f5977aca71c9bb、GAME_REQUIREMENTS.md c72bf6475fd8db5e23f8f386c0bb5fcab0822114。既存台帳の仮想時計調査に追加。
- WPT固定commit 577cf22b9f9d6737e84e3a32a27295099600dab4（2024-10-08） https://chromium.googlesource.com/external/w3c/web-platform-tests/+/refs/tags/merge_pr_48509 はAudioWorklet生成時刻とAudioContext取得時刻の競合による不安定試験を修正。初回suspend後に比較する方式。原典3ファイル全文取得。
- https://github.com/web-platform-tests/wpt/blob/577cf22b9f9d6737e84e3a32a27295099600dab4/webaudio/the-audio-api/the-audiocontext-interface/processing-after-resume.https.html blob a456f88e186c20b58856fdec2beb1493b0657a0d。resume前後に生成した2ノードについてsuspend後の時刻一致、処理回数×128とフレーム差の一致、両ノードのcurrentFrame一致を期待。testharness.js、testharnessreport.js、HTTPS環境、AudioWorklet対応ブラウザに依存。128はこの試験の前提であり将来の可変quantumへ無条件適用しない。
- https://github.com/web-platform-tests/wpt/blob/577cf22b9f9d6737e84e3a32a27295099600dab4/webaudio/the-audio-api/the-audioworklet-interface/processors/port-processor.js blob 8def5a61d7e4f130d6e2d41407c016e769ea9132。PortProcessorがcurrentTime/currentFrame/processCallCountをメッセージで返す。音声出力の物理測定ではない。
- LICENSE取得404後、https://github.com/web-platform-tests/wpt/blob/577cf22b9f9d6737e84e3a32a27295099600dab4/LICENSE.md blob 39c46d03ac2988226f949ee7ab3c7347d5481bd8 を取得。BSD-3-Clause、著作権・条件・免責保持、無断推薦表示禁止。商用利用・改変・再配布候補。
- 仕様 https://www.w3.org/TR/webaudio-1.1/ はgetOutputTimestampの2時刻から出力時刻を推定する方法と、currentTimeとの差を出力遅延とみなさない注意を記載。 https://github.com/WebAudio/web-audio-api/issues/2461 （2021–2022）で実装者がレンダリングブロック単位の時計と補間の違いを議論。日本語 https://developer.mozilla.org/ja/docs/Web/API/AudioContext/outputLatency と独立開発資料 https://github.com/takumayellow/syncadence-v2/blob/main/docs/research/03-web-audio-timing.md を照合。後者はWeb本文の確認のみ、固定版・権利・実動作未確認。音声出力時刻の推定にoutputLatencyを重複加算しない方式を比較候補とする。
- 合成算術試験（上流のフレーム数一致式を転記、実ブラウザ実行ではない） [{"start":0,"end":1280,"count":10,"expected":true,"actual":true},{"start":128,"end":1280,"count":9,"expected":true,"actual":true},{"start":128,"end":1280,"count":8,"expected":false,"actual":false}]。期待値一致 3/3。処理欠落を検出する負例を含む。
- 新規公開ファイル全文取得3件、合成試験3件、実ブラウザ/実VRM試験0件。学術論文追加取得なし。次回は出力時刻の上流テスト、実音声・画面同期の測定用公開コードを探索。今回の変更は担当A台帳のみ。


## 2026-12-16 19時｜音声出力機器切替時の時計逆行と物理同期測定
- 正本・既存台帳3件取得済み。前回の再開試験に追加する独立した機器切替試験。
- WPT固定commit 03fbb71b613178d131ff874e2eb4e3dc6466e7ce（2025-08-26 UTC） https://github.com/web-platform-tests/wpt/blob/03fbb71b613178d131ff874e2eb4e3dc6466e7ce/webaudio/the-audio-api/the-audiocontext-interface/context-time-monotonic-on-setsinkid.https.html blob e9c2b39cc096cfc92f0257c13d91552597a9689f 全文取得。currentTimeと出力contextTimeがsetSinkId前後で逆行せず、その後進行することを検査。HTTPS、testharness、AudioContext.setSinkId、列挙可能な音声出力2台以上が必要。250ms待機と1秒未満の時計差は上流試験条件でありゲームの許容遅延ではない。LICENSE.md再取得 blob 39c46d03ac2988226f949ee7ab3c7347d5481bd8、BSD-3-Clause、通知・条件・免責保持と無断推薦禁止で商用利用・改変・再配布可。
- Chromium修正記録 https://chromium.googlesource.com/external/github.com/web-platform-tests/wpt/+/refs/tags/epochs/twelve_hourly/2025-08-27_02H に出力先再生成中のゼロ時刻への逆行と修正、macOS手動確認が記載。 https://chromium-review.googlesource.com/c/chromium/src/+/6846925 は同記録の修正先（個別本文未取得）。配布ブラウザ版・Windows実機未確認。曲位置の巻戻り、二重判定、振付再開始を防ぐため異常時計の検出と再同期を比較候補とする。setSinkId非対応環境は通常出力のまま別途検証。
- 独立研究 Reimers & Stewart, 2016-07-15, https://doi.org/10.3758/s13428-016-0758-5 （https://pmc.ncbi.nlm.nih.gov/articles/PMC5003904/）はBlack Box Toolkitで音・画面の実際の開始差を計測、当時のJavaScript環境で35–61msの音声遅れを報告。現行ブラウザや本ゲームの閾値ではない。Newell, 2024-06-05, https://www.tdcommons.org/dpubs_series/7076/ は画面センサーと音声信号の相関による連続計測を記述、CC BY 4.0の技術開示であり実装コード取得ではない。日本語 https://developer.mozilla.org/ja/docs/Web/API/AudioContext/getOutputTimestamp と仕様 https://www.w3.org/TR/webaudio-1.0/ を照合。時計推定と物理出力測定を区別する。研究本文の該当箇所をWeb確認、PDF・付属データ未取得。
- 合成試験: a/b=切替前の処理/出力時計、c/d=切替直後、e/f=後続。上流の比較条件を転記し正常・ゼロ逆行・過大ジャンプ・停止を比較。[{"a":10,"b":9.8,"c":10.2,"d":10,"e":10.5,"f":10.3,"expected":true,"actual":true},{"a":10,"b":9.8,"c":10.2,"d":0,"e":10.5,"f":0.3,"expected":false,"actual":false},{"a":10,"b":9.8,"c":11.2,"d":11,"e":11.5,"f":11.3,"expected":false,"actual":false},{"a":10,"b":9.8,"c":10.2,"d":10,"e":10.2,"f":10,"expected":false,"actual":false}]。一致 4/4。実ブラウザ試験ではない。
- 新規公開ファイル全文取得1件、ライセンス再取得1件、合成試験4件、実ブラウザ/VRM試験0件。次回は音画同期の公開測定実装・独立データ、出力先変更のブラウザ互換性を探索。今回の変更は担当A台帳のみ。


## 2026-12-16 20時｜外部録画による音画同期測定 Metiq
- 正本ROADMAP.md、GAME_REQUIREMENTS.md、既存台帳を取得。音声時計の内部検査とは別に、外部録画から音画差とフレーム欠落を測定する候補を収集。
- https://github.com/chemag/metiq のmasterから6ファイル全文取得。main指定は404（No commit found for the ref main）、masterで解消。固定commit/更新日は未取得、以下のblob SHAで取得内容を識別する。
- README.md e4f7ed0d8ce99403c440bb1fbcec4712891623fb: 基準映像の連番と周期的chirpを対応させ、録画後の音声マークと映像番号の差を測る。Gray codeとArUcoで隣接フレーム混合に対応。著者の実測例は端末・録画条件依存であり本ゲームの合格値にしない。
- src/metiq.py 28c2765b3f53cf069d339c6cb3fb0349c147f8e9: CLI入口main、get_options。src/vft.py 516311d69a324ac3cfdc7933935d35d7b8f8c7cb: generate_graycode、graycode_parse、detect_tags、gray_bitstream_to_num。src/media_analyze.py d8855d6b6fe71a9bb9113f0f2d67decd0315aef5: calculate_avsync、match_video_to_audio_timestamp、calculate_video_playouts、avsync_stats_function。音画差の平均・分散・分位点を扱う。ブラウザ内ライブラリではなく外部検証用Python CLI候補。
- requirements.txt cb409c406ea17e5a335b5db0e84b521819326251: numpy、scipy、graycode、opencv-contrib-python-headless、pandas、Shapely、matplotlib。READMEにはFFmpegも記載。依存版固定・Windows動作は未確認。LICENSE df793b15abe57763d8d6f7df44e0c36b14857f3e: BSD-3-Clause、Meta Platforms 2023、著作権・条件・免責保持、無断推薦禁止で商用・改変・再配布可能。動画素材と依存の権利は別確認。
- 独立比較 https://psychopy.org/general/timing/ は外部光センサー・マイクによる実測とジッタ評価を推奨。https://psychtoolbox.org/docs/PsychPortAudioTimingTest は光センサーとマイクによる同時出力検証。日本語 https://h-path.co.jp/service_product/latencymeasurementunit_multi_sound_latency/ は同様の物理計測方式の製品例（購入しない）。https://github.com/jmkao/ltc-sync はLTC音声と映像OCRによる別方式、権利未確認で採用保留。https://github.com/distribtech/lipsync-monitor は発話顔の動きを必要とするため音楽のみの全身ダンス測定には不適合。各比較はWeb本文確認、実ソース取得なし。
- STEP DRIVEへの適用候補: 検証用の拍マーカーと画面フレーム識別子を同時に出し、既存カメラ・マイクで録画して音画差・欠落を測る。録画系自体の遅延校正が必要。マーカー同期は自然な振付や接地の正解ではないため別途評価する。追加購入なし。
- 新規公開ファイル取得6件、実行試験0件、実VRM試験0件。論文追加取得なし。次回は固定commit、上流の既知遅延テスト、基準動画の権利と取得方法を確認。今回の変更は担当A台帳のみ。


## 2026-12-16 21時｜Metiq固定版とOpenCV互換性の上流回帰試験
- 正本2件と既存台帳を取得。前回未確定だった固定版を取得: https://github.com/chemag/metiq/commit/10b15cbf091b2aae756df95b577581df9cc07a9b (2026-08-22 18:07:13 UTC)。コミット説明はOpenCV 4の列ベクトルと5の一次元ID配列の差によるスカラー添字エラーの修正。
- https://github.com/chemag/metiq/blob/10b15cbf091b2aae756df95b577581df9cc07a9b/src/aruco_common.py blob 716708948d5450def1d5fc1840d74474a9c379a0 全文取得。normalize_aruco_ids はNoneを保持し、それ以外をint32一次元配列に変換。detect_aruco_tagsは旧APIと4.7以降のAPIを分岐。generate_aruco_tagも旧・新APIを切替。
- https://github.com/chemag/metiq/blob/10b15cbf091b2aae756df95b577581df9cc07a9b/test/test_aruco_compat.py blob 9149f064489930950aaf70b8432c2219118d87f0 全文取得。unittestで列ベクトル[[2],[7],[0],[1]]、一次元[2,7,0,1]の双方に同じshape (4,)と値を期待し、未検出Noneも保持する3試験。実行は未実施。録画マーカーの誤検出や測定欠落をゲームの同期不良と誤認しないための検証候補。
- 固定版LICENSEとrequirements.txtを再取得し前回blobと一致。BSD-3-Clause（通知・条件・免責保持、無断推薦禁止）、商用利用・改変・再配布可。Python、numpy、opencv-contrib-python-headless等が必要だが依存版未固定。Windows実行未確認。READMEの校正手順をWebで再確認し、測定系の偏りをaudio-offsetで補正することを確認。公開基準動画の個別権利・既知遅延データは未取得。代替は既取得の光センサー方式だが追加購入なし。
- 新規公開ファイル全文取得2件、再取得2件、コミット取得1件、実行試験0件。独立資料・論文の新規取得なし。次回は既知遅延の上流テスト、基準動画の権利とWindows依存固定を探索。今回の変更は担当A台帳のみ。


## 2026-12-16 22時｜既知遅延の生成用ソースと上流試験の欠陥
- 正本2件・既存台帳全文取得。Metiq既取得固定版（2026-08-22）の新規5ファイルを全文取得。以下は同版のBSD-3-Clause条件（通知・免責保持、無断推薦禁止）で利用候補。生成素材の個別配布条件は未確定、動画転載なし。
- https://github.com/chemag/metiq/blob/10b15cbf091b2aae756df95b577581df9cc07a9b/test/verify_generate.py blob a34f304658b4f340cb437226ef0c23ae8a0451ee: generate_test_file、add_delay、write_frame。12秒、1280x720、30fps原画、16kHz音声、3秒周期の合成信号。音声遅延をサンプルの挿入・削除で作り、黒画面・停止フレームを注入、FFmpegでMOVに合成。外部録画なしで既知条件を作る候補。numpy、OpenCV、graycode、scipy、FFmpeg、同リポジトリ内モジュール依存。非整数の出力FPS倍率はintで切り捨てるため任意FPS対応とはみなさない。
- https://github.com/chemag/metiq/blob/10b15cbf091b2aae756df95b577581df9cc07a9b/test/tests.py blob 2b9708c9c889914d7234c2f5f6c7c6c0d2f3cd: E2ETests 12メソッド、既知遅延の期待値はvideo_delay-audio_delay。音声30ms遅れ=-0.03秒、30ms先行=+0.03秒、双方200ms遅れ=0秒、音声200ms/映像500ms=+0.3秒。重要な反証: test_6はsettings定義のみで生成・解析・検証を呼ばない。ほかのテストもverify_metiq_cliのFalse戻り値をassertしていないため、測定不一致でもunittest成功になり得る。test_5の説明100msと実入力200msも不一致。既存試験を無修正で合格証拠にしない。
- https://github.com/chemag/metiq/blob/10b15cbf091b2aae756df95b577581df9cc07a9b/test/verify_config.py blob 37eaeee3a32c982d2e5bbbf6d0cd27dc5a1ce42a: PREC=0.01秒は測定器の上流試験許容差でありゲーム品質閾値ではない。
- https://github.com/chemag/metiq/blob/10b15cbf091b2aae756df95b577581df9cc07a9b/Makefile blob 0ff44def391ef6c4b3a3e127af7b6e7ae85f90fa: venv-verifyでpip checkとcv2/metiq importを実行。bin/python、POSIX環境変数構文を使用するためWindowsネイティブでそのまま動作するとは判断しない。依存固定版未確定。
- https://github.com/chemag/metiq/blob/10b15cbf091b2aae756df95b577581df9cc07a9b/src/media_generate.py blob 8693b0f65dde32e663f1f02075e366002ef80683: media_generateは映像とWAVを一時生成しFFmpegで映像コピー/AAC音声のMP4に多重化。既存動画を再配布せず基準信号を生成する代替経路。実生成・解析は未実施。
- testディレクトリ取得はUNKNOWN: Action failed。Makefileのtestターゲットから実在するtest/tests.pyへ辿り取得成功。日英Web検索を実施したが今回の独立資料・論文の新規取得は0件。新規公開ソース全文5件、実行試験0件。次回は上流試験の実行環境・False検出の独立検証、生成素材の権利確認。変更対象は担当A台帳のみ。


## 2026-12-17 00時｜前回未保存の検証回収とAV-SyncBench権利確認
- 正本2件と既存台帳を取得。前回23時の記録が存在しないことを確認し、原典を再取得。CPython v3.12.0 の3ファイル全文取得: https://github.com/python/cpython/blob/v3.12.0/Lib/unittest/case.py blob 001b640dc43ad69aa4ea7d304c5a667424d031f8 ; https://github.com/python/cpython/blob/v3.12.0/Lib/test/test_unittest/test_case.py blob ed5eb5609a5dd10ff26ba42b82f38102c9df561e ; https://github.com/python/cpython/blob/v3.12.0/LICENSE blob f26bcf4d2de6eb136e31006ca3ab447d5e488adf。PSF License Version 2の条件に従う商用・改変・再配布候補。unittestの_callTestMethodとassertTrueを参照。固定タグ、commit日時未取得。
- 独立仕様 https://docs.python.org/ja/3/library/unittest.html と https://pytest.org/en/stable/how-to/assert.html を確認。戻り値だけでは失敗にならない。今回Linux Python 3.13.5の実unittestで4ケース実行: Falseを無視=ok、Falseをreturn=ok（DeprecationWarning）、assertTrue(False)=FAIL、assertTrue(True)=ok。4件中失敗1、エラー0、意図した結果4/4。Metiq本体ではなく最小再現。後続の測定テストでは不合格を明示的にassertする候補。ゲーム品質判定ではない。
- AV-SyncBench原典 https://arxiv.org/abs/2607.00726 (2026-07-01)、https://www.isca-archive.org/interspeech_2026/zhou26g_interspeech.html (DOI 10.21437/Interspeech.2026-2177)。3,269動画、38,390評価サンプル、時間ずれ・局所ジッタ・速度変化と意味的変化を分離。論文概要とデータ構築箇所をWeb確認。動画は独立した複数人の確認を経るがVRM接地の正解ではない。
- https://github.com/Duck-Boss/AV-SyncBench/blob/main/README.md blob 4d91c31a5abe85c2e293b1201edc1f33e9637a1d と https://github.com/Duck-Boss/AV-SyncBench/blob/main/THIRD_PARTY_NOTICES.md blob d5de2c41c8ff89064b98889a971a059242feec37 を全文取得。Linux/Git/FFmpeg、モデル別環境が必要。ImageBind環境はCUDA12.6/PyTorch2.10/Decord。モデル比較は原音画ペアのスコアが改変ペアを上回るかで、同点は誤り。50msのSynchformer精度0.510は論文参照値でありゲーム閾値ではない。固定commit未取得。アダプタの独立ライセンスなし、Synchformer重みの個別権利未確定、ImageBindはCC BY-NC-SA 4.0。https://huggingface.co/datasets/coming245/AV-SyncBench/discussions/1/files のMITメタデータは元動画の権利を保証しない。68.19GBのModelScopeデータ、重み、動画は未取得・転載なし。商用同梱候補として保留。代替は既取得Metiqの合成マーカー測定。独立別候補 https://github.com/amazon-science/avgen-eval-toolkit は人間の同期評価付きデータを扱うが今回はWeb概要のみ、実体・権利未確認。
- 新規公開ファイル全文5件、局所実行4条件、実VRM/実動画試験0件。次回はAVgen評価素材の個別権利と固定版、合成データ生成の実行条件を探索。担当A台帳のみ変更。


## 2026-12-17 01時｜PEAVS評価素材・生成コードの実体と不適合
- 正本2件と既存台帳取得。Amazon AVgen Eval Toolkitのmainから5ファイル、固定commit 9cf014ba2c02551f4494cae685607ca3b5328f43 から2ファイル全文取得。commit日時は応答から取得できず。以下main取得分はblobで識別、固定版との一致未照合。
- https://github.com/amazon-science/avgen-eval-toolkit/blob/main/README.md blob f05ed803f8ef4922c52e034e1448174ba2b62432、LICENSE blob 67db8588217f266eb561f75fae738656325deac9（Apache-2.0、通知・変更表示等の条件でコードの商用利用・再配布候補、元動画や重みは別）、requirements.txt blob b8871b3ac702f5eb37840a5a9db02c669bad7aaf（torch 1.13.1、moviepy 1.0.3、cupy-cuda11x 12.2.0等）。READMEはFFmpeg 6.0を指定。
- https://github.com/amazon-science/avgen-eval-toolkit/blob/main/run_distortions.py blob fd6ef6979f5517f5a3c2ff63551e2a1e9a3b93f8 はgenerate_distortionsからcreate_av_distortionsを呼ぶCLI。https://github.com/amazon-science/avgen-eval-toolkit/blob/9cf014ba2c02551f4494cae685607ca3b5328f43/mediadistortions/audiovisual_distortions.py blob 9da22c50774e25c9d3dfbae1d9150bad62d0310b はshift_audio_in_video、change_audio_speed、change_video_speed、insert_random_gaps等を実装。重大な静的欠陥: create_av_distortionsのdef行にコロンがない。さらに関数引数と異なるdest、dist_typesを参照。現状のCLIを実行可能と判断しない。正の音声シフトは両端を切り詰めるため音声長が2倍のシフト量だけ短くなる。負のシフトは冒頭無音を追加。乱数を使う欠落・シャッフルは再現条件の固定が必要。実行試験なし。
- https://github.com/amazon-science/avgen-eval-toolkit/blob/9cf014ba2c02551f4494cae685607ca3b5328f43/environment_distortions.yml blob 7a31cab9a6b7542b8a7e79aa094545b2f6190ff9 はPython 3.11.4、MoviePy 1.0.3、pydub 0.25.1、macOS ARM固有ビルドを含む。Windowsへの直接適用不可と判断、実環境未試験。
- https://github.com/amazon-science/avgen-eval-toolkit/blob/main/Human_Annotations/audioset_filenames.csv blob 150b89ee1d2d83e037a8936e08154e4051594f51 全文取得。動画ID一覧であり動画や人間評価値そのものではない。元AudioSet動画の個別権利未確認、転載なし。
- 論文 https://www.ecva.net/papers/eccv_2024/papers_ECCV/html/10198_ECCV_2024_paper.php と https://www.amazon.science/code-and-datasets/audio-visual-synchrony-evaluation （2024-07-29更新）を照合。200原動画、18,200改変動画、6万超の比較評価は原典報告値。人間評価との相関は集合0.79、個別0.54でありゲーム合格閾値ではない。独立研究 https://www.robots.ox.ac.uk/~vgg/publications/2021/Chen21b/chen21b.pdf は一般音源の同期評価、https://arxiv.org/abs/2610.16338 （2026-10-12）は人間評価と既存指標の不一致を報告。後者は概要のみ、データ・権利未確認。日英検索実施、独立日本語資料・利用者事例未取得。
- 新規公開ファイル全文7件、固定commit取得1件、実行試験0件。PEAVS生成CLIは構文欠陥により採用保留、既取得Metiqを代替候補として維持。次回は人間評価CSVの実体・個別権利、修正版の有無、合成データの実行条件を探索。ゲーム本体変更なし。


## 2026-12-17 02時｜FFmpegによる既知音声遅延の独立生成
- 正本2件・既存台帳取得。既存全文にFFmpeg/FFmpeg、adelayの記録がないことを照合。PEAVSの生成CLIの構文欠陥に依存しない代替として、外部動画不要の合成音声を検証。
- 固定タグ n6.1.1 の原典3ファイル全文取得: https://github.com/FFmpeg/FFmpeg/blob/n6.1.1/libavfilter/af_adelay.c blob 87a86170a87b9bc1420a8d774acfe51d85ae8c3d（ChanDelay、adelay_options、チャンネル別バッファ処理、libavutil/libavfilter依存）、https://github.com/FFmpeg/FFmpeg/blob/n6.1.1/COPYING.LGPLv2.1 blob 58af0d3787aec7d6f8d833535d64879156e7ec23、https://github.com/FFmpeg/FFmpeg/blob/n6.1.1/LICENSE.md blob 613070e1b631a919a74c862f2a75a0f249a631ff。原典はLGPL2.1以降、商用利用可能、再配布時はソース提供等の条件、GPL有効化や外部ライブラリによる条件変更、nonfree構成は再配布不可。今回は外部CLI利用のみ、バイナリ同梱なし。タグのcommit日時未取得。
- 公式 https://www.ffmpeg.org/ffmpeg-filters.html のadelay仕様と独立日本語実例 https://nico-lab.net/adelay_with_ffmpeg/ （2025-09-15更新）、https://neko-note.org/ffmpeg-av-sync/ （2026-11-28、白フラッシュと音声による測定例）、https://www.ffmpeg-cookbook.com/ja/articles/fix-audio-drift/ （2026-10-14更新、固定遅延とドリフトの区別）を照合。固定遅延はドリフト検証の代替にならない。ストリーム開始PTSだけでは実際の信号差を保証しない。
- 実行環境 Linux FFmpeg 7.1.5-0+deb13u1（取得原典タグとは異なる）。実コマンド ffmpeg -v error -f lavfi -i aevalsrc=1:s=48000:d=0.1 -af adelay=D:all=1 -f s16le - をPython subprocessで実行、PCM先頭非ゼロサンプルを独立に検出。D=0,30,200ms、期待位置0,1440,9600、実測0,1440,9600、総サンプル4800,6240,14400。3/3一致。無音挿入による長さ変化も確認。外部音源・動画・追加課金なし。音声単体の局所試験であり音画同期・実VRM・Windows・固定タグ実行の証拠ではない。
- 新規公開ファイル3件、実行3条件、実動画/VRM試験0件。PEAVS人間評価CSV・個別権利・修正版、独立論文追加取得は未実施。次回は白フラッシュと音声マーカーの同時生成・復号後の時刻照合、評価CSV実体を探索。担当A台帳のみ変更。


## 2026-12-17 03時｜FFmpeg既存音画同期信号の生成・復号実測
- 正本2件と既存台帳取得。新規原典 https://github.com/FFmpeg/FFmpeg/blob/n6.1.1/libavfilter/src_avsynctest.c blob a0fef7a1cbd75bca2dfa06750a2e5a1de5dc95a4 全文取得。LGPL2.1以降（前回取得のライセンス参照）、商用利用可、再配布はライセンス条件とビルド構成に従う。libavutil/libavfilter、内部描画機能依存。audio_frameは800Hz周期音、video_frameは中央矩形フラッシュ、delayはフレーム単位±30。固定タグの日時未取得。導入記録 https://ffmpeg.org/pipermail/ffmpeg-cvslog/2022-April/131949.html （2022年4月）、提案 https://ffmpeg.org/pipermail/ffmpeg-devel/2022-April/295160.html と版別仕様 https://ayosec.github.io/ffmpeg-filters-docs/8.0/Sources/Multimedia/avsynctest.html を確認。
- 独立比較 https://www.forasoft.com/learn/audio-for-video/articles-audio/lip-sync-test-methodology-clappers-time-of-flight （2026-06-07）はフラッシュと音の検出、録画系・音の伝搬補正を説明。https://www.tdcommons.org/dpubs_series/5624/ （2023-01-09、CC BY 4.0）は原動画と録画の特徴時刻差を比較する別方式。https://liu.diva-portal.org/smash/get/diva2%3A744013/FULLTEXT01.pdf の該当抜粋は120fps録画の光信号と音声波形を照合する方法。論文全文・付属データ未取得。日本語検索も実施したが新規日本語資料未取得。
- Linux FFmpeg 7.1.5-0+deb13u1で実動画生成3条件。コマンド ffmpeg -v error -y -f lavfi -i 'avsynctest=s=320x240:fr=30:sr=48000:p=1:dl=D:d=4[out0][out1]' -map 0:v -map 0:a -c:v ffv1 -c:a pcm_s16le a.nut 。復号は -map 0:v -pix_fmt gray -f rawvideo と -map 0:a -f s16le。NumPyで中央画素[y=100,x=150]>200のフレーム、絶対PCM値>100の立上りを検出（0.5秒以上離れた開始のみ）。D=-3: flash [33,63,93]、D=0: [30,60,90]、D=3: [57,87,117]。全条件の音声開始サンプル [1,48001,96001,144001]。定常部分の最寄り音声との差はそれぞれ約+99.979,-0.021,-100.021ms（映像−音声）。正のdelay指定は映像先行となるため名称から符号を推測しない。初回フラッシュ欠落も確認、先頭イベントを無条件に対応させない。3条件の定常差は期待する -D/30 秒に1サンプル以内で一致。復号順序からの相対計測でありPTS独立検査・物理出力・VRM試験ではない。生成ファイルは一時領域のみ、転載なし。
- 新規公開ソース1件、実動画生成・復号3条件、実VRM/Windows試験0件。次回はPTS照合、可変FPS・長時間ドリフト、PEAVS評価CSV実体を探索。担当A台帳のみ変更。


## 2026-12-17 04時｜可変FPSの同期測定に必要なフレーム時刻
- 正本2件・既存台帳取得。新規原典 https://github.com/FFmpeg/FFmpeg/blob/n6.1.1/fftools/ffprobe.c blob 71f6cc3a74e956887c1ceed7b97984ed406dd185 全文取得。固定タグn6.1.1、タグ日時未取得。show_frameでフレームPTSとDTS、best_effort_timestampをストリームtime_baseに基づき出力する。FFmpeg内部ライブラリ依存、外部CLI候補。既取得ライセンス参照（LGPL/GPL等ビルド条件に従う商用利用・再配布、今回は同梱なし）。
- https://ffmpeg.org/ffprobe-all.html のshow_frames/show_entries、https://www.ffmpeg.org/ffmpeg.html のfps_mode仕様を照合。CFR変換はフレーム複製・欠落を生じ得るため、可変FPSの録画を連番÷平均FPSで測定しない。PTSと復号画素の対応を保持する候補。best_effort_timestampは推定値であり物理出力時刻ではない。
- 独立資料 https://www.swgde.org/wp-content/uploads/2023/11/2018-11-20-SWGDE-Technical-Notes-on-FFmpeg_v2.pdf#page=25 （2018-11-20）の該当抜粋はPTSとDTS・推定時刻の差を指摘。録画メタデータと実際の表示時刻を区別する。論文全文・日本語独立資料・利用者事例未取得。日英検索実施。
- 新規公開ソース全文1件、実行試験0件。次回は可変FPSの合成素材でPTSと画素対応を実測、長時間ドリフト・PEAVS評価CSVを探索。ゲームの品質閾値は決定しない。担当A台帳のみ変更。


## 2026-12-17 05時｜可変FPSの画素とPTSの実測照合
- 正本2件と既存台帳取得。新規原典 https://github.com/FFmpeg/FFmpeg/blob/n6.1.1/libavfilter/f_select.c blob 47e36f001465c2ab72e5b284083f8ad641599169 全文取得。select_frameは入力フレーム番号VAR_Nを設定し、filter_frameは選択されたフレームを後段へ渡す。LGPL2.1以降、商用利用・再配布は既取得ライセンスとビルド条件に従う。libavfilter内部依存、外部CLI利用候補。タグ日時未取得。
- 独立資料 https://pyav.org/docs/stable/api/stream.html と https://pyav.org/docs/stable/api/time.html は平均FPSより生の時刻を推奨し、PTS×time_baseで秒を求める。https://github.com/Breakthrough/PySceneDetect/blob/main/website/pages/faq.md はPyAV/OpenCVのVFR対応とMoviePyの非対応を説明（Web抜粋確認、実ソース・ライセンス未取得、採用保留）。https://ffmpeg.org/pipermail/ffmpeg-devel/2025-January/338890.html (2025-01-27) はsetptsのFPSメタデータ変更による互換性問題と修正提案。日英検索3件、独立日本語資料・論文新規取得なし。
- Linux FFmpeg 7.1.5-0+deb13u1で実行。ffmpeg -v error -f lavfi -i nullsrc=s=16x16:r=10:d=0.6 -vf "geq=lum='20+30*N':cb=128:cr=128,select='not(eq(n,1)+eq(n,4))'" -fps_mode passthrough -c:v ffv1 v.nut 。ffprobe -v error -select_streams v -show_frames -show_entries frame=pts_time -of json v.nut と ffmpeg -v error -i v.nut -fps_mode passthrough -pix_fmt yuv420p -f rawvideo - を実行。Pythonで384バイト単位の先頭画素を検査。期待PTS秒 [0,0.2,0.3,0.5]、実測同一。期待輝度 [20,80,110,170]、実測同一。1動画・2アサーション一致。連番÷10なら[0,0.1,0.2,0.3]となり最大200ms誤る。合成動画のみ、音声・物理出力・実VRM・Windows・固定タグ実行は未試験。生成物は一時領域のみ。
- 新規公開ソース1件、局所実行1条件。次回は音声PTSと長時間ドリフト、PEAVS評価CSVの実体を探索。ゲーム品質閾値は決定しない。担当A台帳のみ変更。


## 2026-12-17 06時｜サンプル時計の速度差と累積ドリフトの実測
- 正本2件と既存台帳取得。新規原典 https://github.com/FFmpeg/FFmpeg/blob/n6.1.1/libavfilter/af_asetrate.c blob 50ccfc91b9e93b929a6961d3f5d5731b1fe763e9 全文取得。config_propsはtime_baseを調整しfilter_frameはサンプルレートと必要に応じPTSを変更、音声データ自体は変更しない。LGPL2.1以降、商用利用・再配布は既取得ライセンスとビルド条件に従う。libavutil/libavfilter内部依存。固定タグ日時未確認。外部CLI候補。
- 独立研究 ClockDrift (Guggenbergerほか、2014) https://protyposis.net/files/mm2014-clockdrift-cameraready.pdf#page=1 の概要は機器間の実サンプル時計差を指摘。論文全文・アプリ実体未取得。公式 https://www.ffmpeg.org/ffmpeg-filters.html のaresampleはタイムスタンプに合わせた補償。上流変更提案 https://ffmpeg.org/pipermail/ffmpeg-devel/2022-September/302298.html (2022-09-28) は旧-async廃止を説明。日英3検索、既収集の日本語ドリフト記事も再確認したが新規日本語独立資料なし。PTSがサンプル数から生成される場合、PTS整合だけで物理時計の速度差を否定できない。
- Linux FFmpeg 7.1.5-0+deb13u1 実試験3条件。入力 lavfi aevalsrc=if(lt(mod(t\\,60)\\,0.01)\\,1\\,0):s=48000:d=121、-af asetrate=R,aresample=48000 -f s16le -。Python arrayで絶対値16000超の立上りを検出。R=48000: 60秒/120秒の信号位置2880000/5760000サンプル、R=48048: 2877123/5754246 (59.9400625/119.880125秒)、R=47952: 2882883/5765766 (60.0600625/120.120125秒)。期待値 t*48000/R と各時刻の差は1サンプル以内（6点）。120秒で約-119.875/+120.125msの累積差。固定オフセットだけでは両時点を一致させられない。合成音声の局所試験であり音声/映像PTS同時測定、物理出力、実VRM、Windows、固定タグ実行は未実施。外部素材なし。
- 新規公開ソース1件、実行3条件、6測定点。次回は音画両ストリームのPTSと信号位置の長時間照合、PEAVS評価CSVの実体・権利を探索。ゲーム品質閾値は決定しない。担当A台帳のみ変更。


## 2026-12-17 07時｜音画ストリームのPTS独立照合と固定オフセット保持
- 正本2件と既存台帳を取得。新規原典 https://github.com/FFmpeg/FFmpeg/blob/n6.1.1/libavfilter/setpts.c blob d057fc91c4636e8ecc882c0af2e1aa8ea302f6be 全文取得。eval_ptsは入力PTS・time_base等を式評価し、filter_frameはframe->ptsを変更、音声の場合Nをnb_samples分進める。両フィルタはMETADATA_ONLY。LGPL2.1以降、商用利用・再配布は既取得ライセンスとビルド条件に従う。libavutil/libavfilter内部依存、外部CLI候補。固定タグ日時未確認。
- 日英3検索。独立日本語資料 https://nico-lab.net/setpts_asetpts_with_ffmpeg/ (2025-03-04更新) はFFmpeg 7.0のFPSメタデータ変更と7.1.1修正を報告（上流コミット未取得）。https://www.ffmpeg-cookbook.com/ja/articles/invalid-pts-fix/ は各ストリームを独立にゼロ起点化すると相対開始差が消える点を説明。https://manpages.debian.org/buster/ffmpeg/ffmpeg-filters.1.en.html のsetpts/asetpts仕様とも照合。測定前の独立ゼロ起点化を避ける候補。
- Linux FFmpeg 7.1.5-0+deb13u1 実試験1条件: ffmpeg -v error -f lavfi -i color=s=16x16:r=10:d=121 -f lavfi -i anullsrc=r=48000:cl=mono:d=121 -af asetpts=PTS+0.2/TB -c:v ffv1 -c:a pcm_s16le a.nut 。ffprobe -v error -select_streams v（またはa） -show_frames -show_entries frame=pts_time,nb_samples -of json a.nut を実行。映像1210フレーム、最初0.000000秒、最後120.900000秒。音声5672フレーム、最初0.200000秒、最後121.181333秒、末尾896サンプル。音声末尾時刻+896/48000=121.200秒、映像末尾+0.1=121.000秒。開始・終了境界とも音声が200ms後方（表示丸め誤差内）。固定オフセットを保持した121秒の両ストリームPTS取得を確認。無音・単色なので信号位置や物理出力の同期試験ではない。生成物は一時領域のみ。
- 新規公開ソース全文1件、局所実行1条件、ffprobe両ストリーム取得2件。PEAVSのREADME公開ページでHuman_Annotations/training_filesの所在を再確認したが評価CSV実体・個別権利未取得。独立論文・上流Issue/PRの新規全文取得なし。次回は信号マーカー付き両ストリームの長時間照合、PEAVS評価CSV取得を探索。実VRM・Windows・固定タグ実行未確認。ゲーム品質閾値は決定しない。担当A台帳のみ変更。


## 2026-12-17 08時｜ブラウザ音声時計のサンプル実装と非同期初期化
- 正本2件と既存台帳を取得。既収集の出力時計Issueは重複登録せず、ゲーム進行・ポーズ復帰の具体的な公開実装へ調査対象を変更。
- 新規全文取得 https://github.com/mdn/webaudio-examples/blob/main/output-timestamp/index.html blob 0f32f073e43901310e79e3858086eda73ebc4e7b と https://github.com/mdn/webaudio-examples/blob/main/LICENSE blob 670154e3538863b2d9891fd5483160fbdfc89164。main取得時点のblobで識別、commit日時未取得。CC0 1.0の適用範囲内で商用利用・改変・再配布可能、第三者権利は別。依存はDOM、Fetch、Web Audio、requestAnimationFrame、outfoxing.mp3。音源の個別権利・実体未取得、転載なし。
- getData()はfetch/decodeAudioDataの非同期連鎖を開始するがPromiseを返さず、クリック処理は直後にsource.start(0)を呼ぶ。音源の準備完了を待つ設計ではない。outputTimestamps()はcontextTimeとperformanceTimeを表示するだけでゲーム時刻の確定や停止復帰処理はない。ゲーム開始前にデコード完了とAudioContextのrunningを確認する必要がある候補。静的確認のみ、実ブラウザでの再現未実施。
- 日本語資料 https://developer.chrome.com/blog/web-audio-autoplay?hl=ja （2018年公開）はユーザー操作後のresumeとPromise解決を説明。https://developer.mozilla.org/ja/docs/Web/API/BaseAudioContext/state はiOS Safariのinterrupted状態とresume例を説明。https://developer.chrome.com/docs/web-platform/page-lifecycle-api?hl=ja はhidden/frozen/resumeの区別を説明。W3C Web Audio 1.0 https://www.w3.org/TR/webaudio-1.0/ の出力時刻とresume仕様を照合。既収集のFirefox Issueは再確認のみ。音声開始成功・ゲーム開始・描画再開を別状態として検査する候補。手動ポーズ中のタブ復帰で勝手に再生しないこと、非同期読み込み失敗時にノーツを進めないことを後続試験候補とする。採用・閾値確定ではない。
- 新規公開ファイル全文2件、日英検索2件、実行試験0件。独立論文・新規利用者実例・固定commit・Windows/実VRM未取得。次回はWeb Audioの停止復帰を扱うゲーム実装の固定版とテスト、PEAVS評価CSVの実体を探索。担当A台帳のみ変更。


## 2026-12-17 09時｜Howler固定版の停止復帰と状態不一致
- 正本ROADMAP.md (blob 9ed58df06c531c5ab382bed6e9f5977aca71c9bb)・GAME_REQUIREMENTS.md・既存台帳を取得。既存全文にHowlerの記載なし。ゲーム進行と音声停止復帰の候補として調査。
- 固定タグv2.2.4の原典3ファイル全文取得: https://github.com/goldfire/howler.js/blob/v2.2.4/src/howler.core.js blob 5198bdfcd09ee0cf8ae7135c9e455cc493873fc3、https://github.com/goldfire/howler.js/blob/v2.2.4/LICENSE.md blob 29686f511f6fbe01c49365d7cea7469180fe89b3、https://github.com/goldfire/howler.js/blob/v2.2.4/package.json blob 82ea2c02f3077bb9a48bbe7b2470c8b7a6dbee3c。MIT、著作権・許諾表示保持で商用利用・改変・再配布可。package.jsonに実行時npm依存の宣言なし、開発依存uglify-js 2.x、配布入口dist/howler.js。Web AudioとHTML5 Audioを対象。タグcommit日時・配布ビルド実体は未取得。
- pause(id) は未ロードまたはplayLock中ならキューへ追加、実行時にseek(id)を保存しWeb Audioのsourceを停止する。seek() はWeb Audioの場合保存位置＋context.currentTimeからの経過×再生速度を返す。HTML5の場合currentTimeを返す。playing(id) は内部pausedフラグを参照するだけで物理音声出力の保証ではない。_autoResumeは内部stateと実context.stateを参照するが、内部runningかつ実context.suspendedの組合せを明示的にresumeする分岐はない。静的確認。STEP DRIVEでは音源ID保持、音声再開イベントと実context状態確認、曲時刻とノーツ/VRM進行の一貫性検査の候補。採用確定ではない。
- 上流変更履歴 https://github.com/goldfire/howler.js/blob/master/CHANGELOG.md は未ロード時seek→pauseの不具合修正を記録。利用者報告 https://github.com/goldfire/howler.js/issues/1156 (2019-04-02) は連続pause/play/seekで曲先頭に戻る現象とID指定による回避例。https://github.com/goldfire/howler.js/issues/1355 (2020-06-05) は内部runningと実context.suspendedの不一致を報告。https://github.com/goldfire/howler.js/issues/1702 (2024-01-22) はiOS Safari復帰時無音、2024-08-04にforkで改善報告、2025-01-15にv2.2.4とforkでも未解決との反証。これらは利用者報告で今回の再現ではない。https://github.com/goldfire/howler.js/blob/master/README.md のautoSuspend/autoUnlock仕様も照合。代替は既収集のネイティブWeb Audio時計と明示的な状態管理。日英3検索、独立日本語資料・論文・ゲーム本体の停止復帰実装・PEAVS評価CSV未取得。
- 新規公開ファイル全文3件、実行試験0件。次回は固定版の上流テスト、実ゲームの音声IDとポーズ状態管理、ブラウザ復帰時の再現条件を探索。担当A台帳のみ変更、品質閾値・採用決定なし。


## 2026-12-17 10時台｜Howler固定版の実ソース保存（調査から実物蓄積へ）
- 原典 https://github.com/goldfire/howler.js/tree/v2.2.4 、リリース短縮commit 003b917、2023-09-19。MIT許諾文を同梱。ブラウザWeb Audio/HTML5 Audio向け、実行時npm依存宣言なし。採用未決定。
- 担当A/sources/howler-2.2.4/ 以下に原典3ファイルを無改変保存、main再取得で全文とblob SHA一致: LICENSE.md 29686f511f6fbe01c49365d7cea7469180fe89b3 (1088文字)、package.json 82ea2c02f3077bb9a48bbe7b2470c8b7a6dbee3c (1931文字)、src/howler.core.js 5198bdfcd09ee0cf8ae7135c9e455cc493873fc3 (82687文字)。保存commit順 f8bbdfec33694006283de898d18fea3960703eab / 47365aab8d639ca1f8d0c39e3856df83bb8024b8 / 6969b2f79033c0323078f24f6c82a16057fbc1c5。容量は文字数のみ、バイト未測定。配布ビルド・spatial plugin・上流テスト未保存。
- ルール候補: https://www.npmjs.com/package/howler のAPI仕様に従い、pause(id)で位置保持、play(id)で同一音源再開、stop(id)で位置ゼロ、muteは進行を止めない。ゲームのポーズと音量操作を区別する。https://github.com/goldfire/howler.js/discussions/1571 (2022-02-27、2023-02-26返信) はChromiumで先頭復帰の報告、HTML5 currentTime代入を除去した個別回避例はseek非対応のため一般解ではない。https://github.com/goldfire/howler.js/issues/1725 (2024-05-26) は自動再生制約時にplayerrorが発火しない報告。音声開始確認なしでノーツ・振付を進めない候補ルール。実再現なし。
- 正本2件・ABCD台帳4件取得。Bの床反力読込、Cの譜面生成、Dの往復遅延測定は各最新台帳に原典取得記録あり、実行0と記載。各担当の実ファイル全体一覧は未確認。今回Aの実ファイル保存3/3、局所実行0、独立日本語資料・論文・実ブラウザ未検証。次は配布ビルドと上流テスト、4レーン表示・画面遷移実装の実物取得。ゲーム本体・正本・他担当変更なし。


## 2026-12-17 11:56 JST｜Howler配布入口と空間音声ソースの実物追加
- 固定版 v2.2.4 (2023-09-19, release 003b917), MIT。既存LICENSE.md/package.json/coreと同版。原典とmain再取得の全文・blob一致3/3。保存先 phase01-A/sources/howler-2.2.4/ 以下:
- dist/howler.js — https://github.com/goldfire/howler.js/blob/v2.2.4/dist/howler.js ; bb5a463ec7e0724df30d2ecc539612396ef7297c ; 107968文字 ; commit 0f2e01b472e3e80d24c2d75d465c4d8db7dcd865。package.jsonの配布入口、音楽/SE制御候補。
- dist/howler.core.min.js — https://github.com/goldfire/howler.js/blob/v2.2.4/dist/howler.core.min.js ; 3901ac4fa38d37aedbf65b836dab7cdeb0bd6f31 ; 26924文字 ; commit 564df60b261abeeecc35448d319dcb95c0cc2cad。空間音声不要時の軽量候補。
- src/plugins/howler.spatial.js — https://github.com/goldfire/howler.js/blob/v2.2.4/src/plugins/howler.spatial.js ; 6ae0fdcd8fcc4031d7d49e805540888da05a72e4 ; 25279文字 ; commit c0174327b6d13e4b7db6636c415026d00c1eeecc。core依存、空間音声候補。容量は文字数でバイト未測定。
- 日本語独立例 https://blog.katsubemakito.net/html5/audio-howlerjs1 はpause/play/stopとloaderror/playerror/endイベントを説明。https://salivity.github.io/howler.js/article/how-to-pause-and-resume-all-audio-in-howler-js は再生中の音源だけを復帰する方式とWeb Audio context停止方式を比較、HTML5 fallbackには後者が効かない。内部配列への依存は採用保留。公式 https://github.com/goldfire/howler.js/releases とREADMEを照合。ルール候補: ポーズ直前の再生IDを保持し、既に停止していたSEを再開しない。音声再生イベントと実出力は区別。実行試験0、実ブラウザ未検証、上流テスト未取得。
- 正本2件とABCD台帳4件取得。Bはmeshoptimizer v0.22の実ファイル4件と証拠を記録、上流参照版14件中12成功2失敗。Dはaudio-latency-test上流テストを保存した記録あり、実行未実施。Cは4K生成器の許諾原文未取得、音源実体0との記録。B/C/Dの全実ファイル再照合は未実施。Aの4レーン描画・画面遷移・VRoid同時表示の実物収集は残件。ゲーム本体・正本・他担当変更なし。採用・工程合格判定なし。


## 2026-12-17 15時｜Howler上流の停止・復帰試験コード取得
- 固定版 v2.2.4 (2023-09-19, release 003b917)、既存MIT LICENSE.md と原典のblob一致確認。商用・再配布は許諾表示保持。保存先 `research/coordination/source-collection/phase01-A/sources/howler-2.2.4/`。今回の実ファイル記録（文字数、バイト未測定）:
- {"p":"tests/core.webaudio.html","sha":"7c16bae63424d3bb8e9cf0c42d8536ae118b5ae1","chars":415,"match":true,"commit":"170944ef294b9e9341f01c5a9edf3e98484dce96","steps":0} 原典 https://github.com/goldfire/howler.js/blob/v2.2.4/tests/core.webaudio.html
- {"p":"tests/core.html5audio.html","sha":"ecf3ae6737c98a1e1d8b60d6a5105117df1f7b3b","chars":445,"match":true,"commit":"0cab2e736f9328d8a30b6df7a9692b5dec8285b5","steps":0} 原典 https://github.com/goldfire/howler.js/blob/v2.2.4/tests/core.html5audio.html
- {"p":"tests/js/core.webaudio.js","sha":"f669031015d1adc4566ed8dd9a4dc5744ecb5f44","chars":5028,"match":true,"commit":"27768bca553687bca6f934e941cddf2f61b76235","steps":27} 原典 https://github.com/goldfire/howler.js/blob/v2.2.4/tests/js/core.webaudio.js
- {"p":"tests/js/core.html5audio.js","sha":"cd546ef7d358a57503b7171b0f085540132143ce","chars":4909,"match":true,"commit":"3cffb0f37502f0c51a8cdb0b0d6373059269a715","steps":27} 原典 https://github.com/goldfire/howler.js/blob/v2.2.4/tests/js/core.html5audio.js
- Web Audio/HTML5 Audioの上流手動試験は同じ音源IDをplay→pause→play→stopと操作し、ラベルと待機時間を使う。自動アサーションや物理出力の独立正解ではない。Web Audio側はplayイベントを待つがHTML5側は呼出直後に表示を更新する。音源sound1/2のwebm/mp3は個別権利未確認につき未保存。CSSには埋込画像があり権利未確認のため未保存。試験実行0、ブラウザ・音源・CSS依存未充足。候補パス4件は404、実際のHTML参照から正しいJSパスを取得。
- 比較: https://mclab.uunyan.com/lab/html/audio004.htm (2019頃、日本語利用者の自動再生差報告)、https://github.com/goldfire/howler.js/issues/1278 (2020-02-09、ネットワーク障害後HTML5 fallback報告)、https://bgm.cotorano.com/blog/howler-js-onloaderror-unlock-first-load/ (2026年公開と検索表示、初回再生失敗と復帰状態の区別)。https://github.com/goldfire/howler.js/releases と公式READMEも照合。利用者報告は今回再現なし、独立論文未取得。検索3語。
- 正本2件とABCD台帳4件取得。CはPULSEGRIDのHTML/CSSを既に保存したためAで重複複製しない。DはNode取得経路障害を記録。全担当実ファイル一覧の独立照合は未実施。次はCの既存UIコードの要求対応付け、4レーンとVRMの同時表示・状態遷移の別実装、権利明確な試験音源と局所実行。ゲーム本体・正本・他担当変更なし。


## 2026-12-17 18時｜画面状態遷移の公開ライブラリ実物取得
固定タグ3.1.0、原典 https://github.com/jakesgordon/javascript-state-machine/tree/3.1.0 、MIT原文確認（著作権・許諾表示保持）。実行時外部依存なし、開発試験はAVA等が必要。保存先 research/coordination/source-collection/phase01-A/sources/javascript-state-machine-3.1.0/ 。
- {"path":"LICENSE","sha":"b01dd40697c1d7e1b941c6681f179093e1087b09","chars":1110,"match":true,"commit":"d89f05ad9eddc6d8bfd20b4027e4ff8d4f9051b5"}
- {"path":"package.json","sha":"7eee8a9df35838ac57b39eb1109a48ffd764bfc3","chars":1259,"match":true,"commit":"897af7c607e4e589a0f8124ef4a470e955c015ae"}
- {"path":"lib/state-machine.js","sha":"b8b9e379a7890021cfc34c34d367ea86daa961f4","chars":20517,"match":true,"commit":"0e665228a7d949e40f531c616a01e5afedc9376a"}
- 比較: https://www.npmjs.com/package/javascript-state-machine と https://github.com/jakesgordon/javascript-state-machine/blob/master/docs/states-and-transitions.md 、開発者のゲーム利用例 https://jakesgordon.com/writing/javascript-state-machine/ 、別実装 https://github.com/jhund/js-finite-state-machine と https://github.com/StoneCypher/jssm 。候補ルール: 状態ごとに許可イベントを定義し、canで不正遷移を拒否、入退場コールバックで音声・描画の開始停止を連携する。音声開始の実出力保証は別問題。タイトル/選曲/プレイ/ポーズ/結果の状態管理候補、採用未決定。タグcommit未取得、文字数のみ、局所試験0、上流試験未取得、日本語独立事例・Issue/PR・論文未確認。正本2件・ABCD台帳4件取得、全実物一覧未確認。次は上流試験と局所実行、VRM同時描画。ゲーム本体・正本・他担当変更なし。


## 2026-12-17 21時｜状態遷移の上流試験実体
- JavaScript State Machine 3.1.0、tree SHA 0d603577423244228cebcd62e60dbbfff27c6ea3（commitではない）。既存MIT LICENSE保持、原典テスト無改変。[{"path":"research/coordination/source-collection/phase01-A/sources/javascript-state-machine-3.1.0/test/lifecycle.js","origin":"https://github.com/jakesgordon/javascript-state-machine/blob/3.1.0/test/lifecycle.js","sha":"347ebf42c6efce3c1df0628658333807612001ba","chars":47057,"commit":"d63eb037f4ecb83577bc75082a42f2fe80acd733","match":true},{"path":"research/coordination/source-collection/phase01-A/sources/javascript-state-machine-3.1.0/test/transitions.js","origin":"https://github.com/jakesgordon/javascript-state-machine/blob/3.1.0/test/transitions.js","sha":"942a3b41e220763668a425967e958dcb73d7267b","chars":12027,"commit":"6271644b5981b625b09932cf436316f597193de7","match":true},{"path":"research/coordination/source-collection/phase01-A/sources/javascript-state-machine-3.1.0/test/helpers/lifecycle_logger.js","origin":"https://github.com/jakesgordon/javascript-state-machine/blob/3.1.0/test/helpers/lifecycle_logger.js","sha":"fc9eb3400c216c6ebdbd00782e852d0f2d3237a0","chars":588,"commit":"ee11674bcd918f4e1d9d86d6cdbbdfd111ec6a26","match":true}]
- lifecycle.js はイベント順序・取消・非同期、transitions.js は状態遷移、helper はイベント履歴。AVA ^0.17.0 と ../src/app およびその依存未確保。実行0、文字数のみ、ブラウザ未検証。公式 https://github.com/jakesgordon/javascript-state-machine/blob/master/docs/lifecycle-events.md と https://www.npmjs.com/package/javascript-state-machine を照合。https://github.com/jakesgordon/javascript-state-machine/issues の #208 (2023-03-16) と #207 (2022-12-07) はcanと非同期初期化の未解決報告、再現未実施。正本2件・ABCD台帳4件取得、全実ファイル一覧未照合。ゲーム本体・他担当変更なし。残件: src依存と局所試験、4レーン/VRM同時描画、入力振付連携。


## 2026-12-18 00時台｜状態遷移依存補完・局所試験
固定タグ 3.1.0、MIT既存LICENSE保持。原典 https://github.com/jakesgordon/javascript-state-machine/tree/3.1.0 、保存先 research/coordination/source-collection/phase01-A/sources/javascript-state-machine-3.1.0/、原典同名パス。新規取得: [{"path":"src/util/camelize.js","sha":"b2645fd6a159c1377757333edd023688ed6b9681","bytes":974},{"path":"src/util/exception.js","sha":"cf62304863fa6db1acb844f17958eb39d22c40ef","bytes":224},{"path":"src/util/mixin.js","sha":"330664b0acb6663d5500029ee8fcaf2f078c809a","bytes":279},{"path":"src/plugin/history.js","sha":"46799c0a7ee6d26100ccfeec438e905aedf7b17d","bytes":2212},{"path":"src/plugin/visualize.js","sha":"0bee32b7fee85119618c0ba09e4efb27d4ed57b0","bytes":4902},{"path":"package-lock.json","sha":"b860621903eb80af925ffabc2f2ba681b779e5e8","bytes":207823}]。前回の4件 src/app.js, config.js, jsm.js, plugin.js はmain treeで存在確認。package-lockは開発依存固定用、インストール未実施。局所試験7/7、既存配布bundleをV8で直接実行、上流AVA全体・ブラウザ未実行。証拠 research/coordination/source-collection/phase01-A/evidence/20261218-fsm-local.json。比較 https://www.npmjs.com/package/javascript-state-machine と https://github.com/jakesgordon/javascript-state-machine/blob/master/docs/lifecycle-events.md 、https://blog.gitcode.com/368684d4ef01167b81bff06cbd69c314.html 。4レーン/VRM同時表示、音声/入力/振付連携、全担当要求対応表は残件。ゲーム本体変更なし。


## 2026-12-18｜追加不足項目の手動収集
- Tween.js v25.0.0 MIT。演出用イージング候補（ノーツ進行の音声時計は線形の時間軸とし、演出用曲線と区別）。Linear.None、Quadratic.In/Out、Cubic.InOut、Bounce.Out、Back.Out、generatePow の境界と実値を検査。BackのオーバーシュートはUI用途に限定する。v25ではTween.updateのみで自動開始しない変更がある（https://github.com/tweenjs/tween.js/releases）。Easing.tsの局所試験のみ、Tween本体や画面描画は未試験。残件：タイトル・選曲・背景ステージ・ノーツ表示実例、Aの4レーン/VRM連携。
- 原典実ファイルと許諾/依存の新規保存3件、main再取得一致を確認。
  - `research/coordination/source-collection/phase01-A/sources/tweenjs-25.0.0/LICENSE` blob 0de4f0b667617bcd4a7619c1a0c6b29a8d229442、原典 https://github.com/tweenjs/tween.js/blob/v25.0.0/LICENSE
  - `research/coordination/source-collection/phase01-A/sources/tweenjs-25.0.0/src/Easing.ts` blob e9ed93bc12d3d66a9e4e0bf59dfda00507aab840、原典 https://github.com/tweenjs/tween.js/blob/v25.0.0/src/Easing.ts
  - `research/coordination/source-collection/phase01-A/sources/tweenjs-25.0.0/package.json` blob f5d7db1b24b1898b6131a9aefd45f4bdbc06c7e0、原典 https://github.com/tweenjs/tween.js/blob/v25.0.0/package.json
- 局所試験 7/7。証拠 `research/coordination/source-collection/phase01-A/evidence/20261218-extra-source-manual.json` blob db7456c5a94edd82a651ee65b8fb1b5b37ca6731、commit 4b396bfdeb739b3470839f249f332606a7e97181、再取得一致 true。ゲーム本体・正本変更なし。工程01未完了。


## 2026-12-18｜全画面切替の実ソース
固定タグ v6.0.2、MIT許諾原文同梱、ESM、実行時外部npm依存なし。開発試験xo/tsdは未取得。原典・main照合:
- {"path":"research/coordination/source-collection/phase01-A/sources/screenfull-6.0.2/license","origin":"https://github.com/sindresorhus/screenfull/blob/v6.0.2/license","sha":"fa7ceba3eb4a9657a9db7f3ffca4e4e97a9019de","bytes":1117,"commit":"a698c6ff74fad14c0e5ca8b2c55e948ace47cbe1","match":true}
- {"path":"research/coordination/source-collection/phase01-A/sources/screenfull-6.0.2/package.json","origin":"https://github.com/sindresorhus/screenfull/blob/v6.0.2/package.json","sha":"b0205a0481535631a012cc1e4af6679824f794ce","bytes":772,"commit":"ad51e61f02663ab2b4f87eee661ccf38bc7c12a9","match":true}
- {"path":"research/coordination/source-collection/phase01-A/sources/screenfull-6.0.2/index.js","origin":"https://github.com/sindresorhus/screenfull/blob/v6.0.2/index.js","sha":"d4f47df2983639dbcfca66c137e89da76fd39cf7","bytes":3515,"commit":"739712826fe2accbdcf5fd3cd61d06367c1315d7","match":true}
- {"path":"research/coordination/source-collection/phase01-A/sources/screenfull-6.0.2/index.d.ts","origin":"https://github.com/sindresorhus/screenfull/blob/v6.0.2/index.d.ts","sha":"413270db0649da08b3353af64bb5be68cfd6e443","bytes":4706,"commit":"9499ba1ef8b323714baa1a73a16672e7523297ca","match":true}
- 比較: https://developer.mozilla.org/ja/docs/Web/API/Fullscreen_API 、https://caniuse.com/fullscreen%2C 、https://forums.gamesalad.com/discussion/96001/html-game-in-fullscreen 、https://github.com/stablyai/orca/issues/6442 、https://saschb2b.github.io/open-work-work/docs/platform/browser-fullscreen/ 。利用者操作からゲーム全体のコンテナを全画面化し、changeで実状態を確認、解除時にHUD・入力フォーカス・描画サイズを復帰する候補。iPhone任意要素は制約あり。iframe権限、拒否時の通常表示、旧WebKitのPromiseなし経路を検査対象とする。原典のrequest/exitはPromise拒否時にchangeリスナーを明示解除しないため失敗後の再試行を要検証。採用未決定。実行0、実ブラウザ0、固定commit未取得。正本2件とABCD台帳取得、全実物一覧・要求対応表・素材manifest未照合。残件: 4レーン/VRM同時表示、タイトル・背景素材、音声/入力/振付連携、全画面局所試験。ゲーム本体・正本・他担当変更なし。


## 2026-12-18｜判定・振付・HUDイベント連携候補 mitt 3.0.1
- {"path":"research/coordination/source-collection/phase01-A/sources/mitt-3.0.1/LICENSE","origin":"https://github.com/developit/mitt/blob/3.0.1/LICENSE","sha":"84c52fe2cf2c2b2bd658d4cbde20aade62584cf2","chars":1069,"commit":"623358197be50a08e1d36310f6e237db456de171","match":true}
- {"path":"research/coordination/source-collection/phase01-A/sources/mitt-3.0.1/package.json","origin":"https://github.com/developit/mitt/blob/3.0.1/package.json","sha":"e51397cb4104da5424936208509d2aa0dc73313f","chars":2313,"commit":"e4215e4f7e15c52bf76e8e5b4daea7a0ffb71e67","match":true}
- {"path":"research/coordination/source-collection/phase01-A/sources/mitt-3.0.1/src/index.ts","origin":"https://github.com/developit/mitt/blob/3.0.1/src/index.ts","sha":"17672aa17604b0251ee139dd9deb56b4aa18b397","chars":3723,"commit":"94a760e41359a7a15a33851c088d84f35230a5ac","match":true}
- {"path":"research/coordination/source-collection/phase01-A/sources/mitt-3.0.1/test/index_test.ts","origin":"https://github.com/developit/mitt/blob/3.0.1/test/index_test.ts","sha":"31c94957bac21f9db937f4cd0ab90ff8987bed20","chars":5310,"commit":"08a3aa2333ac5dae9dd78d8437d28c09f9671da6","match":true}
- {"path":"research/coordination/source-collection/phase01-A/sources/mitt-3.0.1/tsconfig.json","origin":"https://github.com/developit/mitt/blob/3.0.1/tsconfig.json","sha":"6d1b988879e9f21984a5ff72becfe566e1eb0a3c","chars":240,"commit":"edaba5ac5649b305c929ab759540f0b3a0bae9f2","match":true}
- MIT原文同梱、実行時外部依存なし、TypeScript 4.9.5等の開発依存はpackage.json参照。固定タグ3.0.1、release短縮commit b240473、全文commit未照合。文字数はバイト数ではない。emitは同期、登録順の型別ハンドラの後にwildcard、配列コピーで走査、重複登録可、例外隔離なし、時計・キュー・優先度なし。成功/MISSの振付連携候補であり採点は担当C。時刻・同時押しの順序・MISS中断は別途設計/検証が必要。比較 https://www.npmjs.com/package/mitt https://www.jsdocs.io/package/mitt https://ja.javascript.info/dispatch-events https://www.luisllamas.es/en/what-is-and-how-to-use-mitt-in-javascript/ https://github.com/developit/mitt/releases (NodeNext修正#167)。上流試験実体取得、実行0、開発依存未取得、ブラウザ未検証。正本2件とABCD台帳4件取得、全実物・要求対応表・manifest照合未完。ゲーム本体・正本変更なし。


## 2026-12-18｜mitt局所実行・イベント順序反例
- 既存mainのmitt 3.0.1 src/index.ts blob 17672aa17604b0251ee139dd9deb56b4aa18b397 を使用。型注釈のみメモリ上で除去してV8実行（公式TSコンパイラ・上流Mocha未実行）。原典保存ファイル無変更。証拠 research/coordination/source-collection/phase01-A/evidence/20261218-mitt-local.json blob 9090055f6778bea34a7e860b124596507bb5af2a、commit c1161bea3b0e16572da1bcb561c76ae781303c61、再取得一致 true。
- 局所試験 5/5。成功通知→HUD→wildcard、成功/MISS/成功、通知中解除、例外による後続停止、入れ子通知の順序。例外と入れ子の挙動は連携のリスクであり、製品合格ではない。音声時刻・同時押しの優先順・振付中断の実動作は別途必要。出典 https://github.com/developit/mitt/releases https://www.npmjs.com/package/mitt https://github.com/developit/mitt/issues/112 。新規上流ソース0、素材0。正本2件とABCD台帳4件取得、全実ファイル一覧・manifest未照合。ブラウザ/VRM未検証。


## 2026-12-18｜01-A Windowsネイティブ候補・実ファイル取得と局所検査、ABCD集約

入力main `848fc7baedc84df14cefa8f5d81c5cdffedf1c9f`。正本・A～D台帳blob: `ROADMAP.md` a5b51b9bf3451a931edee83c9e7b8c2da57763bc / `GAME_REQUIREMENTS.md` 7fe2d2c012bc32c3c94018611a7ba7d0be312a5b / `research/coordination/source-collection/phase01-A.md` 80505c9b6cfd78936974d70fafa8f9fcdda3e4ab / `research/coordination/source-collection/phase01-B.md` f0b0697c4a6b802c5e3be41acee3e40f26824bb1 / `research/coordination/source-collection/phase01-C.md` c36c02388da2d17a7143d8b223be7d1d06a77fca / `research/coordination/source-collection/phase01-D.md` 5a81ec3a7da3b246c9533e40e9963cf9d7b7bd5e。
- 公式 Godot demo 固定版 `4.7-6ad6167`、commit `6ad6167e0577fe3622c18546138f456b107ce93c`。MIT原文含む33ファイルを保存対象として原典Git blob照合33/33。資料: [上流](https://github.com/godotengine/godot-demo-projects/tree/6ad6167e0577fe3622c18546138f456b107ce93c)、[公式デモ（unstable表示）](https://store.godotengine.org/asset/godot-foundation/rhythm-game-demo/)、[同期仕様](https://docs.godotengine.org/en/latest/tutorials/audio/sync_with_audio.html)、[音源形式](https://docs.godotengine.org/en/stable/tutorials/io/runtime_file_loading_and_saving.html)、[利用例](https://forum.godotengine.org/t/how-to-load-a-wav-file-at-runtime/1359)、[異常WAV issue](https://github.com/godotengine/godot/issues/121918)。固定ソース一覧・SHA・権利: `research/coordination/source-collection/phase01-A/sources/godot-demo-projects-4.7-6ad6167/SOURCE_MANIFEST.json`。
- 既存の単一キー式デモのNoteManagerは4レーン/hold/同時押しに不適合。先頭ノーツ、固定BPM、最後のノーツ消失で終了通知。機能参考のみ、ゲームの譜面・音楽・画像は取得/再現しない。Conductorは音声位置とシステム時刻の差をOneEuroFilterで平滑化、出力遅延と最初の拍のoffsetを補正。Windows実音声・機器変更・可変BPM・長時間誤差は未検証。判定幅は製品閾値でない。
- 局所実行：Godot 4.8 Linux headlessで元のシーン・loader / Conductor / filter を無改変実行。13件中12一致/1不一致、終了コード1。WAV PCM 2.0秒、MP3 2.03755秒、Ogg Vorbis 2.0秒読込成功。壊れたWAV/Opus入りOggはAPIがnullを返す（負例一致）。ただし元のloaderの破損WAV UIはnull.get_lengthで例外（FAIL、エラー表示なし）。対策候補：形式/実デコード結果を確認、nullならエラー表示して前回状態を保全する。音声時計120BPM=0.5秒/拍、再生、停止、再開、停止後再始動局所一致。pauseの観測位相差0.02261拍（製品閾値/物理計測ではない）。入力音声は2秒合成トーンを符号化した5ファイル（破損・非対応を含む、3曲の代わりに数えない）。結果・fixture/コード・ログ `research/coordination/source-collection/phase01-A/evidence/20261218-godot-native-audio.json`, `research/coordination/source-collection/phase01-A/evidence/20261218-godot-native-audio.log`, `research/coordination/source-collection/phase01-A/evidence/20261218-godot-native-audio-test.gd`, `research/coordination/source-collection/phase01-A/evidence/20261218-godot-native-audio-reproduce.sh`, `research/coordination/source-collection/phase01-A/evidence/20261218-godot-native-audio-fixtures/`。
- エンジン比較：Godot MIT（https://godotengine.org/license/）・Windows実行ファイル出力 https://docs.godotengine.org/en/stable/tutorials/export/exporting_for_windows.html。Unity Personal無料資格条件あり https://unity.com/products/unity-personal 、Unity 6 Windows要件 https://docs.unity.com/ja-jp/engine/6000.3/manual/get-started/install-and-upgrade/getting-started-installing-unity/system-requirements 、既存B UniVRM候補（Unity 2021.3/Timeline・Windows Playerファイル選択未対応）。Unreal無料利用条件・製品売上のロイヤリティ条件 https://www.unrealengine.com/license 。Unity/UE実行確認なし、GodotもWindows/VRMA/AI未確認。いずれも採用未確定。
- A～D引継ぎ（最新main台帳及び当該実ファイルtree参照）：B: Godot-VRM 4件 MIT、VRMAの実体はstub（静的2/3）。UniVRM v0.131.4 4件 MIT、静的3/4（Playerファイル選択FAIL）、VRMA/VRM実表示・AI重み未検証。既存CC0 dance.vrma/idle.vrma 2件とpolybot姿勢fixtureは再利用候補、支持足正解ではない。C: Godot3 GDQuestソース/Phantom Camera Godot4候補、SRGL Godot4.6 .NET 6ファイル MIT（hold離上・再押下なし、実行0）、Gamepads.js 模擬入力5/7（切断・再接続2FAIL）。D: osu!mania hold fixture構造14/14（上流実行0）、GroundLink 4件 MIT 前処理のみ実測データなし、XJAudioLatencyTester 3件 MIT、.NET Framework 4.8/NAudio 2.2.1・WASAPI/WinMM、Windows物理測定0。全担当の報告を再確認し、局所試験/静的/実機を区別。CのSRGLをA受領済とする。
- 残件：Windowsビルド/実行、VRM0/1表示・VRMA・合法AI重み/任意曲推論と左右接地、ローカル入力4方式、実音源3曲・SE、BPM/拍/オンセット/曲構造解析、5難易度実自動生成15譜面、可変BPM/同時押し/hold/曲終了/採点、曲IDによる音源・譜面・AI振付・永続保存の実装候補と独立入力、画面演出/全身カメラ、独立実測・配布権利。工程01未合格、02〜04は計画追記のみ。ゲーム本体・自動実行設定・モデル・思考レベル変更なし。



## 2026-12-23｜ABCD共通不要データ削除（担当A）
- 整理前main: `d7346f1f854a11374c1ec07b64c52ec50fe6c17d`。ユーザー指示により旧ブラウザ専用・制作候補外の14ファイル（266788 bytes）を現行treeから除去対象とした。Howler（Web Audio/HTML5）・Screenfull（DOM Fullscreen API）。Windowsネイティブの音声・画面管理にそのまま使えない。
- 新規取得・実行試験・機能合格は0。実コードのうちPC用候補/移植可能な算法、権利資料、実素材、evidence/fixturesは保持。過去の旧パス/検査証拠は整理前commitを参照。削除対象を現行制作候補・取得数として数えない。詳しくは [共通削除記録](CLEANUP_20261223.md)。
- 担当stateのinventoryを実体に照合して更新。保留・未取得・試験条件は従前どおり。自動実行設定・正本・ゲーム本体は変更なし。
