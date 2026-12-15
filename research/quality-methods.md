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
