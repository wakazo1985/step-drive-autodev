# STEP DRIVE 01｜担当B 公開技術・データ収集台帳


> **現在の使用区分（2026-12-23整理）:** [B取得物の整理済み一覧](phase01-B/README.md)。旧Web技術・重み未許諾のTeMuDanceは参考用へ分離、UniVRM重複フォルダは統合。過去の記録・パスは当時の証拠として残す。旧パス→現パスは一覧参照。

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

## 2026-12-16｜音楽条件付きAIダンス EDGE：推論入口と重み取得条件
- 固定commit 17c3428669ed6733edd9d8c66f7dc62060b8e46d の Stanford-TML/EDGE 原典4件をAPI実取得。https://github.com/Stanford-TML/EDGE/blob/17c3428669ed6733edd9d8c66f7dc62060b8e46d/LICENSE (blob 014d80e977ac74da1ac2f34462436ab1d9a92533)、https://github.com/Stanford-TML/EDGE/blob/17c3428669ed6733edd9d8c66f7dc62060b8e46d/download_model.sh (2aeb5d75926768adf8b7d1eaa5a375a5ff4b6b0d)、https://github.com/Stanford-TML/EDGE/blob/17c3428669ed6733edd9d8c66f7dc62060b8e46d/test.py (dfd96da961f6acd46db8eca5f335aba5fd9719a2)、https://github.com/Stanford-TML/EDGE/blob/17c3428669ed6733edd9d8c66f7dc62060b8e46d/README.md (fd2f2e39794213e999e548370c7f489f0b00f588)。
- コードMIT原文確認、商用・改変・再配布可（著作権・許諾文保持）。重み・学習データ・FBX素材の権利は別途確認、同梱しない。公式重み取得先 https://drive.google.com/file/d/1BAR712cVEqB8GR37fcEihRV_xOC-fZrZ/view 。スクリプトはcheckpoint.ptへ保存するが証明書検証を無効化するオプションを含むためそのまま実行せず、公式Driveリンクを使用する候補。重み本体・サイズ・ハッシュ・取得成功・権利未確認。
- test(opt) はWAVを5秒窓/2.5秒刻みで分割、jukeboxまたはbaseline特徴を抽出、EDGE(opt.feature_type,opt.checkpoint)からrender_sampleを呼ぶ。キャッシュ特徴再利用あり。局所算術検査: out_length=5,10,20秒に対し sample_size=int(out_length/2.5)-1 はそれぞれ1,3,7窓、重複結合の長さ5+2.5*(n-1)は5,10,20秒で一致（3件、実推論ではない）。短い入力で窓数不足ならrandintの上限が負になる可能性、実再現未実施。
- READMEの検証環境はDebian10/Python3.7.12/PyTorch1.12.1/T4/CUDA11.6、GPUメモリ16GB以上を推奨。jukemirlib、pytorch3d、accelerate(fp16)依存。Windows非公式、ブラウザ直接推論の証拠なし。environment.yml取得は404 NOT_FOUND、代替としてREADMEの環境記述を取得済み。依存の完全固定は未確認。
- 原論文 CVPR2023 https://openaccess.thecvf.com/content/CVPR2023/papers/Tseng_EDGE_Editable_Dance_Generation_From_Music_CVPR_2023_paper.pdf 、公式 https://edge-dance.github.io/ は音楽条件付き拡散生成と接地整合を説明。独立研究 https://pmc.ncbi.nlm.nih.gov/articles/PMC12627580/ はSMPL24関節・151次元（接地4、回転144、root3）を利用。日本語の独立研究 https://www.interaction-ipsj.org/proceedings/2025/data/pdf/INT25004.pdf はEDGE公開コードを再実装しRTX A4500 4枚で学習、原論文の学習/テスト分割が不明と指摘。別実装のモデルカード https://huggingface.co/ZeyuLing/Motius-EDGE-AISTPP はMIT表記・safetensors・固定上流commit・30fpsを提示するが重み実体/権利連鎖は未確認。
- 適用判断: 事前生成モーション候補、即時成功/MISS反応のリアルタイム推論としては未実証。SMPLからVRMへの変換、音楽特徴抽出の負荷、生成時間、接地正解の独立性、重み権利が残る。Issue/PR本文未取得。次はsafetensorsの実ファイルメタデータと上流重みの許諾、依存固定、別の軽量推論候補を確認。原典4件取得、1件404、Web検索3語、算術試験3件、実推論0件。ゲーム制作なし。

## 2026-12-16｜MotionBricks native移植の実API・固定重み配布マニフェスト
- 原典 https://github.com/localai-org/motion-bricks.cpp のmainから4ファイルをAPI実取得。include/motionbricks/motionbricks.h blob e7c012e0f8f1cd1451f595a407373163606ec895、LICENSE blob 261eeb9e9f8b2b4b0d119366dda99c6fd7d35c64、scripts/download_gguf_weights.py blob dee9fe705c1b6c7505fc64ec67561862bd3b934b、scripts/hf/MotionBricks-G1-GGML/MANIFEST.json blob 63ee74c87685125a34604d0af01384449ab33ad5。移植側commit未確定、blobで内容識別。
- C ABI v1: mb_runtime_options_set_model_kind はG1=0/SOMA=1、mb_model_load、mb_agent_set_context、mb_agent_plan、mb_agent_advance、mb_motion_get_local_rotations_xyzw、mb_motion_copy_field (CONTACTS=3) を宣言。出力バッファはmotion_freeまで有効。SOMA宣言は人型重み取得や推論成功の証拠ではない。C++/GGML CPU/Vulkan、CMake、Go/PureGo nativeサーバーとThree.js描画。ブラウザはWebSocket経由で描画する構成でありブラウザ内推論ではない。
- 固定配布元 https://huggingface.co/LocalAI-io/MotionBricks-G1-GGML/tree/cc2a47603dbc203a4f18f35dd06ed3611833f506 、上流 NVlabs/GR00T-WholeBodyControl a0732b642c0333077e127a2f56ab0014c196bca4。実マニフェストJSON解析成功、21件、合計733427543 bytes、パス重複なし、全SHA256が64桁16進（静的検査2件成功）。pose.gguf 546369984 bytes SHA256 6db82e5a67a355052f283bbcab104b71ecfc333dc8d9017c3812eb6f9650756e、root.gguf 136504000 bytes SHA256 46268d77e5c15449d68a39ce6ec7145e9eb457c5114d5dca934bd3ab539b29db、vq-decoder.gguf 49753440 bytes SHA256 6a1114b6906b07fab9deb18d602b4e731e1b5794318b1643ffd0605692f62d1e。取得スクリプトvalidはサイズとSHA256を照合、safe_relativeは絶対パス/親参照/許可外拡張子を拒否。実バイナリ取得・ハッシュ実測・推論は0件。
- Apache-2.0コード原文確認、商用/改変/再配布は条件付き可能。重みは別契約。公式 https://github.com/NVlabs/motionbricks はNVIDIA Open Model Agreementとサンプルモーション評価専用ライセンスを区別。移植マニフェストの表記はNVIDIA Open Model Licenseであり、上流旧版と現行契約を同一視しない。スタイル素材の権利連鎖未確認につき同梱不可扱い。契約全文未取得。
- 比較根拠 https://github.com/localai-org/motion-bricks.cpp/blob/main/docs/IMPLEMENTATION.md と https://github.com/localai-org/motion-bricks.cpp/blob/main/reference/README.md 。移植者はG1の14計画のCPU/Vulkan比較成功を報告するが、CPU/CUDAの近接logit選択差も報告。独立した今回の試験ではない。G1 34関節はVRM人型の直接代替ではない。STEP DRIVEでは成功/MISS遷移の人型SOMA候補を別途調べ、ローカルサーバー必須なら静的公開要件との整合を確認する。論文原典、日本語独立資料、Issue/PR本文、SOMA重みの固定ハッシュ、VRM変換は未確認。次回はSOMA ONNXの実配布マニフェストとWebGPU演算互換性を調査。
- 今回正本2件、既存台帳1件、外部原典4件取得、Web検索3語、JSON静的検査2件成功、実推論0件。ゲーム制作なし。

## 2026-12-16｜人型SOMA ONNX v0.2.0の実テンソル仕様と接地API
- NVlabs/motionbricks 固定タグ v0.2.0 の原典5件取得。https://github.com/NVlabs/motionbricks/blob/v0.2.0/docs/soma_model.md blob 58ada3d21be6b305a2101fa4b7cd87940c126b3f、https://github.com/NVlabs/motionbricks/blob/v0.2.0/motionbricks/assets/onnx/soma/soma_n1.json blob 0c3273df2e750fdc2b48f1a4946888c233c94437、https://github.com/NVlabs/motionbricks/blob/v0.2.0/motionbricks/animation/foot_contacts.py blob 63f373d2a730b2b8db6656ae165195e6ae312812、https://github.com/NVlabs/motionbricks/blob/v0.2.0/tools/onnx/pyproject.toml blob ea0b9a93954409ac82e8af406ffad1871d0f13d6、https://github.com/NVlabs/motionbricks/blob/v0.2.0/motionbricks/assets/onnx/LICENSE.md blob 6b4344cc391a184564be0e9be387bc40de091c5f。タグcommit未取得。
- SOMA 30関節、ONNX opset17、FP32/混合FP16、30Hz。入力7テンソル、出力2。local_poses [1,8,267]、pred_global_motions [1,64,366]、pred_num_tokens [1]。4文脈+4目標、6～16トークン、境界除去後18～58フレーム。Y上、XZ床、m単位。実JSON解析・静的検査6件（関節数、関節名一意、入力数、出力数、入力次元、出力次元）結果 [true,true,true,true,true,true]。実推論ではない。
- foot_contacts.py はApache-2.0、Warp依存。validate_foot_contacts はfloat32 [capacity,4] とdeviceを検査、sample_foot_contacts は隣接フレームの線形補間。順序は左踵・左つま先・右踵・右つま先。予測信頼度であり独立支持脚正解ではない。生出力は0～1外もありエンジンでclamp。STEP DRIVEでは左右足の接地補助候補、独立正解は別途必要。
- 重み所在 motionbricks/assets/onnx/soma/mmm_v6_soma_fp32.onnx と mmm_v6_soma_fp16.onnx。NVIDIA Open Model Agreement https://www.nvidia.com/en-us/agreements/enterprise-software/nvidia-open-model-agreement/ が適用され、モデルカードは条件付き商用利用・改変モデル再配布を明記。契約全文・重み容量/ハッシュ/本体未取得、無断同梱なし。https://huggingface.co/nvidia/MotionBricks/blob/main/soma/README.md は別形式のFP32 SafeTensorsチェックポイントを説明。公式取得手順 https://github.com/NVlabs/motionbricks/blob/main/tools/onnx/README.md 。exporterはPython3.12、numpy1.26.4、onnx1.23.2、safetensors0.8.0、torch2.14.0+cpu固定、実インストール未実施。公式推論はWindows RTX4090 TensorRT10.8、WebGPU互換未確認。モデルカードは完全なONNX品質評価、FP16比較、独立最終テストが未提示と明記。論文 https://doi.org/10.1145/3811334 は方法論の根拠であり当該ONNXの独立試験ではない。
- 適用候補: SOMAの左右脚・足首・つま先をVRM humanoidへ対応付け、成功/MISS遷移の目標姿勢を入力する。音楽入力はなく拍同期は別処理。採用保留。次回はONNXファイルのLFSメタデータと演算一覧、WebGPU/WASM対応、SOMA→VRM変換実コードを確認。今回正本2件、台帳取得、外部原典5件（JSON再取得1回）、Web検索3語、静的検査6件、実推論0件。日本語独立資料・Issue/PR本文未確認。ゲーム制作なし。

