# 2026-12-17 Node 局所試験（部分抽出）
既存原典 0.1.0 MIT、固定commit c1330f98e94b80cfda0a46c6ea646ed2143afe36。原典 https://github.com/teasoup90/audio-latency-test 。mainの既存 src/audio-latency-test.js blob 0f3362ecc879d46f913abccb671df1acc583910d、test/core.test.mjs blob 32495617b743b2a96797a5e641cb561842c7b508 をAPI本文取得。直接raw取得は curl (6) Could not resolve host: raw.githubusercontent.com。
代替としてAPI本文から median/spread/seededNoise と末尾2テストを手動転記し単一 partial.mjs にまとめ、Node v22.16.0 で node --test partial.mjs を実行。1365 bytes、SHA256 8629923f15090cbebe3ec38744fdfc4046a4e863fbc6288a97e00e1240773619。全原典のハッシュ一致は未検証、抽出試験であって上流ファイルそのものの実行ではない。既存ソースは変更しない。
入力/期待値: median([3,1,2])=2, median([4,1,2,3])=2.5, median([])=NaN, spread([10,14,12])=4。seededNoise(20000,0.5,42) の2系列一致、RMSと0.5の差が0.02未満。
実ログ:
TAP version 13
ok 1 - median and spread
ok 2 - seededNoise is deterministic and has the requested RMS
1..2
# tests 2
# pass 2
# fail 0
# duration_ms 122.168376
部分試験2/2、上流全体0/15、物理測定0。残りのDSP/ブラウザ未検証。
追加比較: https://idsinge.github.io/latency-test/ は1.2.1のCDN例、MLSとMediaRecorder/AudioWorkletの二方式、実行時依存なしを説明。原典コード/ライセンス未取得、採用保留。https://developer.mozilla.org/ja/docs/Web/API/AudioContext/outputLatency は推定出力遅延を説明。https://www.w3.org/TR/webaudio/ と照合し物理測定と区別。新規実ソース保存0。ゲーム本体・閾値変更なし。
