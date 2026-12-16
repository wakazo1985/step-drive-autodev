# 工程01 D｜足滑り評価の取得証拠
2026-12-16。採用保留、製品合格閾値未確定。

## 実取得
GitHub API fetch_file で nv-tlabs/kimodo main の全文を取得。
- kimodo/metrics/foot_skate.py blob 2e1b77c862beacbdd72265e855b2f77b6e8cbec2
- kimodo/motion_rep/feet.py blob 48136192a42ddbca43a6996c25750db469f5e098
- LICENSE blob e048a61796b130714fac0dffe9a3c2a1faf9521d
- pyproject.toml blob 998fd72f52b5b1cdd88b875aaa21f3f9f4d8677f
取得元 https://github.com/nv-tlabs/kimodo 。固定blobは GitHub git/blobs/{sha} で再取得可能。版宣言1.0.0、Python>=3.8、numpy>=1.23、scipy>=1.10、torchを実コードがimportするが取得した依存宣言にtorch固定版なし。Apache-2.0、再配布時はライセンス・著作権・変更通知・該当NOTICEを保持。重みの権利は別。ソースは取得したが本リポジトリへの複製なし。

## 評価式と反証
FootSkateRatio._compute: 両端フレームでつま先Yが高さ閾値未満の区間を分母とし、3次元差分速度が速度閾値を超える区間を分子とする。FootSkateFromHeight は始点のみの高さ判定、FootSkateFromContacts は予測接地ラベルで速度を集計、FootContactConsistency はヒューリスティックとの一致で独立正解ではない。foot_detect_from_pos_and_vel は速度と高さのAND。既定値0.05m/0.2m/sは研究コードの条件であり製品閾値ではない。接地区間ゼロでも比率0となるため無接地を合格にしてはいけない。意図的滑走を誤検出する。VRM足裏オフセット・床面・座標・時間間隔の校正が必要。
比較: https://github.com/InterDigitalInc/UnderPressure/blob/main/footskate.py は接触点を骨格に追加する方式、実ファイル・権利の固定取得は次回。https://doi.org/10.1299/jsmeshd.2020.C-2-1 はダンスで滑走と摩擦が意図的に必要なことを考慮する根拠。https://pubmed.ncbi.nlm.nih.gov/27111833/ は上半身の位相差も自然さの評価候補とする根拠。Issue/PR照合未実施。

## 局所試験
JSで上記比率式の単一足・2フレームを再現。上流Pythonそのものの実行ではない。30fps、研究既定値を試験入力にのみ使用。結果:
```json
[
  {
    "name": "stationary",
    "p": [
      [
        0,
        0,
        0
      ],
      [
        0,
        0,
        0
      ]
    ],
    "expected": 0,
    "contact": true,
    "speed": 0,
    "value": 0,
    "pass": true
  },
  {
    "name": "sliding",
    "p": [
      [
        0,
        0,
        0
      ],
      [
        0.1,
        0,
        0
      ]
    ],
    "expected": 1,
    "contact": true,
    "speed": 3,
    "value": 0.9999990000010001,
    "pass": true
  },
  {
    "name": "lift",
    "p": [
      [
        0,
        0,
        0
      ],
      [
        0,
        0.1,
        0
      ]
    ],
    "expected": 0,
    "contact": false,
    "speed": 3,
    "value": 0,
    "pass": true
  },
  {
    "name": "airborne",
    "p": [
      [
        0,
        0.2,
        0
      ],
      [
        0.1,
        0.2,
        0
      ]
    ],
    "expected": 0,
    "contact": false,
    "speed": 3,
    "value": 0,
    "pass": true
  }
]
```
式の局所試験 4件、PASS 4、FAIL 0。実VRM、上流torch、独立接地正解、ブラウザ実測は未検証。無接地ケースは式の再現成功であり品質合格ではない。

## 03計画への接続
02の実VRM世界座標と足裏位置、時刻、支持意図、独立ラベルを入力にし、接地なしを別分類、意図的滑走を別集計、足滑り速度・床貫通・全身映像を保存する。独立正解がない場合はUNVERIFIED。修正前後で同一入力を再生し回帰を検査する。次回はUnderPressureの実データ取得条件・独立圧力ラベル・ライセンス・実行環境を確認する。03/04詳細計画は未確定、02以降開始禁止。