## 2026-12-16｜ONNX Runtime Web 1.22.0 の固定版互換性
- microsoft/onnxruntime v1.22.0 原典3件をAPI取得: https://github.com/microsoft/onnxruntime/blob/v1.22.0/js/web/docs/webgpu-operators.md (blob 5c8748d75c2bc7b962d1aedc992e918879a2a6e8)、https://github.com/microsoft/onnxruntime/blob/v1.22.0/js/web/package.json (0af25136324721c93d32da07e079a0e46d6890b9)、https://github.com/microsoft/onnxruntime/blob/v1.22.0/LICENSE (48bc6bb4996ac924359e8e28b9ae88970e5ed3fc)。タグcommit未取得。MIT原文確認、商用・改変・再配布は許諾文保持条件で可能。モデル権利は別。依存 flatbuffers ^25.1.24、guid-typescript ^1.0.9、long ^5.2.3、platform ^1.3.6、protobufjs ^7.2.4、onnxruntime-common（リポジトリ内参照）。npm公開パッケージ実インストール未実施。
- 固定版の演算表では MatMul、Softmax、Gather、ScatterND、LayerNormalization のopset17対応記載あり。ただしReshape/ShapeはGPUカーネルなし、Attentionはmask/past/present未実装の注記。SOMAの実ONNXグラフ未取得につき全演算互換は未判定。API候補 InferenceSession.create(modelPath,{executionProviders:['webgpu']})、import onnxruntime-web/webgpu。公式 https://onnxruntime.ai/docs/tutorials/web/ep-webgpu.html 。WASMを別比較候補とする。実行試験0件。
- https://onnxruntime.ai/docs/tutorials/web/large-models.html はChrome ArrayBuffer約2GB、protobuf 2GB、WASMメモリ4GBの制約を説明。重み容量だけで実行時メモリを判断しない。https://onnxruntime.ai/docs/get-started/with-javascript/web.html の互換表はWindows Chromium WebGPUおよびFP16のブラウザ版条件を示すが、GPU機能と実機検査が別途必要。
- 反証: https://github.com/microsoft/onnxruntime/issues/27661 (2026-03-15) はWebGPUのDiv→Ceilで浮動小数点誤差による誤結果を報告、別モデルの事例でSOMAへの影響・固定版での再現は未確認。https://github.com/microsoft/onnxruntime/issues/9758 (2021-11-14) は旧WebランタイムのFP16制約を報告、現行版の非対応根拠にはしない。日本語資料 https://onnx.ubitools.com/tutorials/web/ep-webgpu/ は公式文書の翻訳で独立実験ではない。
- STEP DRIVE適用: ブラウザ推論の比較候補として固定版の演算・依存・権利を記録。次はSOMA重みの正規取得と実グラフ演算抽出、WebGPU/WASMセッション生成、同一入力の出力比較、描画と推論の競合測定。採用保留。正本2件・台帳取得、外部原典3件、Web検索3語、実行試験0件。新規論文・PR本文・独立日本語実験・重み本体未取得。ゲーム制作なし。

## 2026-12-16｜FBXリターゲティング固定版とモデル差替えの反証
- pixiv/three-vrm commit 52e006029a3180f004a3fcbcdbfe2cb8ee193d89 の実ソース https://github.com/pixiv/three-vrm/blob/52e006029a3180f004a3fcbcdbfe2cb8ee193d89/packages/three-vrm/examples/humanoidAnimation/loadMixamoAnimation.js (blob acc5a5fb0eda89b4987ffabac5480f26a9ab0ba6)、同core例は同一blobで重複取得、骨対応表 https://github.com/pixiv/three-vrm/blob/52e006029a3180f004a3fcbcdbfe2cb8ee193d89/packages/three-vrm/examples/humanoidAnimation/mixamoVRMRigMap.js (blob e30086be191455bcc7816aeeb3d50b259f99d299)、LICENSE (ed87d5f2705cf27f2bba838cfb7aebaba004ba49)、packages/three-vrm/package.json (cfafd6ec5e0088ce3b54f28b412cbd8c4ed83f5e) を取得。package version 3.6.1、three peer >=0.137、開発依存 ^0.186.0。MIT原文確認、商用・改変・再配布は許諾文保持条件。FBX素材の権利は別。
- loadMixamoAnimation はFBXLoader.loadAsync、AnimationClip.findByName('mixamo.com')、normalizedRestPose.hips.position、getNormalizedBoneNodeを使用。親rest world quaternionと骨rest逆回転で補正、VRM0のX/Z反転、hips高さ比で移動をスケールする。取得版は元track.valuesを変更するため、同じ読み込み済みassetの再利用時は注意。高さゼロの除算ガードは見当たらない。左右脚対応表の文字列検査6件: [{"s":"LeftUpLeg","ok":true},{"s":"RightUpLeg","ok":true},{"s":"LeftLeg","ok":true},{"s":"RightLeg","ok":true},{"s":"LeftFoot","ok":true},{"s":"RightFoot","ok":true}]。実FBX/VRM実行なし。
- https://github.com/pixiv/three-vrm/issues/1387 (2024-04-02) は別VRoidへの差替えで回転・スケールが崩れた例、親Object3Dで回転を補正したとの報告。https://github.com/pixiv/three-vrm/discussions/1524 (2024-11-06) はVRMA変換時のhips高さがほぼゼロでT-pose違反との指摘、警告修正#1525を参照。既知の沈下Issueに関連するPR https://github.com/pixiv/three-vrm/pull/1649 はWeb取得エラーで本文未確認。https://note.com/npaka/n/ne34d7b70743c は日本語BVH実装例、単位調整・hipのみ位置・複数股関節回転合成を説明、旧版で現行互換未確認。https://github.com/saori-eth/vrm-mixamo-retargeter はFBXオブジェクト直接入力の別候補、README上MIT、固定版・実ソース未取得。
- STEP DRIVE適用候補: 成功/MISSクリップ切替時の骨盤基準高さ、左右脚軸、異体型モデルでの再ターゲット、元トラックの再利用を検査。採用保留。正本2件、台帳取得、外部原典4種類（重複1件）、Web検索3語、静的検査6件、実動作0件。新規論文・PR本文・モーション実体・重み未取得。次は修正PRの差分、権利確認済みFBX/VRMA実体と複数モデルでの切替試験。ゲーム制作なし。

## 2026-12-16｜open-vrma：再配布可能な実モーション候補と接地メタデータ
- 新規原典 sanamiy/open-vrma main の5ファイルをAPI取得。https://github.com/sanamiy/open-vrma/blob/main/README.md blob 7dde16aa8158c1f186587401a42d92e5eab1f4e3、LICENSE 8a66d655c54baaf0e469e53e6ab1caa9542474f9、LICENSE.dataset.md 8a6a1fca5e34a3a0137947a9e485a350527f6e32、package.json 40ac4011633244e8eea7367e21713505fb9aea12、tools/analyze.mjs 774a4509f3d79e1583581ed454e6a29b326e1008。package 0.1.0、ES modules、three 0.186.1、ajv 8.17.1、ajv-formats 3.0.1。コードMIT、商用・改変・再配布は許諾文保持条件。commit未確定、blobで識別。
- 配布 https://huggingface.co/datasets/Sanami/open-vrma は2749本（CMU2503、Quaternius87、KayKit159）を掲載。README取得版はKayKit追加前の記述であり配布版と同一視しない。各VRMAと隣接motion.jsonが対。例 cmu/60_01.vrma（サルサ）、cmu/60_01.motion.json。hf download Sanami/open-vrma --repo-type dataset --include "cmu/60_01.*" が選択取得候補。実バイナリ・固定配布revision・個別メタデータ未取得。
- LICENSE.dataset.md はCMUの製品組込み・改変・再配布可、素材単体販売不可、謝辞を求める条件を記載。CMU原典FAQ http://mocap.cs.cmu.edu/faqs.php は今回本文未取得。Quaternius/KayKitはCC0、変換メタデータもCC0だが元素材条件は維持。Quaternius原典 https://quaternius.com/packs/universalanimationlibrary.html (2025年3月) のCC0表記と独立カタログ https://tmhsdigital.github.io/Free-Game-Dev-Assets/entry/quaternius-universal-animation-library/ (2026-11-18確認表記) を照合。KayKit原典未確認。
- analyze.mjs のaddSolesは足首とつま先のrest高さを差し引いた低い方を採用、floorHeightは静止足の下位10%（不足時全体下位2%）、groundVelocityは床近傍の水平速度中央値、contactsは床相対速度と高さで接地区間を推定、poseAtは開始終了の支持脚・腕・姿勢を分類。tempoは動作強度の自己相関。移動床を仮定する推定なので意図的滑走と誤滑走の独立正解ではない。原典の5cm/1m/s等はタグ生成条件でありゲーム品質閾値に採用しない。配布者は54本の目視確認とつま先立ち・短い着地・台上動作の誤判定を報告。全タグは自動推定、音楽BPMとは別。30fps変換、CMUは手指なし・床貫通残存、KayKitは首肩指なしとの記載。
- 適用候補：全身振付・待機・成功/MISS遷移用のクリップ検索にkind/locomotion/loop/poses/tempoを使い、実VRMで左右支持と全身動作を確認する。独立正解としては不適合。別候補 https://3dretarget.com/ja/vrma-viewer はCC0 dance/idle/walkを掲載（実ファイル未取得）。https://github.com/sktkkoo/Yorishiro/blob/main/CREDITS.ja.md は抽出可能なVRoid公式モーションの再配布禁止を指摘、静的Web公開で同梱可能とは判断しない。日本語資料あり、独立実動作・論文・PR本文未取得。
- 今回正本2件・既存台帳取得、外部原典5件、Web検索5語、実モーション取得0件、実行試験0件。次は個別CC0 VRMAとmotion.jsonの固定revision・実取得・GLB構造検査、CMU原典権利確認。採用保留、ゲーム制作なし。

## 2026-12-16｜KayKit原典権利の確認とCC0実素材取得経路の検査
- 新規原典 https://kaylousberg.itch.io/kaykit-character-animations を本文確認。2026-12-04 20:58 UTC更新、Free 1.1 (14 MB)、161 humanoid animations、Rig_Medium/Large、FBX/glTF、CC0 1.0、商用利用・改変・再配布可、クレジット不要。作者は未改変品の転売・自作主張を控えるよう要請。Blenderソース有料版は対象外。元配布161本とopen-vrma変換159本は同一集合と断定しない。
- 独立資料 https://tmhsdigital.github.io/Free-Game-Dev-Assets/entry/kaykit-character-animations/ (2026-08-24確認) と https://paistra.com/assets/kaykit-character-animations (2026-11-25掲載) はCC0・FBX/glTFを照合。https://www.ooglex.com/motion-studio/kaykit.html はGLBプレビュー・骨格名照合の実装事例だが、関節軸やIKの検証を行わないと明記。日本語の独立変換事例 https://zenn.dev/okuoku/scraps/817cf0eeb00d9a (2025-08-31) はQuaternius Godot GLBをBlenderでボーン割当・Action選択・VRMA出力し、VRoid Hub利用とスカート補正問題を報告。実行者の報告であり今回の試験ではない。
- 取得試行: https://huggingface.co/api/datasets/Sanami/open-vrma/tree/main/quaternius/ual1 と https://huggingface.co/api/datasets/Sanami/open-vrma はWeb取得不可。別経路curl -L --max-time 12 は curl: (6) Could not resolve host: huggingface.co。固定revision・個別ファイル・ハッシュ未取得。配布カードは取得可能だが実体取得とは区別。次は配布サイトのファイル一覧またはCC0サンプル配布元から個別VRMAを取得しGLB構造を検査。KayKitは首肩指の欠落があるため全身待機の単独採用は保留。QuaterniusのBlender変換は代替候補、依存版未確定。新規コード・バイナリ取得0件、実動作0件、Web検索3語、正本2件・台帳取得。論文・PR本文未取得。ゲーム制作なし。


