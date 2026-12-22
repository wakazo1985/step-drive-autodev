# Mesh2Motion — 2026-12-22 取得記録

原典: https://github.com/Mesh2Motion/mesh2motion-app/tree/342da14956893dab0d2a4687588c2ce09f423e01/static/assets/human/animations
固定版: 342da14956893dab0d2a4687588c2ce09f423e01。原典の LICENSE-CC0.MD は3Dモデル、rig、animationをCC0 1.0対象として明示。原典のLICENSE-CC0.MDを無改変で同梱。MITはコード用であり、素材はCC0。参考: https://mesh2motion.org/ 、https://creativecommons.org/publicdomain/zero/1.0/ 、https://quaternius.com/packs/universalanimationlibrary.html 。GLBは原典バイナリ無改変。

| ファイル | 02での用途候補 | bytes | 尺（秒） | 原典/保存Git blob SHA1 | 生バイナリSHA256 |
|---|---|---:|---:|---|---|
| dance-arm-pump.glb | 腕振り・成功振付 | 63360 | 1.958 | ed063c2299786ff8e8cad89a1ea5de9b3a31fc18 | f74803590c39d8e12d9b535cb2c3056f2b8b3564ae6621fe625178caa92d0af8 |
| dance-body-roll.glb | 大きい骨盤/体幹動作・コンボ候補 | 94392 | 6.417 | bb6c3a6d0a45e13dd17e4e4543832b277a7c208e | d3b4a9cd14ac8e256739e24593ff8dc7fd6926593adc9511d6d80064d090b4bd |
| dance-charleston.glb | 左右足のステップ | 63876 | 2.250 | cebd6a68a16a53fca7654e33e54c06b13a7cd1ae | 8601731bf4ff1899aeba695d7dca4f6b818ca503a39951d3eb1029d698dd7510 |
| dance-reach-hip.glb | 腕と骨盤の連動 | 74376 | 2.500 | b37c36137a0320c46aef1b0edd498e97188f5d96 | 46dbb91bf949c69c62403eeab71a794d99c9a27a5210744e957ee743e1cb2598 |
| dance-simple.glb | 短い基本ダンス | 60148 | 1.208 | 8ad06eb158315badf7582e1ab3d3a8b51bd003cd | aa3e2b18ffac97ada71c2086f410d93fcd7735b6bdd338e5d4a3f63cbf260305 |
| idle-shakeoff.glb | 失敗後/復帰動作の候補 | 62420 | 2.458 | 1ef7453ecdee800aa9625453a58318d9231f218f | c264e147a4f0b4b5f882cd0e33767cc5ef440d0785f1697f43d504133994728b |
| idle-subtle.glb | 静かな待機（拍同期は未確認） | 60440 | 2.542 | 0a163dc71ec71ec94f7efc461d27b631480f564f | 847e7940489504963800a04c5c25fdf29532b5f92064154c8a8cc87c74bdea30 |
| jump-land.glb | 着地 | 65496 | 1.583 | f81e2e6d66ccd8bb2193107326a102ba416e9039 | 38a417280d96aa01cf34c56680863aa6435f238e581b0961d79ba06e29a03609 |
| jump-start.glb | ジャンプ開始 | 65416 | 1.667 | 03af0dc204899e564593f45cba0dfd38e44fc775 | 3a560b390cd4732f4a4e3f4fdcdf7000f046593ba386a0a3b907834026f62e3a |
| jumping-jacks.glb | 両足同時動作の候補 | 60172 | 1.250 | 6ff683ec6ba61e7bebf8cfd1cc93a71d6b81a1fe | 6f33651902b227f2950bbb73703c4a7333c2fcd9b055a2eb92e12b7b0b0c8d81 |
| moonwalk.glb | 意図的滑走の候補（正解ではない） | 60020 | 0.958 | 2b46ad567cacaefb1ebc61b189b413da4cfb08f5 | 114f2f51e2a2069c48adf855651f0a00791e4f5625dabf63cb1d17ac1c2043d9 |
| strafe-left.glb | 左方向の移動 | 60008 | 0.958 | e7d6be68ff6e22ace3b172dec6ee46fb01015d1f | e71951fcfe62e967f1e514df1f33b9b5691c92868aa3857667fbccd8d83f9148 |
| strafe-right.glb | 右方向の移動 | 59876 | 0.958 | 7e4a2e42f21d79e56d1214b119a54c0cc328e9c2 | a08aeaf5f88916b7c668a68e114ac3065ebd36098af4c0dc40cd12073d573713 |
| walk-backwards.glb | 後方向の移動 | 60316 | 0.958 | 9665be8cb78a283cc1c9fc8da22e1617a134bfea | 8bda5df89c58b1cd7d8b1b25e577db53f71f6f2ae1b49049a097f9b515caf985 |
| walk.glb | 前方向の移動 | 62692 | 1.625 | 4133b908b2d684e11bfb4f31ec9c2bbb612d3b0f | c961d6dd99856f597ef6f4d986260b5636fb55e8132ff6d0a3765cd8a34aeef1 |

15本・973,008 bytes。全ファイル異なるSHA256。全15本に67ノード・66 skin joints、198 animation channels。EXT_meshopt_compression 必須、各4 buffer views（計60）を既収集meshoptimizer v0.22 reference decoderで展開。時間単調増加、キーフレーム有限値、アクセス範囲、回転ノルム、左右脚/腕/骨盤/体幹/頭の回転チャンネルを検査。複数トラックの実数値を検査ログに記録。全15本合格（ファイル局所試験のみ）。元バイナリのハッシュはデコード前に計測した。reference decoderは検査時のメモリ内入力に変更が生じたため、保存にはデコード前のバイナリを使用した。reference decoderは製品性能用ではない。BPM/拍・支持脚・接地の独立正解・VRMリターゲット・自然な待機/遷移・Windowsネイティブ再生は未確認。用途は候補であり採用確定ではない。

再現: Node v24.24.0、検査ファイル `../../evidence/mesh2motion-20261222-verify.mjs` と既存 `../../sources/meshoptimizer-v0.22/js/meshopt_decoder_reference.js` を一時ディレクトリにコピー（後者を decoder.mjs と命名）。15 GLBを同じディレクトリへコピーして `node mesh2motion-20261222-verify.mjs *.glb`。依存なし。検査ログ `../../evidence/mesh2motion-20261222-results.json`。ハッシュはGit blobとSHA256を別々に検査可能。原典との照合はGitHubの保存後mainから実ファイルを再取得して実施する。
