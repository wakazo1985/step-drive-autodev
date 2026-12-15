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