## 2026-12-16 D追加：独立足圧データと公開権利の分離
UnderPressure is an InterDigital product. Mourot et al., DOI 10.1111/cgf.14635 (2022 SCA), https://arxiv.org/abs/2208.04598 。データ公開2025-04-08、版1.1: https://doi.org/10.57745/FYXKXY 。固定commit e7ab73e7466444f262ec1c55f2f26afe51168796 の LICENCE.txt、metrics.py、data.py をGitHub fetchで全文取得・閲覧。原典 https://github.com/InterDigitalInc/UnderPressure/tree/e7ab73e7466444f262ec1c55f2f26afe51168796 。コードは限定研究ライセンス（第1～3条）：無償でも第三者提供製品への利用禁止、改変禁止。ゲームへの採用不可、コード・重みは同梱しない。データは別途CC BY-NC-SA 4.0。商用利用可能な公開素材とは扱わない。研究評価のみの候補。Python 3.9.7 / PyTorch 1.10.2、可視化Panda3D 1.10。ブラウザ推論未検証。
Contacts.from_forces は100Hzの足圧由来の力から前足/踵・左右別の接地を導出し平滑化する。骨格速度のみから推定するKimodoとの独立性が利点。ただし圧力由来ラベルも処理済みであり、振付の滑走意図・重心・VRM足裏形状の正解ではない。研究の接地閾値はゲーム品質に転用しない。被験者S8～S10が上流のテスト分割。正規取得元 https://files.inria.fr/UnderPressure/S8-insoles.rar と https://files.inria.fr/UnderPressure/S8-mocap-mvnx.rar 、取得・展開・同期・ハッシュ検証は未実施。データ本体・モデル未取得。
Issue API実取得結果（番号・題名・状態）: [{"number":12,"title":"what is your Skeleton Convention?","state":"open","url":"https://github.com/InterDigitalInc/UnderPressure/issues/12"},{"number":11,"title":"about retarget","state":"open","url":"https://github.com/InterDigitalInc/UnderPressure/issues/11"},{"number":10,"title":"how to use on bvh file","state":"closed","url":"https://github.com/InterDigitalInc/UnderPressure/issues/10"},{"number":9,"title":"some question about vis","state":"closed","url":"https://github.com/InterDigitalInc/UnderPressure/issues/9"},{"number":8,"title":"how to apply 3d kpts from SMPL to UP?","state":"open","url":"https://github.com/InterDigitalInc/UnderPressure/issues/8"},{"number":7,"title":"Input 3D joints position","state":"closed","url":"https://github.com/InterDigitalInc/UnderPressure/issues/7"},{"number":6,"title":"smpl help in my video","state":"closed","url":"https://github.com/InterDigitalInc/UnderPressure/issues/6"},{"number":5,"title":"Hello! Can you provide a file to detect the contact of the amass dataset?","state":"closed","url":"https://github.com/InterDigitalInc/UnderPressure/issues/5"},{"number":4,"title":"  Joint orientation","state":"closed","url":"https://github.com/InterDigitalInc/UnderPressure/issues/4"},{"number":3,"title":"Inference or visualization in the wild","state":"closed","url":"https://github.com/InterDigitalInc/UnderPressure/issues/3"},{"number":2,"title":"how to integrate with PARE?","state":"closed","url":"https://github.com/InterDigitalInc/UnderPressure/issues/2"},{"number":1,"title":"fbx visualization","state":"closed","url":"https://github.com/InterDigitalInc/UnderPressure/issues/1"}] 。本文の個別再現・PR検証は未実施。
一般的な二値分類F1=2TP/(予測陽性数+正解陽性数)の独立JS算術試験（上流コードを改変・実行したものではない）。分母0は未定義としてnullを記録し品質PASSにしない。入力と実測: [{"name":"perfect","p":[1,0,1],"t":[1,0,1],"expected":1,"value":1,"pass":true},{"name":"miss","p":[0,0,0],"t":[1,0,1],"expected":0,"value":0,"pass":true},{"name":"mixed","p":[1,1,0],"t":[1,0,1],"expected":0.5,"value":0.5,"pass":true},{"name":"empty","p":[0,0],"t":[0,0],"expected":null,"value":null,"pass":true}] 。4件中4件算術PASS。実足圧、上流Python、VRM、ブラウザは未検証。
03への反映: 足圧ラベルを使う場合は研究用に隔離し、時刻同期と左右・前後足の対応を検証、接地分類F1と接地中速度を別計測。意図的滑走は別ラベル、空中は別集計。04では限定ライセンスコード・重みを公開物から除外し、独立データの再配布条件を別監査する。次回は商用利用可能な独立正解候補と実データ取得・同期を優先。03/04計画本体は未確定。