## 2026-12-16｜XRBlocksのGLB→VRM変換・待機遷移と素材権利の分離
- 新規原典 google/xrblocks main の4ファイルをAPI実取得。https://github.com/google/xrblocks/blob/main/demos/vrm-avatar/VRMAvatar.js blob 364353972b40a18752ea91a449c778dbfb8443e7、同README.md 5193369fd19b579a89362ca7eb9396d932d6c596、main.js dcfd0ef7dd6fe62d954c38d1c220e9ae3e2fa56d、https://github.com/google/xrblocks/blob/main/LICENSE 2f39021e3e6ede81706843efdbf2a86165706b1c。commit未確定、blobで識別。Apache-2.0原文取得、商用・改変・再配布はライセンス/変更通知/該当NOTICE保持等の条件付き。READMEの依存はthree 0.186.0、three-vrm ^3、xrblocks 0.26.0。依存完全固定・実インストール未実施。
- retargetGLBClip はMesh2Motionのpelvis、thigh_l/r、calf_l/r、foot_l/r、ball_l/r等をVRM humanoidに対応、独立Tpose.glbのrest quaternionで補正。元回転配列を直接変更せず新Float32Arrayを生成。VRM0のX/Z符号反転、骨盤高さ比の分母をMath.max(0.1, ...)で制限。Z上の素材を前提に位置トラックをYへ変換し水平移動をゼロ化するため、横移動を含むダンスにはそのまま不適合。独立した足接地IKではない。
- VRMAvatar.load はrotateVRM0、removeUnnecessaryVertices、combineSkeletons、combineMorphsを使用。AnimationMixerをnormalizedHumanBonesRootに束縛し、同名ノードへの誤束縛によるTポーズを避ける実装。play はreset/setEffectiveWeight/playとcrossFadeTo(next,fadeDuration,true)、同一actionは早期return。成功連打の同一振付再始動にはそのまま使えない。既定0.3秒は本ゲームの品質基準にしない。update はmixer→vrm.update、springBoneを約30Hzで別更新。外観変更（輪郭線無効化）を無断採用しない。READMEはシミュレータ動作報告、Quest実機未試験、VRMA未対応。
- 素材の実所在はmain.jsの https://cdn.jsdelivr.net/gh/xrblocks/proprietary-assets@main/avatars/Tpose.glb 、IdleListening.glb、Walking.glb。READMEはMesh2Motion CC0と説明するが配布リポジトリ名はproprietary-assets、個別権利・固定revision・実バイナリ未確認につき同梱保留。VRMサンプルはthree-vrm@3.5.1のVRM1_Constraint_Twist_Sample.vrmを指定。実取得なし。
- 別候補 https://github.com/nirholas/retarget はApache-2.0表記、three >=0.150、AnimationManager.crossfadeTo、rest pose補正を説明。https://github.com/YuBan834/vrma-lab は30fps変換・再読込検査・Apache-2.0表記、第三者素材は別権利。日本語併記の https://haruka-apps-games.itch.io/vrm-motion-studio は2026-11-20更新、動画からVRMAを出力するブラウザ試作、素材権利は利用者責任。これら3候補はWeb本文確認のみ、実コード・独立実験未取得。
- 正本2件・既存台帳取得、外部原典4件、Web検索3語、実素材・実動作試験0件。論文・Issue/PR本文・独立日本語実験未取得。次はMesh2Motion原典のCC0実ファイルと固定版、同名骨問題の再現入力、連打/MISS切替試験素材。採用保留、ゲーム制作なし。


## 2026-12-17｜Mesh2Motion固定版GLB実取得
- 原典 Mesh2Motion/mesh2motion-app commit 342da14956893dab0d2a4687588c2ce09f423e01。固定tree https://api.github.com/repos/Mesh2Motion/mesh2motion-app/git/trees/342da14956893dab0d2a4687588c2ce09f423e01?recursive=1 を取得。static/assets/human/animations/ に dance-arm-pump.glb (63360 bytes, ed063c2299786ff8e8cad89a1ea5de9b3a31fc18), dance-body-roll.glb (94392, bb6c3a6d0a45e13dd17e4e4543832b277a7c208e), dance-charleston.glb (63876, cebd6a68a16a53fca7654e33e54c06b13a7cd1ae), dance-reach-hip.glb (74376, b37c36137a0320c46aef1b0edd498e97188f5d96), dance-simple.glb (60148, 8ad06eb158315badf7582e1ab3d3a8b51bd003cd) の5振付候補。後者のみ実体取得、他4件はtreeメタデータ。
- 実取得 https://github.com/Mesh2Motion/mesh2motion-app/blob/342da14956893dab0d2a4687588c2ce09f423e01/static/assets/human/animations/dance-simple.glb をbase64復号しGLBヘッダとJSON解析。60148 bytes、magic glTF、version 2、宣言長60148、Dance_Simple 1クリップ、198 channels、66対象ノード、最大入力時刻1.208333373秒。pelvis、spine、clavicle、upperarm、lowerarm、head、左右thigh/calf/foot/ballのトラック存在を確認。動作量・接地・BPM・実描画は未検証。blob SHAはAPI値、独立ハッシュ実測なし。実体は今回のメモリ内取得のみ、GitHubにバイナリ保存せず固定取得元を記録。
- README.md blob 6cb0f5effe307e3e155f665aad863b21a455d3c9、package.json 15007920471f4cdc616fa8a0a0234ecc7aa20cb6、LICENSE-CC0.MD 94ad1fbd6db91a77e2890ebf92c868a1201308a6、LICENSE-MIT.MD 1edc9340f9ccfba33e466dac3eddc06269b96d35 をdefault branchから取得。素材CC0商用改変再配布可、コードMIT許諾文保持。個別由来の確認は残る。Node24推奨、three ^0.187.0、vite ^8.3.6、typescript ~6.0.3、vitest ^5.1.0。固定commitとの4文書の一致は未照合。
- 固定版 https://github.com/Mesh2Motion/mesh2motion-app/blob/342da14956893dab0d2a4687588c2ce09f423e01/src/retarget/human-retargeting/HumanClipRetargeter.ts blob b5533403bd8aa1ddbe72034a76e27e357c8d84d4 のretargetはrest状態のsource rigと分離したtarget rigを受け、root X補正、update(0.001)、既定30fpsでbake_animation_to_tracks、新AnimationClipを返す。VRM直接互換・足IK未検証。
- 反証 https://github.com/Mesh2Motion/mesh2motion-app/issues/159 本文取得、2026-11-11 open。Mixamo 67骨の名前対応が成功しても腕が背後に捻れるとのChromium/Safari報告。骨軸差は報告者の仮説、今回再現なし。https://mesh2motion.org/news の2026-03-04更新は変換中のデータ劣化修正を説明。独立実装 https://github.com/myteklab/mesh2motion は2026-06-01上流版からrest角補正を追加と記載。https://supavoxel.com/tools/animate-3d-model はVRoid対応・22骨・root motion非対応と自己報告、独立試験なし。日本語独立資料・論文未取得。
- STEP DRIVE適用候補: Dance_Simpleを待機拍動作の比較入力、Charleston等を成功振付候補とする。5候補は12振付確保を意味しない。次は残り4実体の取得、回転時系列と左右脚の動作量、VRM変換・接地試験。正本2件・台帳取得、Web検索3語、外部テキスト原典5件、Issue本文1件、tree取得、GLB実体1件・構造解析1件、実動作0件。採用保留、ゲーム制作なし。


## 2026-12-17｜Mesh2Motion残り4本の実取得・圧縮解析エラーの原因特定
- 既記録の固定commit 342da14956893dab0d2a4687588c2ce09f423e01 の dance-arm-pump / dance-body-roll / dance-charleston / dance-reach-hip.glb をbase64で再取得、空白除去して復号。順に63360/94392/63876/74376 bytes、各198 channels、入力accessor.maxによる宣言時間1.958333373/6.416666508/2.25/2.5秒。blob SHAは既記録のtree値と一致。全4件でGLB宣言長とBIN終端一致、各4圧縮viewの圧縮元範囲およびcount×strideと展開先長一致（16/16 view）。独立ハッシュ未計算、実体はメモリ内のみ。
- 前回DataView範囲外の再試験で3件はbuffer=1の展開先をBINのbuffer=0として読むと範囲外、Reach Hipは回転componentType=5122 normalized=trueをfloat32限定処理が拒否。全4件にEXT_meshopt_compression必須、回転は5122。素材破損の証拠ではなく解析側の圧縮未対応を特定。旧解析コードそのものは未取得のため旧エラーの完全な再現とは区別。
- 原典仕様 https://github.com/KhronosGroup/glTF/blob/main/extensions/2.0/Vendor/EXT_meshopt_compression/README.md はplaceholder bufferとQUATERNION/EXPONENTIAL filterを説明。https://registry.khronos.org/glTF/specs/2.0/glTF-2.0.html のaccessor規則と照合。既存デコーダ利用を優先し独自圧縮実装は行わない。
- 実ソース https://github.com/mrdoob/three.js/blob/r180/examples/jsm/loaders/GLTFLoader.js blob 38f8c14fb500631f01d39cd54c202eefddcf0987 を取得、decodeGltfBuffer呼出存在確認。https://github.com/zeux/meshoptimizer/blob/master/LICENSE.md blob 468827f4b86ef754465396a9e163db25af406626 はMIT、商用・改変・再配布は許諾文保持条件。https://github.com/zeux/meshoptimizer/blob/master/gltf/README.md はWebAssemblyデコーダとsetMeshoptDecoderを説明。masterのjs/meshopt_decoder.module.js取得は404。固定デコーダ版と実体は未取得。
- 独立実装 https://loaders.gl/docs/modules/scene/gltf/formats/gltf は圧縮元から展開先への復号とfilter適用を説明。https://assetsforthreejs.com/guides/fix-meshopt-decoder-errors-three-js/ はthree 0.186でのデコーダ未設定エラーとWASM CSP制約の報告。今回の実ブラウザ試験ではない。次はthree同梱デコーダの固定版を取得し、復号後のsigned normalized shortをfloatへ変換して左右脚の回転時系列を測定する。代替はloaders.gl。素材CC0の既記録は維持、個別由来・固定版権利照合は未完了。
- 正本2件・既存台帳取得、Web検索4語、外部テキスト原典2件、GLB実体4件、構造検査4/4、圧縮範囲16/16、実復号・実VRM・AI推論0件。日本語独立事例・論文・PR本文の新規取得なし。採用保留、ゲーム制作なし。

## 2026-12-17｜固定版MeshoptDecoder実取得と実行環境制約
- https://github.com/mrdoob/three.js/blob/r180/examples/jsm/libs/meshopt_decoder.module.js を実取得。blob a9bd05fe7b1ff20acf46fcc3031818119a851358、24848文字。ソース冒頭はmeshoptimizer 0.22、clang 18.1.2、MITと明記。固定版ライセンス https://github.com/zeux/meshoptimizer/blob/v0.22/LICENSE.md blob ef9f5919f276b66eaa15586ccfba96c3924f2416、MIT原文確認。商用・改変・再配布は著作権・許諾文保持条件。
- 実コードはWASM内蔵、ready初期化後decodeGltfBuffer(target,count,size,source,mode,filter)を呼ぶ。decodeGltfBufferAsyncも存在。今回のJS実行環境でtypeof WebAssembly=undefined。この環境では復号実行不可、4素材の実復号0件。ブラウザまたはNodeのWASM環境が必要。独自デコーダは制作しない。
- 新規比較仕様 https://github.com/KhronosGroup/glTF/blob/main/extensions/2.0/Khronos/KHR_meshopt_compression/README.md は量子化による精度差と回転の16bit正規化、時間精度を説明。既存素材のEXT形式をKHRへ変更する根拠にはしない。https://github.com/zeux/meshoptimizer/blob/master/gltf/stream.cpp のwriteKeyframeStreamは回転をsigned normalized 16bit、平行移動をfloat32として格納する実装。現行masterと0.22の同一性は未確認。Web本文確認のみ。
- STEP DRIVE適用: 既取得4本の圧縮viewを固定デコーダで展開し、accessorの正規化・stride・時刻を尊重して左右脚の回転量を測定する候補。正本2件・台帳取得、Web検索3語、外部原典実取得2種類、実復号・VRM試験0件。独立日本語事例・論文・PR本文未取得。次はWASM実行可能な環境で実復号、固定素材権利照合。採用保留、ゲーム制作なし。

