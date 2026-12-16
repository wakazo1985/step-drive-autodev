# STEP DRIVE 01｜担当A 公開技術・データ収集台帳

担当以外のファイルを変更せず、実調査結果をこのファイルに蓄積する。URL発見とファイル取得・実検証は区別する。

## 2026-12-16｜Web Audioとゲーム進行時計の実装候補
- 原典：W3C Web Audio API 1.1 https://www.w3.org/TR/webaudio/ （仕様）。スケジュールされた音の時刻はAudioContext.currentTimeを基準にする。https://developer.mozilla.org/en-US/docs/Web/API/BaseAudioContext/currentTime に用途/ブラウザ精度の注意。公開仕様の閲覧でありコードの取得ではない。
- 公開コード：StepFever `packages/core/src/conductor/conductor.ts`、固定commit `bfc323222aae35bbc9a35c7ec2ab7ccf3d0a9268`、blob SHA `10a041bf3517c2efedb8b6d2f1bc694bc944e6f6`。https://github.com/religa/stepfever/blob/bfc323222aae35bbc9a35c7ec2ab7ccf3d0a9268/packages/core/src/conductor/conductor.ts 。同commitのLICENSEはMIT。GitHubからファイル実体とSHAを取得して確認。
- 適用候補：ゲームの曲位置・判定・BPMとキャラの全身ダンスを同じ音声基準に合わせるための参照。Web Audio連携・遅延補正・映像の実動作と公開条件は未検証。StepFeverの採用決定ではない。
- 次の調査：AudioContextのpause/resumeとノーツ/全身モーションの共通時刻、ブラウザのautoplayとoutputLatency、入力経路別のずれを実機で比較できる検証技術。