## 2026-12-16 D：音楽同期の方向依存性と自然さ評価
固定commit 2dd7b3e946b794fd0081c98e2e2433545abf8b87 の AIST++ API kinetic.py と utils.py をraw取得（4378/6611文字）。main取得時 kinetic blob 7fdabc80d562685452b187eb7a917406761f0a84、LICENSE blob d645695673349e3947e8e5ae42332d0ac3164cd7。リポジトリApache-2.0、kinetic.pyはfairmotion由来BSD条項を保持。Python>=3.7、numpy、相対utils依存、既定60fps/Y軸。extract_kinetic_features は関節ごとの水平・垂直速度二乗平均と加速度集計を返す。これは同期そのものではない。データ・SMPL・音源権利は別、未取得。固定原典 https://raw.githubusercontent.com/google/aistplusplus_api/2dd7b3e946b794fd0081c98e2e2433545abf8b87/aist_plusplus/features/kinetic.py と https://raw.githubusercontent.com/google/aistplusplus_api/2dd7b3e946b794fd0081c98e2e2433545abf8b87/aist_plusplus/features/utils.py 。
比較資料: https://www.interaction-ipsj.org/proceedings/2025/data/pdf/INT25004.pdf (24関節SMPLと60曲の研究); https://link.springer.com/article/10.1007/s44267-026-00123-3 (音楽拍から動作拍); https://www.nature.com/articles/s41598-026-69191-1 (動作拍から音楽拍へのGaussian距離); https://diglib.eg.org/items/521560db-8719-4c08-99cf-ecee2981cf90 (映像と音声による独立計測); https://webbigdata.jp/post-11581/ (FACTの知覚評価と指標の差); https://github.com/ZeyuLing/Motius/blob/main/docs/tasks/music_to_dance.md (60fps特徴と秒単位同期の区別)。
Issue API取得: [{"number":43,"title":"Exception in run_estimate_smpl.py","url":"https://github.com/google/aistplusplus_api/issues/43","body":"I tried to repeat Step 4 to get neutral SMPL annotations. But I got such an exception:\r\n```\r\nFile \"/home/anna/code/aistplusplus_api/processing/run_estimate_smpl.py\", line 172, in main\r\n    smpl, loss = smpl_regressor.fit(keypoints3d, dtype='openpose25', verbose=True)\r\n  File \"/home/anna/code/aistplusplus_api/processing/run_estimate_smpl.py\", line 1"},{"number":42,"title":"How to construct 3d skeleton?","url":"https://github.com/google/aistplusplus_api/issues/42","body":"Hi, I have used the model to create the SMPL but is there any way to reconstruct 3d skeletons given in the github page?"},{"number":41,"title":" 2d keypoint JSON file ","url":"https://github.com/google/aistplusplus_api/issues/41","body":"How to convert the 2d keypoint JSON file detected by openpose to the same 2d keypoint format as the AIST++ dataset."},{"number":39,"title":"3d keypoint 投影到image 的2d keypoint 不对应","url":"https://github.com/google/aistplusplus_api/issues/39","body":"您好，我在使用过程中将keypoints2d 绘制在图像的时候是对的，将keypoint3d 经过投影绘制在图像上，差的很多。\r\n1、 根据video name 从mapping 里面获取 cames的参数，\r\n2、 世界坐标系下的kpt 转换到 2d图像上的kpt\r\n您能帮我分析一下是哪里不对吗？头都大了"},{"number":37,"title":"Trouble about the 3D joint rot data","url":"https://github.com/google/aistplusplus_api/issues/37","body":"We noticed that your paper stated that the dataset contained 3D joint rot data, but we cannot find it on the web page. So I was wondering if there are any accesses to download the 3D joint rot data. We hope to do some research with this data.  \r\nI look forward to hearing from you. "},{"number":36,"title":"delete incomplete file and retry after downloading failed; check exists file downloaded.","url":"https://github.com/google/aistplusplus_api/pull/36","body":"1. delete incomplete file and retry after downloading failed\r\n2. check exists file downloaded."},{"number":35,"title":"delete error file and retry after download failed; check exists file …","url":"https://github.com/google/aistplusplus_api/pull/35","body":"Add function:\r\n1. delete error file and retry after downloading failed.\r\n2. check exists file downloaded.\r\n"},{"number":34,"title":"smpl model link is 404 not found","url":"https://github.com/google/aistplusplus_api/issues/34","body":""},{"number":33,"title":"update calc_average_acceleration in utils.py","url":"https://github.com/google/aistplusplus_api/pull/33","body":"mistakes in calculating the v1"},{"number":32,"title":"What's the difference between 3D points generated from 2D keypoints and  generated from SMPL models?","url":"https://github.com/google/aistplusplus_api/issues/32","body":"hi, ruilong,\r\n     Thanks for you great work, what's difference between keypoints3d_true and keypoints3d?  I use keypoints3d to generate smpl, but it didn't work. \r\n\r\n`\r\nsmpl_poses, smpl_scaling, smpl_trans = AISTDataset.load_motion(\r\n                'motions', 'gBR_sBM_cAll_d04_mBR0_ch01')\r\n  smpl = None\r\n  smpl = SMPL(model_path='/home/public_dat"},{"number":31,"title":"How to conver 'keypoints3d' to 'smpl_poses' and 'smpl_trans' ?","url":"https://github.com/google/aistplusplus_api/issues/31","body":"Hi @liruilong940607 ,\r\nThank you for your wonderful work! \r\n\r\nWith the help of  smpl.forward().joints ,   'smpl_poses' and 'smpl_trans' conver to 'keypoints3d' .\r\nBut How to conver 'keypoints3d' to 'smpl_poses' and 'smpl_trans' ?"},{"number":30,"title":"Incorrect Visualization Results (using SMPL)","url":"https://github.com/google/aistplusplus_api/issues/30","body":"I'm very interested in this dataset so I did some experiments with SMPL backbone. But the result turns out quite surprising, so I further analyzed the dataset. My approach is to use run_vis.py to re-run unreasonable videos on my model. And here are my results:\r\n\r\n- gBR_sFM_c09_d04_mBR4_ch07\r\n\r\nwith the setting\r\n```\r\nflags.DEFINE_string(\r\n    'video"},{"number":29,"title":"How to visualize the generated dance motion with the API?","url":"https://github.com/google/aistplusplus_api/issues/29","body":"\r\nHi ruilong, I'm trying the visualize the test result from the trained MINT model, I try to run the following demo code and the output is a freezing image like below. \r\n![image](https://user-images.githubusercontent.com/51203739/136740392-9e6c7304-c242-41ce-8bf3-cd26532517db.png)\r\n\r\n![image](https://user-images.githubusercontent.com/51203739/13674"},{"number":28,"title":"Skip already downloaded files","url":"https://github.com/google/aistplusplus_api/pull/28","body":"**Description:**\r\nSkip already downloaded files (helpful to resume interrupted downloads)\r\n\r\n**Additional Known Issues:**\r\nWith this method, it will not resume partially downloaded files.\r\nWorkout suggestions for this issue in the future.\r\n-- If there is away to know expected file size then we could check for it. \r\n-- Each thread can save a last do"},{"number":27,"title":"Can not run the code of `Visualize the SMPL Mesh`","url":"https://github.com/google/aistplusplus_api/issues/27","body":"I'm trying to run the code of `visualize the smpl mesh` but it failed and here is the error. \r\nWould you please tell me why it doesn't work? Thanks.\r\n\r\n![image](https://user-images.githubusercontent.com/51203739/135030196-bfd42751-4828-4aed-88ae-da4602105ecb.png)\r\n"},{"number":26,"title":"can't find SMPL download link","url":"https://github.com/google/aistplusplus_api/issues/26","body":"I can't find the download button of SMPL model on the download page of https://smpl.is.tue.mpg.de/downloads.\r\n\r\nIs the download button of SMPL model has been cancelled？\r\n\r\nThanks!"},{"number":25,"title":"extract images","url":"https://github.com/google/aistplusplus_api/issues/25","body":"Hi,\r\nwhen i use ffmpeg_video_read to extract the image,i specified a frame rate of 60,but i found the number of frames and the number of corresponding motions are unequal.\r\nwhile if i don't specify fps,the number are equal.\r\ni use gHO_sBM_c01/02...09_d19_mHO2_ch02 .mp4 and get 481 images,but smpl poses only have 480.so do i need to specify the fram"},{"number":24,"title":"packages needed to do visualization","url":"https://github.com/google/aistplusplus_api/pull/24","body":""},{"number":23,"title":"FPS","url":"https://github.com/google/aistplusplus_api/issues/23","body":"I Downloaded the Keypoints 3D only and it says \"all annotations are 60 fps\", however when i open them they seems to be 30fps for example a motion of duration : 1 minute and 35 seconds  is around 2800 frames not 5600 is it right ? should i treat the keypoints3d as 30fps.\r\n\r\nPlus: if it is so and i want to extract audio_features with the same fps fro"},{"number":22,"title":"Problem of rendering SMPL mesh","url":"https://github.com/google/aistplusplus_api/issues/22","body":"Thanks for your great job.\r\nI have trouble when rendering the SMPL mesh. could you share the renderer code?\r\nThanks."}]
局所JS算術: Gaussian最近傍スコアの方向性を合成秒入力で検査。sigma=.1は試験入力のみ、製品閾値ではない。[{"a":[0,1],"b":[0,1],"s":0.1,"e":1,"v":1,"pass":true},{"a":[0],"b":[0,1],"s":0.1,"e":1,"v":1,"pass":true},{"a":[0,1],"b":[0],"s":0.1,"e":0.5,"v":0.5,"pass":true},{"a":[],"b":[0],"s":0.1,"e":null,"v":null,"pass":true},{"a":[0],"b":[0.1],"s":0.1,"e":0.6065306597126334,"v":0.6065306597126334,"pass":true}]。PASS 5/5。片方向だけでは拍の欠落を見逃すため両方向と拍数、符号付き時間差、独立振付意図を記録。空集合は未定義。上流Python、実音源/モーション、ブラウザ未検証。03計画では02の音声時計と骨格時刻を共通秒軸に変換し、ポーズ/再開・BPM変化・意図的裏拍を別試験にする。04公開ではコードとデータ権利を分離。02計画 blob 6e6d3ebc13f601ed0651e21ed872cc0d8d02751b、03計画 blob 90383d2e84e161ee213f01e5fcfe2508718a7a82 を閲覧、時計・独立ラベルの方針に矛盾なし。計画本体は今回未更新。