## 2026-12-17｜固定素材版の権利照合と別実行環境の確認
- Mesh2Motion/mesh2motion-app の既記録commit 342da14956893dab0d2a4687588c2ce09f423e01 から LICENSE-CC0.MD、LICENSE-MIT.MD、package.json を実取得。blobは順に94ad1fbd6db91a77e2890ebf92c868a1201308a6、1edc9340f9ccfba33e466dac3eddc06269b96d35、15007920471f4cdc616fa8a0a0234ecc7aa20cb6。既記録default branch取得値と3/3一致。固定版の全3Dモデル・rig・animationにCC0、コードにMIT（許諾文保持）が適用される記載を確認。個別素材の第三者権利・由来は未確認。three ^0.187.0、vite ^8.3.6、typescript ~6.0.3。固定版の権利照合という前回残件を解消。
- 別のローカル環境で node -p により v22.16.0 / typeof WebAssembly=object を実測。固定デコーダをGitHub APIで再取得（既記録blob一致、24848文字）したが、ローカルへの直接取得 curl は (6) Could not resolve host: raw.githubusercontent.com。実復号0件。環境にWASMが存在することと素材復号成功は区別。
- 新規比較資料 https://gltf-transform.dev/modules/extensions/classes/EXTMeshoptCompression はアニメーション圧縮・GPU転送前復号を説明。https://api.playcanvas.com/engine/functions/meshoptInitialize.html はPlayCanvas 2.24.0 APIでデコーダ指定・worker数0のメインスレッド復号、KHR形式はmeshoptimizer 1.0以降が必要と記載。既取得EXT素材の代替ローダ候補であり採用未決定、実ソース・ライセンス未取得。https://gltf-transform.dev/modules/functions/functions/meshopt はencoder初期化とIO出力時圧縮を説明。Web本文確認のみ。次は既存ローカル同梱デコーダまたは正規のファイル転送経路で復号し回転量を測定する。
- 正本2件・台帳取得、検索3語、固定版原典3件＋デコーダ再取得1件、blob照合3/3、環境検査1件、実復号・VRM試験0件。日本語独立事例・論文・PR本文未取得。ゲーム制作なし。


## 2026-12-17｜WASM不要の原典参照デコーダによる実復号試験
- 新規原典 https://github.com/zeux/meshoptimizer/blob/v0.22/js/meshopt_decoder_reference.js blob c09cc9467740f53530a9397776fde794f280cacb。固定v0.22、Jasper St. Pierreによる教育用JavaScript参照実装。既存decodeGltfBufferを使用、WASM不要・外部依存なし。原典は性能未最適化のため本番利用非推奨。MIT原文再取得 blob ef9f5919f276b66eaa15586ccfba96c3924f2416、商用・改変・再配布は許諾文保持条件。実行時はES module exportのみ戻り値へ置換し、復号アルゴリズムは変更なし。
- 既記録固定commitの4素材をAPI base64取得、GLB JSON/BINを分離し圧縮viewを原典関数で展開。signed normalized shortを読み、正規化後の初回姿勢からの最大角度（度、符号同値を考慮）を測定。結果：[{"name":"arm-pump","sha":"ed063c2299786ff8e8cad89a1ea5de9b3a31fc18","bytes":63360,"views":4,"tracks":66,"maxNormError":0.000021758657054782304,"angles":{"pelvis":16.23,"upperarm_l":70.61,"upperarm_r":80.99,"head":15.28,"head_leaf":0,"thigh_l":17.79,"calf_l":10.43,"foot_l":13.95,"thigh_r":16.9,"calf_r":13.98,"foot_r":12.7}},{"name":"body-roll","sha":"bb6c3a6d0a45e13dd17e4e4543832b277a7c208e","bytes":94392,"views":4,"tracks":66,"maxNormError":0.0000249732302641803,"angles":{"pelvis":84.86,"upperarm_l":144.84,"upperarm_r":165.32,"head":25.35,"head_leaf":25.36,"thigh_l":96.3,"calf_l":91.89,"foot_l":48.64,"thigh_r":76.57,"calf_r":89.86,"foot_r":83.71}},{"name":"charleston","sha":"cebd6a68a16a53fca7654e33e54c06b13a7cd1ae","bytes":63876,"views":4,"tracks":66,"maxNormError":0.00002394780660441853,"angles":{"pelvis":39.57,"upperarm_l":108.14,"upperarm_r":98.44,"head":26.21,"head_leaf":23.75,"thigh_l":67.49,"calf_l":24.22,"foot_l":53.48,"thigh_r":54.75,"calf_r":37.89,"foot_r":33.16}},{"name":"reach-hip","sha":"b37c36137a0320c46aef1b0edd498e97188f5d96","bytes":74376,"views":4,"tracks":66,"maxNormError":0.00002351100002129236,"angles":{"pelvis":76.45,"upperarm_l":154.83,"upperarm_r":152.25,"head":44.1,"head_leaf":43.45,"thigh_l":84.29,"calf_l":55.41,"foot_l":73.06,"thigh_r":63.86,"calf_r":64.06,"foot_r":74.05}}]。
- 角度は局所回転であり接地・世界座標・支持脚・BPM・自然さの正解ではない。独立WASMデコーダとの数値一致、実VRM描画は未試験。原典参照実装は調査用のみ、製品採用保留。次は世界座標軌跡と接地推定、別デコーダ比較。日本語資料・独立論文・PRの新規取得なし。検索3語、正本2件・台帳取得、外部原典2件、素材取得試行4件。ゲーム制作なし。


## 2026-12-17 06時台｜足接地・足滑り評価の実コード比較
- 新規原典 https://github.com/nv-tlabs/kimodo/blob/main/kimodo/metrics/foot_skate.py blob 2e1b77c862beacbdd72265e855b2f77b6e8cbec2 を全文取得。FootSkateFromHeight はY-upのつま先高さでマスクし3次元速度を平均、FootSkateFromContacts は接地ラベルで足首・つま先速度を平均/最大化、FootSkateRatio は連続2フレームの高さ条件と速度条件で比率を計算。get_four_contacts はSOMA77の6点から4点へ削減。FootContactConsistency は推定ラベルと高さ速度ヒューリスティックの一致であり独立正解ではない。接地ゼロ時は分母epsilonで0となり得るため接地なしを良好と判定しない。既定0.05m/0.2m/s等は本ゲーム閾値に採用しない。
- 同repo LICENSE blob e048a61796b130714fac0dffe9a3c2a1faf9521d と pyproject.toml blob 998fd72f52b5b1cdd88b875aaa21f3f9f4d8677f を実取得。Kimodo 1.0.0、Apache-2.0（商用改変再配布可、ライセンス・変更通知・該当NOTICE保持等）、Python宣言>=3.8、numpy>=1.23、scipy>=1.10、transformers==5.1.0、実評価コードはtorch依存。実環境互換、torch固定版、重み権利、推論は未確認。ブラウザ直接実行ではなく工程03のオフライン比較候補。commit未確定、取得blobで識別。
- 新規比較 https://github.com/nv-tlabs/ardy/blob/main/ardy/motion_rep/feet.py blob 2765eb170c661de7293813ee26edfab4f238301b 全文取得。Apache-2.0 SPDX、torch、foot_detect_from_pos_and_vel は世界座標と秒当たり速度から左右踵/つま先4点を推定。Kimodoと同系統のため独立正解として数えない。リポジトリ全体の権利・版未確認。
- 新規原典 https://github.com/KhronosGroup/Vulkan-Tutorial/blob/main/en/Advanced_glTF/Procedural_Animation_IK/04_foot_placement.adoc blob 3a09f383e251b0c3746601281448a618189f15b8 全文取得。C++/GLM/Jolt想定のupdate_foot_targets、apply_foot_ik、plant weightによる接地時のみ補正する設計例。遊脚を強制接地すると動作を壊すと説明。例示コードのapply_foot_ik自体にはweight適用がなく後段のblend例を別途組み合わせる必要がある。ブラウザ直接流用不可、権利原文未取得、採用保留。
- 独立研究 https://doi.org/10.1111/cgf.14635 (2023-03-20) は圧力インソールによる接地ラベルと高さ速度推定の弱点を報告。既収集UnderPressureの再掲ではなく今回の評価コードの反証として参照。別比較 https://github.com/MPI-Lab/ViHOI/blob/main/evaluation_metrics.py は最低頂点のフレーム間移動を評価する別定義、https://victors-67.github.io/pybvh/api/analysis/ は接地区間内水平変位を骨格スケールで正規化する別定義。いずれもWeb本文のみ、版・権利・実行未確認。
- 今回正本2件・既存台帳取得、検索3語、外部原典5件（コード2、文書3）、実モーション再取得0、実行試験0。前回の局所回転から世界座標軌跡への実測は未実施。次は既取得GLBのTRS・親階層と時刻補間を既存ローダで評価し、踵/つま先軌跡を取得。独立支持脚ラベルなし、日本語独立事例・PR本文未取得。ゲーム制作なし。


## 2026-12-17 07時台｜映像による独立系統の接地推定候補 ContactVision
- 原典論文 https://doi.org/10.1111/cgf.70334 (2026-03-24公開) は映像から踵・つま先の接地を推定し圧力マットと比較した歩行研究。ダンスへの一般化は未確認。推定ラベルは独立した物理計測正解ではない。
- https://github.com/DaeeYong/ContactVision/blob/main/README.md blob 626f65fe5d9808b1b422eca3d0e2ffbd7b2f71d5 と LICENSE blob eac015d1da336fd81027d800c07369d8f7cf08df を全文取得。MITコードは商用・改変・再配布可（許諾文保持）。重み・サンプル映像・OpenPoseの別権利は未確認。READMEの試験環境はPython 3.10.13、torch 2.5.1、numpy 1.26.4、OpenCV 4.11.0、colorama 0.4.6。requirements.txt取得は404。commit未確定、blob識別。
- 実コード https://github.com/DaeeYong/ContactVision/blob/main/scripts/inference.py blob fd4dd662f4769d6136135cb2f947b88baa226d52 は infer_full_sequence で128フレーム単位、末尾ゼロ埋め、sigmoid>0.5、4接地ラベル出力。load_model は weights_only=True、checkpointのhyperparams/model_stateを使用。CLI --model_pathを宣言するがmainはMODEL_PTH固定で呼ぶ不整合を静的確認。https://github.com/DaeeYong/ContactVision/blob/main/src/model.py blob 87a50fab867a1107879bb3eb3137181a57bc84e3 は39入力特徴、TransformerEncoder、4出力、因果マスクなし。オンライン即時推論の根拠なし。
- https://github.com/DaeeYong/ContactVision/blob/main/scripts/preprocess.py blob 3264b1b4e3bfbf7de2c425d7c45950b4f00a0fca はBODY_25から13点を選択、骨盤相対座標化、短い欠損補間。最初の人物を選択し長い欠損や全欠損のNaNが残り得る。推論側に有限値検査なし。静的確認のみ、再現試験なし。重み所在 checkpoints/best_model.pth、サンプル data/sample/openpose/4 と data/sample/video/4.mp4 はREADME記載のみ、実体・容量・権利未取得。
- 比較資料 https://ics.media/tutorial-three/position_world/ は日本語の入れ子Group世界座標取得実例、https://threejs.org/docs/pages/Object3D.html はgetWorldPosition等のAPI、https://www.threejslab.com/locomotion-phase.html はAnimationMixer.setTimeと足高さ・水平速度の接地推定例（ページ上でstudy unavailable表示、実動作未確認）。いずれもWeb本文確認。世界座標推定と映像推定の比較候補。https://onlinelibrary.wiley.com/doi/10.1111/cgf.70405 Step2Motion はダンスを含む圧力インソール・モーション対データを報告、実体・権利未確認。次の独立計測候補。
- STEP DRIVE適用は工程03のオフライン比較候補でありゲーム内AIダンス生成ではない。正本2件・台帳取得、Web検索3語、外部原典5件、404 1件、重み・モーション実体取得0、実行試験0。世界座標実測は今回未実施。次はStep2Motionデータの権利・実体と既取得GLBの世界座標計測。採用保留、ゲーム制作なし。


