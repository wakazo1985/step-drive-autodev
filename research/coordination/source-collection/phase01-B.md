# STEP DRIVE 01｜担当B 公開技術・データ収集台帳

担当以外のファイルを変更せず、実調査結果をこのファイルに蓄積する。URL発見とファイル取得・実検証は区別する。

## 2026-12-16｜VRM 0.x/1.0の実モデルと使用許可の候補
- 原典：VRMMetalKit `LICENSE-MODELS.md` 固定commit `0f7b520209039277eadf14efbe26642fbc16757d`、blob SHA `69a7429225fbf2a6b7612ce9f58391bb2253a38d`。https://github.com/arkavo-org/VRMMetalKit/blob/0f7b520209039277eadf14efbe26642fbc16757d/LICENSE-MODELS.md 。GitHubから原文件とSHA確認済み。
- 掲載する実モデル候補：`AvatarSample_A_0.0.vrm.glb`（VRM 0.x、文書上CC BY、要出典表示）、`AvatarSample_A_1.0.vrm.glb` と `AvatarSample_M_1.0.vrm`（VRM 1.0、文書上再配布許可と改変条件）。モデル本体のダウンロード・埋込みメタ照合は未実施。権利の最終確定にはモデル内部の利用条件を実検査する。
- 実装環境上の注意：同リポジトリREADME `5e8af2b77c7dda27d074a5f436ee90d7367ec304` はApple Metal/Swiftベース（macOS/iOS/visionOS向け）。ブラウザ向けthree-vrmと混同しない。https://github.com/arkavo-org/VRMMetalKit/blob/0f7b520209039277eadf14efbe26642fbc16757d/README.md 。
- 規約の一次情報：VRM1.0メタ仕様 https://github.com/vrm-c/vrm-specification/blob/master/specification/VRMC_vrm-1.0/meta.md 及び https://vrm.dev/en/licenses/1.0/ 。VRMの商用・再配布はモデル個々のメタ条件と原作者の許諾を照合する。
- 次の調査：モデル内部メタ/権利の検査、VRM0/1をブラウザで読める公開実装と依存、動作クリップ・リターゲティングの具体的データ、AIモーションモデルの重みと商用/再配布条件。

