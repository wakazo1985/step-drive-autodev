# 01-B｜three-vrm公開ソース実取得・適用条件調査（初回）

## 実際に取得したもの
- 上流: https://github.com/pixiv/three-vrm
- 上流固定commit: `52e006029a3180f004a3fcbcdbfe2cb8ee193d89`（2026-12-11、GitHubのcommit APIで取得）。
- 実コード: `research/source-examples/three-vrm/basic.html`。blob SHA: `af7f380de8beee8cef09a0bd90ef0b87d9402183`。上流の `packages/three-vrm/examples/basic.html` を取得して全文一致確認。
- 権利原文: `research/source-examples/three-vrm/LICENSE`。blob SHA: `ed87d5f2705cf27f2bba838cfb7aebaba004ba49`。上流LICENSEを取得・照合。文言はMIT License。
- アニメーションパッケージREADME: `research/source-examples/three-vrm-animation/README.md`（READMEのみで実行可能なモーション実装は未取得）。

## 公開コードの実内容の確認
- `basic.html` は `three@0.186.0` をCDN import mapで読み込み、`@pixiv/three-vrm` を相対パス `../lib/three-vrm.module.js` から読込する設計である。
- `GLTFLoader` に `VRMLoaderPlugin` を登録し、`./models/VRM1_Constraint_Twist_Sample.vrm` を読み込んで `gltf.userData.vrm` を取得。
- `VRMUtils.removeUnnecessaryVertices`、`combineSkeletons`、`combineMorphs`、`currentVrm.update(deltaTime)` の実呼び出しを確認。
- このHTML単体には参照されるVRMファイルと `../lib/three-vrm.module.js` が同梱されていないため、取得済HTMLだけで表示・WebGL動作試験が成立したとは判定しない。

## 実操作・合否
- 上流commit・HTML・LICENSE・READMEをGitHub API経由で実取得: PASS。
- 新GitHubへの保存・blob SHA・全文再取得の一致: PASS（3ファイル）。
- VRMモデル実体、組込ライブラリ・依存の完全取得: UNVERIFIED。
- ブラウザでのVRM表示・差替え・全身モーション/AI実行: NOT TESTED。
- 02制作への採用確定: 保留。固定版依存/動作環境/モデル実体/ブラウザ検査を要する。

## 次に同じ対象で行う仕事
上流のVRM1テストモデルと `../lib/three-vrm.module.js` の固定版・配布条件を調査、取得できるなら実取得/読込、異なるVRM0/1の適合確認。取得したモデルは再配布権利と容量を確認して扱う。動作を確認できたときだけ局所PASSへ進める。

## 実取得と局所検査 2026-12-16T01:00:13.373Z
{
  "role": "B",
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
    "repo": "pixiv/three-vrm",
    "commit": "52e006029a3180f004a3fcbcdbfe2cb8ee193d89",
    "source": "packages/three-vrm-animation/src/createVRMAnimationClip.ts",
    "dst": "research/source-examples/three-vrm/createVRMAnimationClip.ts",
    "sha": "caee0b26c40768f8011773b0346df19ceb824d3c",
    "license": "research/source-examples/licenses/pixiv--three-vrm-52e006029a31.txt",
    "license_sha": "ed87d5f2705cf27f2bba838cfb7aebaba004ba49",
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
    "permission": "MIT",
    "verified": true
  },
  "operations": 9,
  "static_pass": 3,
  "runtime_executed": false,
  "stage_pass": false,
  "missing": "Physical VRM, motion, AI weights, licensed 3 songs/15 charts, independent ground truth and browser tests remain unverified until actual evidence.",
  "next": "Recheck GAME_REQUIREMENTS missing capability, discover different license-compatible source/model/data; use separate direct retrieval and tests."
}


## 2026-12-16 01:00Z 実モデル取得経路の追加調査（B補足・未取得）
- 上流: madjin/vrm-samples, 固定コミット e16eb187100149a315ad92c3c9968f1d5baa6c7d、README blob e3526e07eb071418cbc1649dcc92cd59d0f1dc9f。
- GitHub contents API を実呼出し、Avatar_Orion.vrm 6,148,340 bytes / blob f9116aaf596cf3ce0ae433951a96155171fef633、cryptovoxels.vrm 238,284 bytes / blob 985c917c1823c4235c4b617b64e7ead27236948d を確認。
- 固定モデルの取得URL候補: https://raw.githubusercontent.com/madjin/vrm-samples/e16eb187100149a315ad92c3c9968f1d5baa6c7d/Avatar_Orion.vrm
- README は AvatarSample_A/B/C を独自条件モデル、別の一群を CC0 モデルと分ける。Avatar_Orion 個体の埋込VRMメタデータと具体的許諾が未読のため、当該ファイルをCC0と断定しない。各モデルごとの権利を要照合。
- 実取得試行: curl -L (15s制限) は DNS エラー curl:(6) Could not resolve host: raw.githubusercontent.com、HTTPレスポンス0・ダウンロード量0。web.run のraw .vrm開封も非テキストで失敗。GitHubテキストAPIはバイナリ内容を返さない。**モデル本体未取得、読み込み/骨格/ブラウザ試験0件、PASS禁止**。
- 再開点: バイナリ取得可能な正規HTTP環境で固定URLからダウンロードし、SHA-256/GLBヘッダ/VRM 0.xまたは1.0/埋込許諾/左右脚骨格を実検査。モデル別許諾に抵触する場合は商用使用可能な別モデルを探索。追加課金・Actionsは不要。