## 2026-12-17 08時台｜Step2Motionの権利分離と独立足圧データ代替
- Eurographics 2026 論文 DOI 10.1111/cgf.70405 のデータ節と公式登録条件 https://gvv-assets.mpi-inf.mpg.de/step2motion/?page_id=12 を確認。登録は所属機関メール・研究目的等を要求し、配布されるコード・モデル・データは非商用学術用途限定、再配布・商用利用禁止。登録・取得は行わない。公開GitHubのMITコードと登録制資産の権利を混同しない。
- 公開原典 https://github.com/JLPM22/Step2Motion の README.md (blob 2accb41afca7701e54fe86d0aa8430d8d9b94fc3)、LICENSE (ab38253efb1773c7777efc939567119cd77dfe0a)、requirements.txt (dcb8d13cb9e58fd02d0245edfa06b43db969e9f6)、src/process_step2motion.py (c2d607d56fd959fb679ae7d49cd99984357babb0) を全文取得。2026年MIT著作権表示、公開コードは許諾文保持で商用改変再配布可。commit未確定、blob識別。Python 3.9+、PyTorch別途導入、upc-pymotion==0.2.3、pandas==2.3.3、matplotlib==3.9.4。ブラウザ直接実行未確認。READMEのdata/dancing/dance_test.pt、models/dancing/ は所在記述のみ、実体・権利未確認。
- process_pose_file は既存pymotion BVHとfkを使用、非Xsens入力を0.001倍し骨格再配置。sync_insole_to_pose は時刻差から足圧開始位置を切り詰める。既定足圧100Hz、姿勢25Hz、出力30Hz。静的検査でval_filesとtest_filesが同一、単一ファイルではtrainも同一。basenameだけでファイルをまとめるため別フォルダ同名clipが衝突し得る。欠損足圧を0に置換するため真の無荷重との区別が必要。再現試験なし。独立評価の分割や接地正解をそのまま採用しない。
- 独立代替 https://zenodo.org/records/22936249 （2026-09-24作成・更新、DOI 10.5281/zenodo.22936249）は別研究グループの同期足圧/IMU/OptiTrack歩行データ。CC BY 4.0、帰属・変更表示等の条件で商用・再配布可能。InsolesOpitrackDataset_v2.zip 87.5MB、公開MD5 e2e6d294f585ff050d137f68b7aa39c3。実体未取得・ハッシュ未実測・ダンス収録未確認。歩行の独立比較候補でありダンス正解の代替確定ではない。旧版 DOI 10.5281/zenodo.20156243 と混同しない。センサー提供元 https://moticon.com/publications/step2motion-locomotion-reconstruction-from-pressure-sensing-insoles は16センサーとIMUを説明するが独立再現ではない。
- 正本2件・既存台帳取得、検索3語、公開原典4件取得、データ/重み実体0、実行試験0。日本語独立事例・PR本文なし。世界座標実測未実施。次はCC BY代替データの内部構造・取得検証とダンス対応の別候補、既取得GLB世界座標計測。ゲーム制作なし、採用保留。

## 2026-12-17 09時台｜AddBiomechanics：独立床反力データと読込実装
- 新規原典 https://github.com/keenon/AddBiomechanics/blob/main/static/download_data.html blob dcac5786cf7d372ddab9ad0ae93938a82ef95a63 を全文取得。データ1.0はCC BY 4.0（帰属・変更表示等を条件に商用改変再配布可）、実測床反力と処理済み骨格・関節時系列を提供。https://doi.org/10.1007/978-3-031-73223-2_27 の研究（2024年、273人、70時間超）と照合。配布先 https://addbiomechanics.org/download_data.html のcoreと未手動検査の集約版を区別。各配布LICENSE.txtの原著者帰属が必要。ダンス収録・個別資産権利・実体未確認。サイトrepoのLICENSE取得は404、サイトコード権利は未確認。
- 実読込コード https://github.com/keenon/InferBiomechanics/blob/main/src/data/AddBiomechanicsDataset.py blob c1764b4d591220065c0217bc39d2c65b43efc104、README.md blob 9e1adfab9829e1a8bb69938a2254610d5bda90c6、LICENSE blob 2f4a7b03228f116438215cd393780845852b5e05、requirements.txt blob 0f278bc864ec5b10c4cf8013c93a46bfb5e7d25f を取得。MIT（2023 Stanford University and Authors、許諾文保持で商用改変再配布可）。commit未確定、blob識別。nimblephysics~=0.10.20、torch~=2.1.0、numpy~=1.26.0、wandb~=0.15.12、matplotlib~=3.8.0、seaborn~=0.13.0、scipy~=1.11.3。Pythonローカル向け、ブラウザ直接実行未確認。外部ログ登録や学習は実施しない。
- AddBiomechanicsDataset.__init__ はSubjectOnDiskでb3dを開きgetMissingGRFで欠損床反力の窓を除外。__getitem__ はreadFramesで処理passを読み、関節位置・速度・加速度、root相対接触力・圧力中心・トルクを取得。接触力とトルクは体重ではなく質量kgで除算する。接触body一覧は最初のsubject由来、存在しないbodyはゼロのままなので真の無荷重と区別が必要。includeSensorData=Falseのため生センサー直接比較ではない。静的確認のみ。工程03の独立床反力比較候補であり、ダンスの滑走意図や踵/つま先の個別接地正解ではない。API資料 https://nimblephysics.org/docs/working-with-addbiomechanics-data.html はb3dとOpenSim形式を説明。
- 独立候補 https://doi.org/10.13026/46hn-6b25 PhysioNet OLST v1.0 (2026-01-25) は32人1241試行、左右各床反力板1200Hz・光学骨格100Hz、離地・安定開始/終了・着地イベントを同期記録。片脚支持の比較候補、ダンスではない。個別ライセンス・実ファイル未取得。別候補 https://doi.org/10.15125/BATH-01258 BioCV (2024) は歩行・走行・跳躍・ホップの同期床反力と骨格、アクセス申請と再配布制約があり保留。論文 https://www.nature.com/articles/s41597-024-04077-3 (2024-11-28) と配布条件を照合。独立研究 https://pmc.ncbi.nlm.nih.gov/articles/PMC12477944/ は2025年のダンスを含む光学120Hz・映像60Hz比較データ、床反力・権利未確認。
- 正本2件・台帳取得、検索5語、外部原典5ファイル取得（読込コード1、文書4）、404 1件、データ/重み実体0、実行試験0。日本語独立事例・PR本文未取得。前回Zenodo ZIP取得・GLB世界座標実測は未実施。次はOLST個別権利と小規模試料の取得、GLB世界座標実測。ゲーム制作なし、採用保留。


## 2026-12-17 10時台｜実ファイル引渡しと上流fixture局所試験
既収集の固定v0.22を優先し、未保存だった原典4ファイルを改変せずmainへ保存、原典blobと再取得blob・全文一致を確認。MIT許諾文を同梱。参照版は依存なし、WASM版はWebAssembly必須。上流テストはNode assertを使用。用途はGLB圧縮モーション読込の比較であり製品採用未決定。
- `research/coordination/source-collection/phase01-B/sources/meshoptimizer-v0.22/LICENSE.md` — https://github.com/zeux/meshoptimizer/blob/v0.22/LICENSE.md ; blob ef9f5919f276b66eaa15586ccfba96c3924f2416; 1079 UTF-16 code units (byte size not measured).
- `research/coordination/source-collection/phase01-B/sources/meshoptimizer-v0.22/js/meshopt_decoder_reference.js` — https://github.com/zeux/meshoptimizer/blob/v0.22/js/meshopt_decoder_reference.js ; blob c09cc9467740f53530a9397776fde794f280cacb; 9379 UTF-16 code units (byte size not measured).
- `research/coordination/source-collection/phase01-B/sources/meshoptimizer-v0.22/js/meshopt_decoder.test.js` — https://github.com/zeux/meshoptimizer/blob/v0.22/js/meshopt_decoder.test.js ; blob 87658b45ed7df6153bb17dc165b0aec85459ff7b; 10915 UTF-16 code units (byte size not measured).
- `research/coordination/source-collection/phase01-B/sources/meshoptimizer-v0.22/js/meshopt_decoder.js` — https://github.com/zeux/meshoptimizer/blob/v0.22/js/meshopt_decoder.js ; blob f8318d979dd01d1d31aeac04771e50769d67c7d5; 25234 UTF-16 code units (byte size not measured).
- 証拠 `research/coordination/source-collection/phase01-B/evidence/meshoptimizer-v0.22-reference-tests.json` blob 65b90c3a22b27104d1c58398bfd701e98981821b、commit 1bebac67b823025a44e124d1bd8d67619ae810f8。保存後全文一致。上流の同期fixture 14件を参照版に対して実行、12成功、2失敗（decodeIndexBuffer16/32: Assertion failed）、非同期1件未実施。実行時のみexportアダプタとバイト比較assertを使用、保存原典は無改変。WASM未対応環境のためWASM版の上流テスト未実施。失敗原因未確定、参照版を汎用ローダとして採用しない。
- Web比較: https://sources.debian.org/src/meshoptimizer/0.22%2Bdfsg-1/README.md/ は固定版の復号・量子化の区別を確認。https://github.com/KhronosGroup/glTF/blob/main/extensions/2.0/Vendor/EXT_meshopt_compression/README.md は展開後filterとaccessorの関係を確認。検索3語、日本語独立事例・論文・PR本文の新規取得なし。正本2件取得、担当ディレクトリ初回404、原典4件と証拠1件を保存。素材・AI重み新規保存0。次はCC0モーション実体のバイナリ保存手段、世界座標、WASM比較、VRM表示と状態遷移。ゲーム本体・正本変更なし。


## 2026-12-17 15時台｜Three.js r180 保存中断からの復旧
正本2件・台帳取得。sources/three-r180/ のLICENSE、package.json、src/animation/AnimationAction.js、src/animation/AnimationMixer.js、test/unit/src/animation/AnimationAction.tests.js の既存5件を個別取得確認、再保存なし。欠落していた test/unit/src/animation/AnimationMixer.tests.js は404確認後、https://github.com/mrdoob/three.js/blob/r180/test/unit/src/animation/AnimationMixer.tests.js の原典全文を取得し research/coordination/source-collection/phase01-B/sources/three-r180/test/unit/src/animation/AnimationMixer.tests.js に無改変保存、再取得全文一致。blob 09bb04d5de1d6804af223a998629ee54f69011a6、commit 28faf338f9c6436f84f70b19782d837215020df4。MIT候補、既存LICENSE同梱。今回LICENSE本文再確認・原典commit・容量・既存5件の原典再照合は未実施。Web検索3語、https://threejs.org/manual/pages/animation-system.html と https://threejs.org/docs/pages/AnimationMixer を確認。clipActionは同一clip/rootでactionを再利用するためMISS後の状態初期化を検証する必要がある。モデル差替時はstop後uncacheRootする候補。上流テストにはThree.js本体とテストランナーが必要。実行0件、素材・重み0件、日本語独立事例・論文新規確認なし。次は固定版依存と試験実行、足接地と遷移の比較。ゲーム制作なし。


## 2026-12-17 18時台｜振付切替の上流実例を実保存
- Three.js r180 `examples/webgl_animation_skinning_morph.html` 原典 https://github.com/mrdoob/three.js/blob/r180/examples/webgl_animation_skinning_morph.html を全文取得、担当専有 `research/coordination/source-collection/phase01-B/sources/three-r180/examples/webgl_animation_skinning_morph.html` に無改変保存。原典・保存後blob一致 33e79413a1b5ad4d4287ec6d18ff39c780bd2629、保存commit c46afbe2e908ccdf4a95502ea3c1fcb045863a68、6277 UTF-16 code units（バイト未測定）。既存LICENSE原文を再取得しMIT許諾文・著作権表示保持条件を確認。モデル素材の権利は別途確認、今回は同梱しない。
- fadeToAction は旧actionをfadeOutし、新actionをresetしてfadeIn/playする。LoopOnceとclampWhenFinishedを用いる単発動作と基底状態への復帰の実例。依存はthree、GLTFLoader、Stats、GUI、モデル素材。ブラウザ向け例でありMISS時の接地保持や連打中断は未実証。固定tag r180、原典commit未確認。日本語独立実例 https://note.com/churin1116/n/naef28c9704d1 と https://elosove.com/?p=1005 はreset/fadeInおよびVMD切替の実践例。公式 https://threejs.org/docs/pages/AnimationMixer と照合。検索2語、論文・PR新規取得なし。
- 正本2件・台帳取得、既存three.core.jsは404、代替として上流切替実例1件を取得・保存・再取得照合。局所試験0、素材・重み0。次は実行依存、上流例のモデル権利、MISS連続中断と支持足の独立試験。ゲーム本体・正本変更なし。


