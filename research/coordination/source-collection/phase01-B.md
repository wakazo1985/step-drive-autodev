# STEP DRIVE 01｜担当B 公開技術・データ収集台帳

担当以外のファイルを変更せず、実調査結果をこのファイルに蓄積する。URL発見とファイル取得・実検証は区別する。

## 2026-12-16｜VRM 0.x/1.0の実モデルと使用許可の候補
- 原典：VRMMetalKit `LICENSE-MODELS.md` 固定commit `0f7b520209039277eadf14efbe26642fbc16757d`、blob SHA `69a7429225fbf2a6b7612ce9f58391bb2253a38d`。https://github.com/arkavo-org/VRMMetalKit/blob/0f7b520209039277eadf14efbe26642fbc16757d/LICENSE-MODELS.md 。GitHubから原文件とSHA確認済み。
- 掲載する実モデル候補：`AvatarSample_A_0.0.vrm.glb`（VRM 0.x、文書上CC BY、要出典表示）、`AvatarSample_A_1.0.vrm.glb` と `AvatarSample_M_1.0.vrm`（VRM 1.0、文書上再配布許可と改変条件）。モデル本体のダウンロード・埋込みメタ照合は未実施。権利の最終確定にはモデル内部の利用条件を実検査する。
- 実装環境上の注意：同リポジトリREADME `5e8af2b77c7dda27d074a5f436ee90d7367ec304` はApple Metal/Swiftベース（macOS/iOS/visionOS向け）。ブラウザ向けthree-vrmと混同しない。https://github.com/arkavo-org/VRMMetalKit/blob/0f7b520209039277eadf14efbe26642fbc16757d/README.md 。
- 規約の一次情報：VRM1.0メタ仕様 https://github.com/vrm-c/vrm-specification/blob/master/specification/VRMC_vrm-1.0/meta.md 及び https://vrm.dev/en/licenses/1.0/ 。VRMの商用・再配布はモデル個々のメタ条件と原作者の許諾を照合する。
- 次の調査：モデル内部メタ/権利の検査、VRM0/1をブラウザで読める公開実装と依存、動作クリップ・リターゲティングの具体的データ、AIモーションモデルの重みと商用/再配布条件。


## 2026-12-16｜固定版CCD IKと接地遷移の反証
- three.js r180 (npm three@0.180.0) の実ファイル3件をGitHub APIで取得。ソース https://github.com/mrdoob/three.js/blob/r180/examples/jsm/animation/CCDIKSolver.js blob ab85e40ee3d13dc225816fba334f5f37d854c556、ライセンス https://github.com/mrdoob/three.js/blob/r180/LICENSE blob cf781430404b0ae0ba7d8dea3457a3515dd7c9b9、パッケージ https://github.com/mrdoob/three.js/blob/r180/package.json blob fb4fe9d2224cffaf922f006cbff4b4adda87ecf5。タグとblobを記録、タグのcommit SHAは未取得。
- MIT: 商用・改変・再配布可能、著作権と許諾文の保持が必要。モデル・モーションの権利は別。ES module、three/addons/animation/CCDIKSolver.js からimport可能、three本体に依存。ブラウザ向け候補だがVRMとの実行互換は未検証。
- 実ソース照合: updateOne(ik, overrideBlend) は mesh.skeleton.bones を参照し、rotationMin/MaxをEuler成分のmax/minで制限、初期quaternionからslerpでchainBlendを適用する。静的照合3項目（骨格参照・角度制限・ブレンド）確認。実行試験0件。正規化VRMボーンとSkinnedMesh骨格の対応を別途確認する必要がある。
- 反証: https://github.com/mrdoob/three.js/issues/29682 (2024-10-17、r169) は初期回転が±π付近のGLTFで制限区間が境界をまたぐと不具合が生じるという報告。r180にもEuler成分制限があるが、同じ不具合の再現・修正有無は未確認。採用保留。公式API https://threejs.org/docs/pages/CCDIKSolver.html と固定版実ソースを照合。
- 別方式の研究: Kovar, Schreiner, Gleicher (2002), Footskate Cleanup for Motion Capture Editing, DOI 10.1145/545261.545277, https://research.cs.wisc.edu/graphics/Gallery/kovar.vol/Cleanup/ 。公開比較映像と論文概要ではフレーム独立IKの接地切替不連続、膝伸展付近の急変、root補正を扱う。前後フレームの補正ブレンドと微小な脚長変更を用いるため、固定骨長VRMや即時入力にそのまま適用しない。論文のコード・素材再配布権は未確認、複製なし。
- STEP DRIVEへの適用候補: 左右独立の支持足ターゲット、接地解除時のブレンド、骨盤の到達可能性を分けて検証。次回は±πをまたぐ膝制限、両足支持から片足支持への遷移を実骨格で試すか、別の二関節IK候補を取得する。独立支持足ラベル、実VRM、AI重みは今回未取得。品質閾値は設定しない。
- 今回は正本2件・既存台帳1件・外部原典3件のAPI取得。Web検索3語（英語・日本語・研究）。日本語の独立利用例およびPR本文は未確認。ゲーム実装なし。
