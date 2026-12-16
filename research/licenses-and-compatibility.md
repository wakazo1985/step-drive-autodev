# STEP DRIVE 工程01｜実体別ライセンス・依存・互換性照合
記録：2026-12-16 A。ここに示すのは実取得済みコードの権利確認であり、ゲーム本体/音源/VRM/AI学習済み重みの利用承認ではない。公開・工程02以降への移行は禁止。

## 取得済み原典3種（リポジトリmain再取得照合）
|機能候補|上流固定commit|取得済みコード（Git blob SHA）|ライセンス原文（Git blob SHA）|結果|
|---|---|---|---|---|
|VRMアニメーションクリップ変換|pixiv/three-vrm `52e006029a3180f004a3fcbcdbfe2cb8ee193d89`|`research/source-examples/three-vrm-animation/createVRMAnimationClip.ts` (`caee0b26c40768f8011773b0346df19ceb824d3c`)|`research/source-examples/three-vrm-animation/LICENSE` (`ed87d5f2705cf27f2bba838cfb7aebaba004ba49`)|MIT原文取得。THREE・VRMAnimation・VRMLookAtQuaternionProxy等の依存、ブラウザ実行未検証|
|音楽ゲーム判定テスト|religa/stepfever `bfc323222aae35bbc9a35c7ec2ab7ccf3d0a9268`|`research/source-examples/stepfever/judgment.test.ts` (`913aab3128aaf03a609bba780dbc5050d382febc`)|`research/source-examples/stepfever/LICENSE` (`ad2e4e0dd70d0134fa2692be492f7edc16a476d8`)|MIT原文取得。vitestとJudgmentEngineをimport。テストランナー実実行・独立期待値未検証|
|接地制約評価候補|nv-tlabs/kimodo `e1c219c99b4b94ba48be1fb6a1cbc64ecee4c954`|`research/source-examples/kimodo/constraints.py` (`20606c6ff0ba63aa24b013a09d01d0c3f0a0c4e2`)|`research/source-examples/kimodo/LICENSE` (`e048a61796b130714fac0dffe9a3c2a1faf9521d`)|Apache-2.0原文取得。torch・kimodo内部モジュール等をimport。PyTorch実行・ブラウザ互換未検証|

## 配布時に必要な対処
- MITコードを改変・配布する場合は著作権表示と許諾文を保持。Apache-2.0はライセンス文、必要なNOTICE・変更の告知等を個別確認して保持。コード権利と素材権利を混同しない。
- 上記のsourceは研究参照コピーであって、製品への採用ではない。実際の依存バージョンとライブラリ互換、ブラウザ動作、ビルドを確認する。
- VRMモデルとVRMA/BVHモーション、3曲とSE、15譜面の権利、学習済みAI重みの利用・配布、独立正解データはこの3コードのライセンスからは導けない。各資産のライセンスと固定取得元を別に検証する。
- UnderPressureコードは研究用制限が別途記録されている（`research/quality-methods.md`）。商用ゲーム向け採用・同梱は禁止のまま調査する。データが別ライセンスであっても再配布可と推定しない。

## 01判定
静的ソース存在確認・LICENSE原文確認: 各3件。依存コードの実ビルド0件、実ブラウザ0件、権利確認済みの楽曲/VRMモデル/AI重み0件。工程01 FAIL。次に `assets/manifest.json` に各実取得物と不足を事実に即して登録し、曲/モーション/VRM/重みの個別権利を収集する。