## 2026-12-17 20時台｜Three.js r180 実行依存の不足解消
- research/coordination/source-collection/phase01-B/sources/three-r180/build/three.core.js を404確認後、原典 https://github.com/mrdoob/three.js/blob/r180/build/three.core.js から全文取得し無改変保存。原典・main再取得blob一致 7dcd0fbcbc04b8d9a20ecb96c1ce344cb55150d5、UTF-8 1403455 bytes、保存commit f439b5d26cd00a80aef03a3009bd280c8670e7a6。固定tag r180、原典commit未確認。MIT SPDXおよび既存LICENSE blob cf781430404b0ae0ba7d8dea3457a3515dd7c9b9 確認。ES module、アニメーションコアの局所試験候補。ブラウザ描画には別途レンダラ等が必要。
- 代替CommonJS原典 build/three.cjs blob ca4833532c363b72477b2e8a6f47cc0e2fc7b09a 取得確認、保存なし。Web検索2語、公式 https://threejs.org/docs/pages/AnimationMixer と https://threejs.org/manual/pages/game.html および第三者 https://www.zachsimms.com/typescript/three-js/fundamentals/ を比較。同一版を使用する必要。正本2件取得。局所試験0、素材・重み0。次はコア実行と中断・再開の試験、VRM、接地、モーション実体。ゲーム本体・正本変更なし。


## 2026-12-17 23時台｜Three.js r180 中断・復帰局所試験
- 既存 core blob 7dcd0fbcbc04b8d9a20ecb96c1ce344cb55150d5 をGitHubから直接取得しV8で実行。外部DNS不要。ES exportを実行時のみ変換、AbortController未定義を最小スタブで補完（描画・通信未検証）。revision 180。試験入力・独立期待値・実出力は `research/coordination/source-collection/phase01-B/evidence/three-r180-interruption-20261217.json`、blob 43b150ebe4de70eaeaf7a9adbe7f8391bb3206d4、commit 4dc35ad486507bd17e6280f4717968555de136f3、再取得全文一致 true。
- 6件実行、6成功、0失敗。単一座標の合成fixtureであり全身・接地・VRM・実ゲーム未検証。新規上流ソース・素材・重み0。Issue https://github.com/mrdoob/three.js/issues/35855 (2026-12-06) のsetTimeループ残留、https://github.com/mrdoob/three.js/issues/11147 のwarp再生速度残留を追加確認。後者はr185修正扱い、r180の再現は未実施。次はwarpと連続中断、VRM、素材、AI重み、独立接地データ。正本・本体変更なし。


## 2026-12-18｜r180 warp・連続中断の局所再現
- 正本2件、既存台帳、前回証拠、既存coreを取得。Web検索2語、Issue #11147 と AnimationAction API を照合。https://github.com/mrdoob/three.js/issues/11147
- 証拠 `research/coordination/source-collection/phase01-B/evidence/three-r180-warp-reversal-20261218.json` blob de375e31466c4affe22aa03d38c8f19e57613870 commit 0e9e3a1ae03e8d0d903a29d5daa5d0ab93cffaec、再取得一致 true。実測 [{"name":"warp reset restores original speed","actual":0.5,"expected":1,"pass":false},{"name":"explicit speed restoration","actual":1,"expected":1,"pass":true},{"name":"first fade quarter","actual":7.5,"expected":7.5,"pass":true},{"name":"reversal continuity","actual":0,"expected":7.5,"pass":false}]。合成単一座標、V8、exportアダプタとAbortControllerスタブ。上流無改変。期待値は速度1と中断直前の座標連続性。ゲーム採用・全身・接地・VRM未検証。新規上流ソース・素材・重み0。次は連続中断の既存対策実装と全身素材・独立接地データ。


## 2026-12-18｜追加不足項目の手動収集
- three-vrm v3.4.2 MIT、springbone peer three>=0.137。VRMSpringBoneJoint/Manager、設定、衝突グループ、行列逆変換キャッシュと関連関数の原典。https://pixiv.github.io/three-vrm/docs/classes/three-vrm-springbone.VRMSpringBoneJoint.html を照合。行列補助関数は既取得Three.js r180の実Matrix4で局所試験、VRM全身レンダリング・衝突・髪/衣装描画・揺れ検査は未実施。Collider実装・実モデル・全身モーション・AI重み・独立支持脚、連続中断FAIL対策が残件。
- 原典実ファイルと許諾/依存の新規保存11件、main再取得一致を確認。
  - `research/coordination/source-collection/phase01-B/sources/three-vrm-3.4.2-springbone/LICENSE` blob 22ac028717596cee5fc705bb3158864f1317afe8、原典 https://github.com/pixiv/three-vrm/blob/v3.4.2/LICENSE
  - `research/coordination/source-collection/phase01-B/sources/three-vrm-3.4.2-springbone/packages/three-vrm-springbone/src/VRMSpringBoneJoint.ts` blob be274d0b082d722c6a3a748092df86a833532f49、原典 https://github.com/pixiv/three-vrm/blob/v3.4.2/packages/three-vrm-springbone/src/VRMSpringBoneJoint.ts
  - `research/coordination/source-collection/phase01-B/sources/three-vrm-3.4.2-springbone/packages/three-vrm-springbone/src/VRMSpringBoneJointSettings.ts` blob d326e89500c71244a62b640b4c67ac7a284a9b13、原典 https://github.com/pixiv/three-vrm/blob/v3.4.2/packages/three-vrm-springbone/src/VRMSpringBoneJointSettings.ts
  - `research/coordination/source-collection/phase01-B/sources/three-vrm-3.4.2-springbone/packages/three-vrm-springbone/package.json` blob fd67277eaa9e21b1b87cdb425acac0f682c163bc、原典 https://github.com/pixiv/three-vrm/blob/v3.4.2/packages/three-vrm-springbone/package.json
  - `research/coordination/source-collection/phase01-B/sources/three-vrm-3.4.2-springbone/packages/three-vrm-springbone/src/utils/Matrix4InverseCache.ts` blob 5e444bc5af3fcd25f04f110effe2733cbd01e858、原典 https://github.com/pixiv/three-vrm/blob/v3.4.2/packages/three-vrm-springbone/src/utils/Matrix4InverseCache.ts
  - `research/coordination/source-collection/phase01-B/sources/three-vrm-3.4.2-springbone/packages/three-vrm-springbone/src/VRMSpringBoneColliderGroup.ts` blob 270f3a866f577014e0ecae064c0b22a222c991ed、原典 https://github.com/pixiv/three-vrm/blob/v3.4.2/packages/three-vrm-springbone/src/VRMSpringBoneColliderGroup.ts
  - `research/coordination/source-collection/phase01-B/sources/three-vrm-3.4.2-springbone/packages/three-vrm-springbone/src/VRMSpringBoneManager.ts` blob 2c0c76058fee0d067238197943e47713b5458bd7、原典 https://github.com/pixiv/three-vrm/blob/v3.4.2/packages/three-vrm-springbone/src/VRMSpringBoneManager.ts
  - `research/coordination/source-collection/phase01-B/sources/three-vrm-3.4.2-springbone/packages/three-vrm-springbone/src/utils/mat4InvertCompat.ts` blob a68f5b2621d5dc2e9d985657c37c1cceabf2d4ff、原典 https://github.com/pixiv/three-vrm/blob/v3.4.2/packages/three-vrm-springbone/src/utils/mat4InvertCompat.ts
  - `research/coordination/source-collection/phase01-B/sources/three-vrm-3.4.2-springbone/packages/three-vrm-springbone/src/utils/traverseAncestorsFromRoot.ts` blob c95b6447e901ccffefcf34d0419d6bd7e9a638ac、原典 https://github.com/pixiv/three-vrm/blob/v3.4.2/packages/three-vrm-springbone/src/utils/traverseAncestorsFromRoot.ts
  - `research/coordination/source-collection/phase01-B/sources/three-vrm-3.4.2-springbone/packages/three-vrm-springbone/src/utils/traverseChildrenUntilConditionMet.ts` blob 6b347e1f328638e251efc583ee6acbf7739eea51、原典 https://github.com/pixiv/three-vrm/blob/v3.4.2/packages/three-vrm-springbone/src/utils/traverseChildrenUntilConditionMet.ts
  - `research/coordination/source-collection/phase01-B/sources/three-vrm-3.4.2-springbone/packages/three-vrm-springbone/src/utils/lowestCommonAncestor.ts` blob 600cf5d4f3ddcedeea62d479ef2c9ea19b535021、原典 https://github.com/pixiv/three-vrm/blob/v3.4.2/packages/three-vrm-springbone/src/utils/lowestCommonAncestor.ts
- 局所試験 1/1。証拠 `research/coordination/source-collection/phase01-B/evidence/20261218-extra-source-manual.json` blob 292a8db00bb1e07de8a8eb5b72d01071303ce8c5、commit ec51c77a2e250eb09b66455248429581ef778ba4、再取得一致 true。ゲーム本体・正本変更なし。工程01未完了。


## 2026-12-18 03時台｜CC0 VRMA実素材取得
- 原典 ekza-space/ekza-studio 固定commit b7e3e92f25d2656caace50c0869aeef0d562dbf3、apps/web/public/library/animations/。Quaternius Universal Animation Library由来、CC0 1.0、RigifyからVRM humanoidへ変換済み。原典 https://github.com/ekza-space/ekza-studio/blob/b7e3e92f25d2656caace50c0869aeef0d562dbf3/apps/web/public/library/animations/LICENSE.md を同梱しblob一致 43c49c49122bd55eacbb710b4964b658e620c2e8、commit 4fad473b7b351cb0a819a99b60c963e5c4b1ea5e。
- research/coordination/source-collection/phase01-B/assets/ekza-ual/dance.vrma : 29216 bytes, blob 80432fb9357bcd8c8c5f5210469b3d0d425d3724, 原典 https://github.com/ekza-space/ekza-studio/blob/b7e3e92f25d2656caace50c0869aeef0d562dbf3/apps/web/public/library/animations/dance.vrma 。
- research/coordination/source-collection/phase01-B/assets/ekza-ual/idle.vrma : 76084 bytes, blob 1ccb494b0fbe8880fcd5e200108f45856f2c42be, 原典 https://github.com/ekza-space/ekza-studio/blob/b7e3e92f25d2656caace50c0869aeef0d562dbf3/apps/web/public/library/animations/idle.vrma 。
- 両バイナリ無改変保存commit 03a945cd74688cf351456c54c64fbd457bf4189d、main再取得blob一致2/2。Base64復号後GLB magic=0x46546c67、ヘッダ長と実バイト長一致、JSONにVRMC_vrm_animationとanimation存在を各4項目確認、8/8成功。各52 humanoid bone mapping。これは構造試験のみ、実モデル再生・拍・接地・BPM・動作品質は未検証。VRMA対応loader/retargetが必要。SHA256は未実測。ダンス1件、通常待機1件、12振付×3BPMは未充足。AI重み・実VRM未取得。検索2語、公式VRM sampleと第三者fixtureを比較。正本・本体変更なし。


## 2026-12-18 09時台｜Polybot A/T pose fixture
- research/coordination/source-collection/phase01-B/fixtures/polybot-truth.json: 原典 https://github.com/ekza-space/ekza-studio/blob/b7e3e92f25d2656caace50c0869aeef0d562dbf3/fixtures/models/polybot-truth.json 、blob 321fa895fc39a0dec77b44c2caf04665d40e483b、45610文字、CC0 1.0、Polygonal Mind由来、権利資料 assets/ekza-models/LICENSES.md。原典blob一致。原典記載SHA256 13f9410c9622db7ae811ca23a1bf23819fc8a432f146f1c869432b3f1a5bec48（実測未実施）。JSON、m、+Z、1184点、1722頂点対応、55関節ラベル、A/Tポーズ各31 humanoid関節。骨格差・初期姿勢の比較用、接地の独立正解ではない。
- research/coordination/source-collection/phase01-B/evidence/polybot-truth-20261218.json: blob 03738b2b9df8a59c6d0e1658d14715007274a7fe、commit 8c90fc807f1ae8e90ad0d4c53d85ea9a12c51bf6。main再取得済み、構造試験4/4成功。実VRM再生・リターゲット・接地未検証。初回保存直後の取得404は再取得で解消。Seed-san、AI重み、12振付、反転中断対策は未完。


