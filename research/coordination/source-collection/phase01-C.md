# STEP DRIVE 01｜担当C 公開技術・データ収集台帳

担当以外のファイルを変更せず、実調査結果をこのファイルに蓄積する。URL発見とファイル取得・実検証は区別する。

## 2026-12-16｜SSC譜面の難易度別タイミングテスト
- 公開テスト譜面：StepFever `tests/fixtures/ssc-samples/test-per-chart-timing.ssc`、固定commit `bfc323222aae35bbc9a35c7ec2ab7ccf3d0a9268`、blob SHA `0f0fe1ae9999ecf69889ba70410176c554549ca4`。https://github.com/religa/stepfever/blob/bfc323222aae35bbc9a35c7ec2ab7ccf3d0a9268/tests/fixtures/ssc-samples/test-per-chart-timing.ssc 。原典を取得してテキスト中の譜面定義とSHAを確認。
- ライセンス：同固定版LICENSEはMIT（blob `ad2e4e0dd70d0134fa2692be492f7edc16a476d8`）。https://github.com/religa/stepfever/blob/bfc323222aae35bbc9a35c7ec2ab7ccf3d0a9268/LICENSE 。
- テスト観点：曲共通BPM/offsetと難易度別BPM・offset上書き、STOP、複数チャートをパーサが正しく保持するか。STEP DRIVEの3曲15譜面として採用済みではない。ゲーム本体/パーサの実テストは今回未実施。
- 外部参考：StepManiaのSSC形式は譜面個別のタイミング等を扱う。https://github-wiki-see.page/m/stepmania/stepmania/wiki/ssc （非公式ミラーのため原典コード検証を優先）。
- 次の調査：同時押し・ホールド始終点・liftと停止/曲終了の期待値、Web Audio時刻整合、3曲15譜面/SEの合法な実素材。