## 実取得と局所検査 2026-12-16T01:01:01.585Z
{
  "role": "D",
  "roots": [
    {
      "path": "ROADMAP.md",
      "sha": "9ed58df06c531c5ab382bed6e9f5977aca71c9bb"
    },
    {
      "path": "GAME_REQUIREMENTS.md",
      "sha": "c72bf6475fd8db5e23f8f386c0bb5fcab0822114"
    }
  ],
  "acquisition": {
    "repo": "nv-tlabs/kimodo",
    "commit": "e1c219c99b4b94ba48be1fb6a1cbc64ecee4c954",
    "source": "kimodo/metrics/__init__.py",
    "dst": "research/source-examples/kimodo/e1c219c9-__init__.py",
    "sha": "eac03266819b115c07658984f398e472b83eec24",
    "license": "research/source-examples/licenses/nv-tlabs--kimodo-e1c219c99b4b.txt",
    "license_sha": null,
    "tests": [
      {
        "kind": "static",
        "name": "file nonempty",
        "pass": true
      },
      {
        "kind": "static",
        "name": "named symbol",
        "pass": true
      },
      {
        "kind": "static",
        "name": "license notice",
        "pass": true
      }
    ],
    "real_runtime": false,
    "permission": "Apache-2.0",
    "verified": true,
    "discoveryQuery": "FootContact"
  },
  "operations": 12,
  "static_pass": 3,
  "runtime_executed": false,
  "stage_pass": false,
  "missing": "Physical VRM, motion, AI weights, licensed 3 songs/15 charts, independent ground truth and browser tests remain unverified until actual evidence.",
  "next": "Recheck GAME_REQUIREMENTS missing capability, discover different license-compatible source/model/data; use separate direct retrieval and tests."
}