## 2026-12-18｜Godot Windows VRM対応・VRMA未実装の固定ソース検証
- 最新正本 ROADMAP.md blob a5b51b9bf3451a931edee83c9e7b8c2da57763bc と GAME_REQUIREMENTS.md を取得確認。既存台帳 blob 73a8cb5070d67bfdad6bf0724891e51a302022d3 から、未蓄積の Windows PC 向け Godot-VRM 固定実装を優先。旧danceは使用せず。
- 原典 V-Sekai/godot-vrm 固定commit e15199f980064028bfa4fbee5e70dddb82dd55c3（commit API committer date 2026-07-08T17:19:01Z）。MIT LICENSE にも「sample .vrm は別ライセンス」と明記。Godot 4.0+向け、VRM 0.x 読込時にVRM1相当の骨格名へ変換、VRM1読込、MToon、表情アニメーション、springBoneがREADMEに記載。商用・再配布はMIT許諾文保持の範囲、サンプルモデルの権利は別途確認。
- 原典4件を無改変で保存しmainから再取得、全4件で全文一致・原典blob一致。すべて `research/coordination/source-collection/phase01-B/sources/godot-vrm-e15199f98006/` 以下。
  1. `LICENSE` blob cb069513d91663ea991745a1f7df52a0317d3229、commit a4b33826f3641bbc302b8a9253528847850fbaa5。原典 https://github.com/V-Sekai/godot-vrm/blob/e15199f980064028bfa4fbee5e70dddb82dd55c3/LICENSE
  2. `addons/vrm/README.md` blob ba8efdb4bec7e9dd631190705d1f69d4f624a3f2、commit 3532a3bc1f71fd56cebc0b17c89615bd6282600d。原典 https://github.com/V-Sekai/godot-vrm/blob/e15199f980064028bfa4fbee5e70dddb82dd55c3/addons/vrm/README.md
  3. `addons/vrm/1.0/VRMC_vrm_animation.gd` blob c730cb01a14695a1abf080136a7cb789bf0b9169、commit 8ebd9214d0883f1481c2daa2030b59e7960f38c8。原典 https://github.com/V-Sekai/godot-vrm/blob/e15199f980064028bfa4fbee5e70dddb82dd55c3/addons/vrm/1.0/VRMC_vrm_animation.gd
  4. `addons/vrm/1.0/VRMC_vrm.gd` blob 868caa9b92c5364ad529c620655d78852a3b69cb、commit 30a37d76edb9fa92c32ca699db925af83c294d7a。原典 https://github.com/V-Sekai/godot-vrm/blob/e15199f980064028bfa4fbee5e70dddb82dd55c3/addons/vrm/1.0/VRMC_vrm.gd
- 局所静的試験: (1) READMEのVRM0/VRM1対応明記 PASS、(2) `VRMC_vrm.gd` の `_import_preflight` / `_import_post` 関数確認 PASS、(3) VRMA実装確認 FAIL（`VRMC_vrm_animation.gd` は `@tool\nextends GLTFDocumentExtension\n\npass` のみ）。VRMAは未実装として扱い、既存のCC0 dance.vrma/idle.vrmaをGodotで読めると断言しない。上流READMEは VRMC_node_constraint とretarget併用に既知の不具合、およびspringbone最適化未完を明記。
- 反証と独立補足: https://github.com/V-Sekai/godot-vrm/issues/142 はVRMA未実装、https://github.com/V-Sekai/godot-vrm/issues/143 はVRM1 springBone stiffness読込キー問題、 https://github.com/AzPepoze/godot-vrm は保守継続forkだが固定版・実コード・ライセンス比較未了。 https://github.com/vrm-c/UniVRM はUnityの別候補。 https://github.com/Stanford-TML/EDGE は音楽入力のAIモーション候補でWindows公式未対応、重み本体未取得。いずれも採用確定ではない。
- 今回の取得: 正本2件＋台帳、上流固定テキスト原典4件、実ファイル新規保存4件、保存後照合4/4。静的試験3件（PASS 2、FAIL 1）。Windows実機・VRM0/1表示・VRMA再生・AI推論・実重み取得は0件、未検証。ゲーム本体・正本・自動実行設定は変更なし。
- 次の具体的不足: (a) Godot VRMA読込の実装済み代替（独立addons/vrmaまたはUniVRM）を固定commit/権利と実VRMAで調査、(b) 正規VRM0.x/1.0モデルの権利確定と取得、(c) EDGEのWindows依存と実重み取得、曲別の生成結果、(d) Foot IK・支持脚独立正解、(e) 高負荷モデルのWindows実動作。工程01を継続、02へ移行禁止。


## 2026-12-18 UniVRM v0.131.4 保存照合・静的検査
原典 https://github.com/vrm-c/UniVRM/tree/v0.131.4 （MIT、LICENSE同梱）。保存先 research/coordination/source-collection/phase01-B/sources/univrm-v0.131.4/ 。
- LICENSE.txt | blob f0e7895df8f8107b6e17b44d3b86bb9aefb55666 | 1134 UTF-16文字
- Assets/VRM10_Samples/SimpleVrma/SimpleVrma.cs | blob dcd4660e0fee09b38a3ef6a65069e6c50f3eeeac | 1699 UTF-16文字
- Packages/VRM10/package.json | blob 540bebbf226b646545de6ab4ec3f61a7daff856b | 826 UTF-16文字
- Packages/UniGLTF/package.json | blob e4520228ee1d9ade13c17c23a53643692f2b170c | 623 UTF-16文字
静的検査: [["VRM0 migration flag",true],["VRMA binding",true],["player file picker",false],["dependency version",true]]。Unity 2021.3、Timeline 1.7.6、UniGLTF 0.131.4。Editor専用ファイル選択はWindows Playerで利用不可。実機・VRM実素材・推論未検証。エンジン採用未決定。


## 2026-12-18｜01-B Windows Player用VRM選択・差替え原典の追加収集
- 正本照合：ROADMAP.md a5b51b9bf3451a931edee83c9e7b8c2da57763bc、GAME_REQUIREMENTS.md 7fe2d2c012bc32c3c94018611a7ba7d0be312a5b、A/C/Dの台帳冒頭も取得。旧プロジェクト・ゲーム本体・自動実行設定は変更しない。
- 比較候補1：UnityStandaloneFileBrowser固定commit 04a5d49ed2545556da8a7192e86c69bd47641f10（MIT）。原典 https://github.com/gkngkc/UnityStandaloneFileBrowser/tree/04a5d49ed2545556da8a7192e86c69bd47641f10 。保存先 phase01-B/sources/unity-standalone-file-browser-04a5d49ed254/。
- LICENSE.txt｜原典/保存blob 5f7ca9ed1cd2188c34d0585661d115e60980f9a0 / 5f7ca9ed1cd2188c34d0585661d115e60980f9a0｜照合 PASS｜commit 7a7bbb3a36463986f9dd3e0b374faee0a97f009d
- README.md｜原典/保存blob fad3d1d25db32072ac2905476a703f46a647665b / fad3d1d25db32072ac2905476a703f46a647665b｜照合 PASS｜commit 605c6970b774fce98da667fdd767e8bc5e6ade55
- Assets/StandaloneFileBrowser/IStandaloneFileBrowser.cs｜原典/保存blob 19c089de8af4c69757ca0e3aee79a0487cf8e19a / 19c089de8af4c69757ca0e3aee79a0487cf8e19a｜照合 PASS｜commit e3faca7f9bd093644581f2234207ad99bd94f764
- Assets/StandaloneFileBrowser/StandaloneFileBrowser.cs｜原典/保存blob ac2ca5f10e226632cbdd26ef938e9974f4d618b1 / ac2ca5f10e226632cbdd26ef938e9974f4d618b1｜照合 PASS｜commit 43dee267923f911d9a57b68053a823938041048c
- Assets/StandaloneFileBrowser/StandaloneFileBrowserWindows.cs｜原典/保存blob 2bdb8c2189f640d552011df7e1acf16e1bc05881 / 2bdb8c2189f640d552011df7e1acf16e1bc05881｜照合 PASS｜commit c10a95991ac128300772c3b6c8eba23140dbddad
- Assets/StandaloneFileBrowser/Sample/BasicSample.cs｜原典/保存blob 77e427f5b9389aaea128bd3e9defb7a0acc0ef9f / 77e427f5b9389aaea128bd3e9defb7a0acc0ef9f｜照合 PASS｜commit 0f29af220c201fd2d6c4e0a52c6c4037edf613fb
- Assets/StandaloneFileBrowser/Plugins/Ookii.Dialogs.dll.meta｜原典/保存blob 13e560df688aece2538ab3d03b190d1dcc456b00 / 13e560df688aece2538ab3d03b190d1dcc456b00｜照合 PASS｜commit cadc0829aebf45cda46b3c180ff977ce9c58383e
- Assets/StandaloneFileBrowser/Plugins/System.Windows.Forms.dll.meta｜原典/保存blob f757441dc5a05a210bf28384f690749ff0c2aa96 / f757441dc5a05a210bf28384f690749ff0c2aa96｜照合 PASS｜commit 3a0f5a31c46daf9e1f6f907812440f2c0bf0380e
- Windows分岐は実在するが、Ookii.Dialogs.dll (133632 bytes, upstream blob a5164a5fe0ba299e0830c5ae3c2c554d2d1113ee) と System.Windows.Forms.dll (3053568 bytes, f6d84752d030eeb41e6a7ed3309a5fe37fabb62f) は依存本体・個別利用条件未確認につき未転載。READMEは旧.NET 2.0互換を指定する一方、https://github.com/gkngkc/UnityStandaloneFileBrowser/pull/76 と https://github.com/gkngkc/UnityStandaloneFileBrowser/issues/114 、https://github.com/gkngkc/UnityStandaloneFileBrowser/issues/50 、https://discussions.unity.com/t/openfiledialog-in-runtime/657380 、https://qiita.com/dynamonda/items/9d0d1a19dec1fc43149e にビルド/起動/依存互換の問題が報告されている。採用保留。
- 比較候補2（優先検証）：既収集UniVRM v0.131.4の同じバージョン・MIT LICENSE.txt同梱。原典 https://github.com/vrm-c/UniVRM/tree/v0.131.4/Assets/VRM10_Samples/URPSample/Runtime 。保存先 phase01-B/sources/univrm-v0.131.4/。
- Assets/VRM10_Samples/URPSample/Runtime/UrpSampleUI.cs｜原典/保存blob b952b47866b09c4256cddf1e081efefee0dce048 / b952b47866b09c4256cddf1e081efefee0dce048｜照合 PASS｜commit 9cc30dd860e601c308b447a22da4e5a476d66151
- Assets/VRM10_Samples/URPSample/Runtime/FileDialogForWindows.cs｜原典/保存blob ebb0f9f04a622bcb8edb751b4de11522084d54e5 / ebb0f9f04a622bcb8edb751b4de11522084d54e5｜照合 PASS｜commit 3e453fbaee02f641983e76a6b6b784c8d3bbe19d
- 静的検査（保存ソースの原典一致確認後、文字列条件6件）：Windows Player分岐=PASS；Win32 OS標準DLL=PASS；VRM0.x許容=PASS；再読込・表示=PASS；選択取消時に既存モデル維持=FAIL；正しい *.vrm フィルタ=FAIL。合格4/6。Unity Editor限定だった前回の不足に対し、Windows Player分岐からWin32 Comdlg32.dllを直接利用する同版実コードを確保した。SFB固有の追加DLLは不要。ただし、選択取消前に既存モデルを破棄すること、拡張子指定 "vrm" と "*" + ext により "*vrm" となること、256文字バッファ、複数選択フラグ・単一戻り値は制作前の検証/修正対象。実機確認なし。VRM表示/差替えの実動作合格とは扱わない。
- Aへの引継ぎ：02で両候補のうちUniVRM同版の実ファイルを優先して検証し、03ではVRM0/1、選択取消、非VRM、破損VRM、長い/日本語パス、連続差替え、Mono/IL2CPPビルドの試験を行い、04で同梱条件を確認する。エンジン採用は未決定。既存SimpleVrma.csのEditor限定分岐は未変更。
- 今回：新規実ファイル10件、原典と保存後の内容・blob照合10/10。Windows実機試験0、AIモデル重み/推論/新規モーション取得0。工程01未合格。次は音楽条件付きAIモデル・実重みと権利、VRM/VRMA実動作検証、足接地・遷移の不足収集。


## 2026-12-22｜01-B 即時実行：モーション実バイナリ15本取得・圧縮展開検査

