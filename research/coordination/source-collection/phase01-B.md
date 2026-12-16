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

## 2026-12-16｜二関節IKの代替：ozz-animation 0.16.0
- 固定タグの原典4件をGitHub APIで実取得。https://github.com/guillaumeblanc/ozz-animation/blob/0.16.0/src/animation/runtime/ik_two_bone_job.cc (blob eec982647bcc4da97e211f0a2d98e28f0a6e198c)、https://github.com/guillaumeblanc/ozz-animation/blob/0.16.0/samples/foot_ik/sample_foot_ik.cc (eed3603de6ef384ec5263ecfa011dccb8988cdf2)、https://github.com/guillaumeblanc/ozz-animation/blob/0.16.0/LICENSE.md (38cd7c23cbae9c80ff8f1a42a3482d4859268417)、https://github.com/guillaumeblanc/ozz-animation/blob/0.16.0/CMakeLists.txt (435034f22a6a97db5091f37bdfcbb41d03b8b61d)。タグのcommit SHAは未取得。
- MIT原文確認。商用・改変・再配布可能、著作権と許諾文保持。サンプル素材の権利は別途確認。C++、CMake 3.24以上、ozz SIMD数学・quaternion依存。FBX SDKはFBXツール用で無ければ無効化する設定あり。EMSCRIPTEN条件分岐あり、ただしthree-vrmとのWASM接続・実ビルド未確認。
- IKTwoBoneJob::Run は Validate、SoftenTarget、ComputeMidJoint、ComputeStartJoint、WeightOutput を実行。中間関節軸とpole vectorを使用、余弦をclamp、weight<=0でidentity補正、reached=false。Runのtrueは到達成功と同義でない。固定骨長・膝方向・伸展限界・ブレンドを分離できる候補。サンプルは左右のhip/knee/ankleを個別に指定する。公式 https://guillaumeblanc.github.io/ozz-animation/samples/foot_ik/ は床raycast→骨盤補正→各脚IK→足首aim IKの順序を説明。接地意図の独立ラベルを供給するものではない。
- 独立比較： https://github.com/orangeduck/Motion-Matching/blob/main/controller.cpp の ik_two_bone は最大伸展を制限しforward vectorで曲げ方向を制御する別C++実装（Web本文確認、固定版/権利未確認）。https://ezengine.net/pages/docs/animation/skeletal-animation/ik/two-bone-ik-component.html はアニメーションpose更新がないとIKが適用されない実装上の制約を明示。https://www.youtube.com/watch?v=w7pon6OIMiw (VRMLiveViewer 3.10、2024-11-16) はつま先IKの改善例とモデル差・足首方向不一致による変形の失敗条件を日本語で説明。映像自体の実測なし。https://scrapbox.io/ke456memo/%2327_pixiv%2Fthree-vrm%E3%81%A7VRM%E3%81%AB%E5%AF%BE%E5%BF%9C%E3%81%97%E3%81%9FIK%E3%82%92%E5%AE%9F%E8%A3%85%E3%81%99%E3%82%8B はthree-vrm用CCDの日本語実装例、公開デモあり、権利・固定版・動作未確認。
- 適用判断：ozzは比較候補、直接採用保留。左右支持脚の目標と骨盤補正、膝軸、足首方向を別々に扱う。床raycastだけで踊りの支持意図を決定しない。次はブラウザネイティブの二関節IKまたはozz WASM既存バインディング、実VRMで到達不能・weight=0・左右切替の試験。関連Issue/PR本文・研究論文の新規取得・実行試験は未実施。原典4件取得、Web検索3語、実行試験0件。正本2件取得。品質閾値設定なし。

## 2026-12-16｜ブラウザ向け二関節IK比較：Babylon.js 7.0.0
- 固定タグ7.0.0の原典3件をAPI取得。https://github.com/BabylonJS/Babylon.js/blob/7.0.0/packages/dev/core/src/Bones/boneIKController.ts blob `8c47d053b3eb10b9fc0d1f86ce1db5dd5b1e3ae7`、https://github.com/BabylonJS/Babylon.js/blob/7.0.0/license.md blob `7853ac1b7b32819fb9b2182d65649e3f7d488566`、https://github.com/BabylonJS/Babylon.js/blob/7.0.0/packages/dev/core/package.json blob `895c8774e78885eeed583fe3ad93bc4525703323`。タグcommit未取得。Apache-2.0、商用・改変・再配布可、ライセンス保持・変更表示・該当NOTICE保持が必要。素材権利は別。
- TypeScript、Babylon固有Bone/TransformNode/Vector3/Quaternion/Matrix依存。公開API https://doc.babylonjs.com/features/featuresDeepDive/mesh/bonesSkeletons 。内部packageはprivateの@dev/coreであり公開npm版と同一視しない。three-vrmへの直接互換なし、エンジン変更は提案しない。比較候補。
- constructorは親骨と骨長/子骨を要求しcomputeAbsoluteMatricesを実行。updateはpole target、bendAxis、maxAngle、slerpAmountで二関節を補正しlinked transformへ回転を反映。_setMaxAngleは最大到達距離を余弦則で計算。距離ゼロの除算ガードは取得ソースの該当式に見当たらない。
- 局所数式試験（原典の余弦則とclampのみ、骨長1/1、実ライブラリ実行ではない）4件: [{"target":1,"clamped":1,"finite":true,"angles":["1.0471975511965979","1.0471975511965979"]},{"target":2,"clamped":2,"finite":true,"angles":["0","0"]},{"target":3,"clamped":2,"finite":true,"angles":["0","0"]},{"target":0,"clamped":0,"finite":false,"angles":["NaN","NaN"]}]。有限値期待3件成功、距離0でNaN 1件失敗。実VRMでの再現は未確認。閾値設定なし。
- 利用者の成功/失敗: https://forum.babylonjs.com/t/how-can-i-get-the-boneikcontroller-to-work/13811 (2020年) はBlender由来骨格でbendAxis反転が必要だった例。https://forum.babylonjs.com/t/boneikcontroller-demo-broken/43211 (2023-08-11) は絶対行列更新不足の修正PRを紹介、固定版にcomputeAbsoluteMatrices呼出が存在することを照合。PR本文・番号・実再現は未確認。https://forum.babylonjs.com/t/bonelookcontroller-with-more-than-2-bones/49320 (2024-04-03) は複数制御の競合を報告、全身制御を二関節だけで解決しない。Web検索3語、日本語独立資料・新規論文は未確保。
- 適用: 左右脚のpole方向、到達不能、距離ゼロ、モデル差替え時の行列更新を検査候補に追加。採用保留。次はthree.jsネイティブ二関節IKまたはAI重みの権利・依存を調査。原典3件、正本2件、既存台帳取得、数式試験4件、実ライブラリ/VRM試験0件。ゲーム制作なし。
