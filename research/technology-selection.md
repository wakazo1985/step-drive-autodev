# 01 調べる｜技術候補と選定条件（調査中）

2026-12-16 JST。調査対象は**ゲームの技術スタックではなく、自動開発実行体制の実装方法**。記載した候補は採用決定ではない。利用許諾と必要環境を実取得・検査するまでは02の収集合格にしない。

## 確認した異なる種類の原典

| 資料 | 今回確認した内容 | STEP DRIVEへの適用と限界 |
|---|---|---|
| [GitHub公式 Contents API](https://docs.github.com/en/rest/repos/contents) | 既存ファイルをSHA付きで更新でき、競合は409で表れる | 状態・成果の固定保存に利用候補。複数タスクの更新衝突への実処理は実装・試験が必要 |
| [GitHub公式 Git Database](https://docs.github.com/en/rest/guides/using-the-rest-api-to-interact-with-your-git-database) | Gitオブジェクト・tree・refを取得更新するAPI | 複数ファイル更新の候補。現行接続の操作範囲と原子的な運用可否を実検査する |
| [rore/agent-workflow](https://github.com/rore/agent-workflow)（公開コード） | 一件ごとのWork Recordと既存要件の維持、コード変更・検証の段階管理 | 実装例として評価。CI自動起動は現行の追加Actions禁止と矛盾し得るため、そのまま導入しない。ライセンス・固定版・必要ファイルは未確認 |
| [Anthropic: Building effective agents](https://www.anthropic.com/research/building-effective-agents)（技術記事） | 比較的単純なワークフローから始め、必要な時だけ複雑化する設計原則 | 旧ABCD/5担当/少人数を固定せず同条件で比較する根拠。STEP DRIVEでの成功率はこの資料からは得られない |
| [Engineering Reliable Coding Agents](https://arxiv.org/abs/2608.13867)（2026年の研究） | モデルだけでなく実行環境・保存状態・評価・権限・復旧を一体で検証する必要性 | 失敗をモデルの問題と決めつけず、境界ごとにログと試験を設計する根拠。個別の原因を確定するものではない |
| [Evaluating agent frameworks for code-centric software engineering](https://www.sciencedirect.com/science/article/pii/S016412122600436X)（2026-12-03公開の比較研究） | 7つのエージェント枠組みの有効性・処理効率・オーバーヘッドを比較 | 人数・枠組みを固定しない比較評価の根拠。利用環境が異なるため数値の転用はしない |
| [SWE-Bench Pro Verified reliability audit](https://arxiv.org/abs/2609.08149)（2026年の論文） | 誤解を招く課題記述、狭すぎるテスト、評価への漏洩が結果を歪める問題を分析 | 独立検証で元の要求と実装者の試験を別照合する理由。既存ゲームの品質判定は変更しない |

## 採用候補の比較（未決定）

| 候補方式 | 実行場所・必要な実体 | 利点 | 重要な未確認・制約 |
|---|---|---|---|
| 既存のChatGPT自動実行タスクとGitHub Contents API | 既存5タスクの実行コード、固定JSON索引、GitHub内ソース・証拠 | 既存接続を再利用可能。追加サービス契約を前提にしない | 定時runの早期終了、次回継続、17操作内の保存確実性、実コードの編集とテスト能力を**実試験**する必要 |
| 既存タスクの少人数構成 | 少数実行者、承認ゲート、同じ索引・証拠 | 引継ぎ・指示重複の削減余地 | 単独停止時の復旧、独立検証の実現、現実の処理量を比較する必要 |
| GitHubに置く独立実行コード＋既存無料起動手段 | バージョン管理された実行ソース・テスト・状態台帳、許可済み起動環境 | プロンプト依存を下げ、局所試験・差分管理がしやすい | **追加Actions起動・課金禁止**を守れる実行場所が未確認。独断で採用しない |
| オープンソースの作業記録・評価ライブラリを部分再利用 | 固定版の取得済みコード、ライセンス適合、テストスイート | 必須機能の独自実装を減らせる可能性 | 依存・実動作・運用費用・導入負荷が未検証。機能名の一致のみでは採用不可 |

## 01で決定すること（未完了）

1. 必要な機能ごとに、**既存の公開コードのどのファイル/関数を使うか**、固定版とライセンスを具体化する。
2. 接続先GitHubの書込・読取・競合・ロールバック、実行環境でのテスト起動・中断再開・タイムアウトを実際に試す。
3. 旧ABCD／現行5タスク／少人数案の同一入出力・同一試験条件を準備して比較する。
4. 最終設計に必要なソースと再現素材を02で実取得する。ライセンス・費用・実際の権限が未確認の候補を推奨・採用しない。

**現在の判定：01調査中。実装方式の採用はまだ確定していない。**

## 2026-12-16｜現行ゲーム正本への整合・01-04 ダンス同期技術

最新 ROADMAP.md blob 5c45fd9ceb66dfc317b252d66cc6a5cacabd72d6 はゲーム制作そのものを対象とする。台帳 dcb85e96578490dfad96f03dfdd02fb5d8c61aab と契約 47fd5bd8f95b982a8e98a9eef45a64999ab47395 は旧自動開発体制を対象とした割当を残している。上記旧調査は履歴として維持するが、現行ゲームの技術選定の代用にはしない。Bの所有パス内で現行01-04を調査し、Aに台帳・契約・正式成果物 docs/technology-selection.md の所有権整合を依頼する。

### 固定版の公開ソース実取得（5/5）

| 実取得ファイル | ref | blob SHA | 確認事項 |
|---|---|---|---|
| [AnimationAction.js](https://github.com/mrdoob/three.js/blob/r180/src/animation/AnimationAction.js) | r180 | 3a1b6de872a0aaf17b2c06d817e74fef9036eee8 | reset, stopFading, stopWarping, crossFadeFrom/To。warpはクリップ長比で変速するため拍同期の保証ではない |
| [three.js LICENSE](https://github.com/mrdoob/three.js/blob/r180/LICENSE) | r180 | cf781430404b0ae0ba7d8dea3457a3515dd7c9b9 | MIT、著作権・許諾文の維持 |
| [createVRMAnimationClip.ts](https://github.com/pixiv/three-vrm/blob/v3.5.0/packages/three-vrm-animation/src/createVRMAnimationClip.ts) | v3.5.0 | dfa3a140e1abffb598d13b3d87c084abf40b6449 | normalized boneへのトラック割当、VRM0の軸補正、腰高さ比による移動量調整。欠損骨はスキップ、分母ゼロ防御は当該関数内に見当たらない |
| [three-vrm LICENSE](https://github.com/pixiv/three-vrm/blob/v3.5.0/LICENSE) | v3.5.0 | ed87d5f2705cf27f2bba838cfb7aebaba004ba49 | MIT、モデル・モーション素材の権利とは別 |
| [animation package.json](https://github.com/pixiv/three-vrm/blob/v3.5.0/packages/three-vrm-animation/package.json) | v3.5.0 | 5b697920892ad48acd0d48016b1ebd4878e8ad77 | core 3.5.0、three peer >=0.137、開発依存 ^0.180.0、ESM/CJS。r180との宣言上の整合あり、実行互換未検証 |

取得はGitHub接続の読取操作で成功。公開コードに追加有料API不要。固定版は候補であり最新・安全性保証ではない。02で配布物と依存の固定、ライセンス同梱、ブラウザ実行を確認する。

### 独立資料と反証

- [pixiv migration guide](https://pixiv.github.io/three-vrm/docs/documents/migration-guide-1.0.html): normalized boneの変更はVRM.updateでraw骨に反映。IKの処理順を固定し、raw骨補正が次回更新で上書きされないか検査。
- [MDN 日本語](https://developer.mozilla.org/ja/docs/Web/API/AudioContext/getOutputTimestamp): 音声出力時刻とperformance時刻の対応。描画フレーム累積を判定時計にしない。
- [Kovarら SCA 2002](https://graphics.cs.wisc.edu/Papers/2002/KSG02/) / [実験動画](https://research.cs.wisc.edu/graphics/Gallery/kovar.vol/Cleanup/): 接地制約の切替で不連続、膝伸展付近で膝跳ね、root調整が必要。単純IK・クロスフェードだけでは滑り防止にならない。論文の脚長変更はVRoidの体型維持条件と衝突し得るためそのまま採用しない。
- [three.ws 実装例](https://github.com/nirholas/three.ws/blob/main/docs/3d-asset-pipeline.md): animation-manager.js、animation-retarget.jsでリターゲット・一回再生・復帰を扱うとの公開記述。実運用成功の自己報告であり独立実測ではない。固定版・ライセンス未確認なのでコード採用保留。
- [three.js migration guide](https://github.com/mrdoob/three.js/wiki/Migration-Guide/bbd71846b57912569e0eb62f2973e284ef9241f5): 版更新による描画挙動変化がある。個別のダンス関連Issue/PRの原典取得は残件。無関係なIssueを合格根拠にしない。

### 01-04 設計候補（03の実装ではない）

音声出力の推定時刻を唯一の基準にし、入力イベントのperformance時刻を同じ時計へ変換する。拍位置は楽曲時刻とBPMマップから求め、待機・振付の位相を合わせる。READY/GROOVE/COUNTDOWNは成功振付なし。HIT/COMBOは判定済みイベントだけから方向・同時押し・連打に対応するクリップを選ぶ。MISSは成功キューを破棄し、現姿勢からRECOVER→GROOVEへ移行、次の成功で再開。古いfinishedイベントは状態世代番号で無効化する。PAUSEで時計・姿勢を固定し、再開時に音声位置を再取得。RESULTで成功キューを停止。

接地は左右独立の支持区間と踵/爪先接触点を素材側で明示し、意図的滑走を固定支点と区別。正規化骨の合成後に支持点・骨盤位置・到達可能範囲を考慮したIKを評価する。AI推論は別候補として扱い、通常補間をAIと呼ばない。具体的なIKライブラリの版・権利・ブラウザ動作は未確認。

02取得条件：左右支持・滑走・空中区間の正解付き待機/12振付、VRM0/1複数体型、3 BPM、欠損骨・腰高さゼロの異常入力、音声時刻と判定イベントのログ。04では36ケース、無入力/全MISS成功振付0、成功→MISS→再成功、左右誤り0、NaN 0、支持脚滑り5cm以下、床貫通1cm以下、反応100ms以内、着拍50ms以内、60fps目標/30fps以上を元条件のまま測る。

### 局所数値検査

JSの拍位相式のみ実計算: [{"bpm":90,"beatSeconds":0.6666666666666666,"phaseAtTwoBeats":2},{"bpm":120,"beatSeconds":0.5,"phaseAtTwoBeats":2},{"bpm":150,"beatSeconds":0.4,"phaseAtTwoBeats":2}]。2拍一致 3/3。音声・VRM・IK実行試験ではない。

残件：固定IK実装、個別Issue/PR、実ブラウザ・音声遅延・素材権利、正式docsへの統合。01未合格、E独立検証・A承認待ち。