- 正本/既存台帳を main 8f88bdf75463fdb64d758e20147026e18132bc4b から確認。phase01-B に既存モーション実体2本（dance.vrma / idle.vrma）、polybot.vrmはモデルのためモーション数に含めない。
- Mesh2Motion 固定版 `342da14956893dab0d2a4687588c2ce09f423e01` の未保存ダンス5本を優先取得し、さらにmoonwalk・jumping-jacks・方向別4本・待機/復帰候補2本・ジャンプ開始/着地2本を取得。合計15本・973008 bytes、個別SHA256重複なし。既存VRMA2本を含め保存対象モーション実体17本（GLB 15、VRMA 2）。ダンス種別の内訳はGLBダンス5＋moonwalk1＋既存dance.vrma1、両足jumping-jacks1、移動4、待機idle-subtle1＋既存idle.vrma1、復帰候補idle-shakeoff1、ジャンプ開始/着地2。いずれも見た目/接地/支持脚の独立正解は未判定。
- 素材の原典・権利・各ハッシュ/尺/用途は [取得台帳](phase01-B/assets/mesh2motion-342da149/MANIFEST.md)。15ファイルはCC0原典を無改変で取得しGit blobを原典と一致確認。原典ライセンスを同梱。
- 局所検査（Node v24.24.0、既存 meshoptimizer v0.22 reference decoder）：GLB構造、60 compressed buffer viewsの展開、各66 joints・198 channels、時間単調増加・有限値・回転ノルム・全身ボーンチャンネルを確認。実施15、局所合格15、不合格0。詳細 [実行ログ](phase01-B/evidence/mesh2motion-20261222-results.json) と [試験コード](phase01-B/evidence/mesh2motion-20261222-verify.mjs)。Windows/VRM上の実再生0、AI重み取得0、AI推論0。元バイナリのハッシュはデコード前に取得し、メモリ上でのデコード変化を保存ファイルに反映しない。
- 残件：連打向けの拍刻みと4方向専用ダンス、両足リズム待機、MISS中断→待機→成功復帰の遷移素材/コード、足接地・滑走意図の独立正解、12種×3BPMの実測（今回の移動/待機を独立したダンス振付と水増ししない）、Windows VRM読込/変換/再生、音楽条件付き合法AI重みと推論。次回はopen-vrma等の個別権利/実バイナリ、合法的な学習済み重み、音楽特徴量・独立入力/出力を優先し継続。工程01未合格、他担当・正本・ゲーム本体は変更しない。

- 保存後の再取得照合：main `087b43ea0ce93c6c4ec0e7d1390ba9c7383629fa` の更新対象21/21ファイルを再取得し、GLB15本は原典バイナリ内容およびblob SHAが一致、他6ファイルは保存入力本文が一致。詳細 [再取得照合記録](phase01-B/evidence/mesh2motion-20261222-readback.json)。


## 2026-12-22｜01-B 音楽・動作指示型AI生成 TeMuDance 固定版の推論ソース収集
- 最新main 0e9c09d0e5aeb7ba100c5480f482f80851679cc5、正本とA/C/D台帳を確認。既存17モーションは固定素材として保持し、AI生成と区別。
- 原典 https://github.com/surrey-nlp/TeMuDance/tree/b278116ff8cf9b96ba8459ea0d97ceb06730e20e 、論文 https://arxiv.org/abs/2604.17005 、大学記録 https://openresearch.surrey.ac.uk/esploro/outputs/conferenceProceeding/TeMuDance-Contrastive-Alignment-Based-Textual-Control-for/991203727302346 、DOI https://doi.org/10.1145/3767308.3835954 。MITソースの推論入口、モデル、拡散サンプラー、音楽入力特徴、重み検証、依存定義、許諾文の28原典を無改変保存。保存先 phase01-B/sources/temudance-b278116f/。
- 入力：4秒WAV、15360Hz、61440 samples、120 frames/30fps、705音楽特徴＋512ジャンル特徴。出力319 dims＝4接地＋3 root＋52×6回転。音楽単独/動作テキスト指定（区間start/end）を生成、CPU/CUDA指定、SHA256照合・weights_onlyロード。固定モーション再生ではない。曲全体のシームレス生成・VRMリターゲット・MISS中断/復帰は未検証。SMPL-X/PyTorch3Dは3D関節復元で追加必要。
- release.jsonの上流公称重みサイズ：Music.pt 211541887 bytes、Alignment.pt 400380763 bytes、Controlnet.pt 159867737 bytes。3件のSHA256/URLは上流manifest原文を保存。重み固有の商用/再配布条件は確認できず、学習元FineDance https://github.com/li-ronghui/FineDance/blob/main/LICENSE は非商用研究限定。コードMITから重み許諾を推定しない。HumanML3D・SMPL-X・外部エンコーダの利用条件は個別確認必須。MusicInfuserは映像生成で骨格出力候補から除外、旧EDGEとの比較ではTeMuDanceには時間区間指定が実在するが採用保留。
- 局所実検査：Python 3.12.16 AST 構文22/22、Git blob SHA1の独立計算28/28一致。公開推論指定Python 3.9、PyTorch 2.8.0、numpy 1.23.5、librosa 0.11.0 等。実行環境torch未導入、重み本体0、推論0、Windows実機0。出力サンプル未取得。検査結果 [JSON](phase01-B/evidence/temudance-20261222.json)。
- Aへの引継ぎ：権利が明示されたモデルで音楽入力差分・同一seed比較・指定区間の意図一致・4秒窓間の連続性を検証し、52関節のVRM変換と接地/滑り独立正解を用意する。重み未許諾のためTeMuDanceを製品採用しない。工程01未合格、ゲーム本体/設定変更なし。


### 2026-12-23 B03 UniVRM固定版・VRMA関連ソース差分取得（即時実行／会話内）
- 固定上流: https://github.com/vrm-c/UniVRM/tree/efd20f62f1bf0ac3fcc34de1e497324c5197d146/Packages/VRM10/Runtime/Components/VrmAnimationInstance (efd20f62f1bf0ac3fcc34de1e497324c5197d146)
- MIT原典ライセンス: https://github.com/vrm-c/UniVRM/blob/efd20f62f1bf0ac3fcc34de1e497324c5197d146/LICENSE.txt / f0e7895df8f8107b6e17b44d3b86bb9aefb55666
- 新規ファイル 4 件、SHA・bytes独立照合 4/4。Windowsコンパイル・実機再生・完全依存閉包は未確認。B03未合格。
- `research/coordination/source-collection/phase01-B/sources/univrm-v0.131.4/Packages/VRM10/Runtime/Components/VrmAnimationInstance/IVrm10Animation.cs` — cf60b537de3465e09ba15d05d28b2e4cf075c43d (443 bytes)
- `research/coordination/source-collection/phase01-B/sources/univrm-v0.131.4/Packages/VRM10/Runtime/Components/VrmAnimationInstance/Vrm10TPose.cs` — ae744dd11db75f7826081c85774b2ecbcddcf30c (1785 bytes)
- `research/coordination/source-collection/phase01-B/sources/univrm-v0.131.4/Packages/VRM10/Runtime/Components/VrmAnimationInstance/Vrm10AnimationInstance.cs` — d184724837945d9979a88c2a8b4656f99bf4eadf (21780 bytes)
- `research/coordination/source-collection/phase01-B/sources/univrm-v0.131.4/Packages/VRM10/Runtime/Components/VrmAnimationInstance/Vrm10PoseLoader.cs` — 7bafc39a9b72622db5df54f109d31dd3c271ca7d (13906 bytes)
- 記録: research/coordination/source-collection/phase01-B/evidence/run-trace/2026-12-23T01-22-25-982Z-inline.json


### 2026-12-23 B01 CMU実ダンスBVH差分収集
- 固定原典: https://github.com/una-dinosauria/cmu-mocap/tree/09a07f54f3bbb58797325f009282d0b2048a2871
- ライセンス原文: `research/coordination/source-collection/phase01-B/assets/cmu-bvh-09a07f54/READMEFIRST.txt`（CMU商用利用可、Bruce Hahne変換追加制限なし）
- 新規実ファイル 34、欠損/失敗 0、バイト数 28805079。Git blob SHA独立計算、全フレームのチャネル数・有限値・左右脚/腕/頭ノード構造を確認。
- 動作の内訳・秒数・各SHA: `research/coordination/source-collection/phase01-B/assets/cmu-bvh-09a07f54/MANIFEST.json`。各ファイルは独立取得した収録データであり、同じ振付の別演技を独立振付とは数えない。VRM再生、足接地、音楽同期、ゲーム操作との遷移は未検証。AI生成ではない。
- 実操作ログ: research/coordination/source-collection/phase01-B/evidence/run-trace/2026-12-23T01-37-43-903Z-manual-B01.json


### 2026-12-23 B02 EDGE学習済みAIダンス生成モデル・公式コード実取得
- 固定モデル配布元: https://huggingface.co/ZeyuLing/Motius-EDGE-AISTPP/tree/4d8440edeb35c6330c7a3997183fb2033f4cddf7
- 実取得8ファイル、計197909838 bytes。model.safetensors 197896484 bytes、SHA-256 c2da726c0e8132bfc68bbb70fc66cac3dc3eb9f7d5e7cb60997c5104027ad64f（配布元一致）。F32 249テンソルの形状/オフセット/有限値全検査、正規化係数151次元×2を検査済み。
- 配布パッケージMIT表記、原版MIT。一時実行環境への重量ファイル実取得済みだが、GitHub永続化は未実施（通常ファイル上限超過、LFS/Release実行経路なし、AIST++・SMPL別条件の確認残）。重み・normalizerを転載せず、固定URLと全8ファイルのSHA256/size検証付きWindows PowerShell再取得スクリプトおよび6テキスト資料を保存。
- 公式原典: https://github.com/Stanford-TML/EDGE/tree/17c3428669ed6733edd9d8c66f7dc62060b8e46d — 31実ソース/資料、独立Git blob SHA・bytes 31/31、Python AST 28/28。公式コードは原版チェックポイント向けで、Motius変換safetensors直接読込は未確認。
- Aへの引継ぎ: `sources/edge-17c34286/`、`sources/edge-aistpp-4d8440e/download-verified.ps1`、`evidence/edge-aistpp-4d8440e-verification.json`。Jukebox音響特徴抽出重み、Motius対応推論実装、依存確定、合法利用条件、Windows推論・VRMリターゲティング・足接地・実出力未検証。B02未合格。
- B01の出力整形例外（TypeError: text is not a function）は収集コミット・再取得照合完了後に発生。既存実操作ログに元エラーを保持して収集成功と報告失敗を区別した。
- B01追加実モーション34件、既存17件と計51ファイル（独立振付数ではない）。ゲーム本体/自動タスク設定変更なし。


### 2026-12-23 B取得物整理
- 整理前固定commit 801c21c19f9197abe13935dd860f4e8e3e560a65、B配下196件。正本・他担当・ゲーム本体・設定は対象外。
- UniVRM同一固定版5件を上流5/5照合。完全一致2件（1757 bytes）を重複除去し固有3件をcanonicalフォルダへ統合。
- 参考分離：旧Web用19件、TeMuDance重み未許諾候補28件。原典blobをそのまま移動。実素材51本、VRM、fixture、診断・実行証拠18件は無変更。旧パスと実ハッシュは整理前commitで復元可能。
- 新しい利用区分・移動先は `phase01-B/README.md`。全パス/SHAは更新した `phase01-B/collection-state.json`。未検証・不足は維持、工程01未合格。新規収集・本体制作なし。


## 2026-12-23｜ABCD共通不要データ削除（担当B）
- 整理前main: `d7346f1f854a11374c1ec07b64c52ec50fe6c17d`。ユーザー指示により旧ブラウザ専用・制作候補外の19ファイル（1506605 bytes）を現行treeから除去対象とした。既に参考専用へ分離済みのThree.js/three-vrmブラウザ依存スナップショット。ゲーム制作候補ではない。遷移・Spring Boneの調査結果は既存台帳と検査ログで保持。
- 新規取得・実行試験・機能合格は0。実コードのうちPC用候補/移植可能な算法、権利資料、実素材、evidence/fixturesは保持。過去の旧パス/検査証拠は整理前commitを参照。削除対象を現行制作候補・取得数として数えない。詳しくは [共通削除記録](CLEANUP_20261223.md)。
- 担当stateのinventoryを実体に照合して更新。保留・未取得・試験条件は従前どおり。自動実行設定・正本・ゲーム本体は変更なし。
