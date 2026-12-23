# 担当B｜取得物の利用区分（2026-12-23 整理）

Windows PC版の工程01。ゲーム本体制作前。**候補の収集と採用・動作合格は別。** 正本と合格基準・タスク設定は変更しない。

## 制作・検証時に先に見る

| 区分 | 現在の実ファイル | 使用先 / 未検証 |
|---|---|---|
| [assets/](assets/) | 60件（BVH34、GLB15、VRMA2、VRM1、権利・目録8） | 実モーション51本。独立振付数ではない。VRMへの変換、拍、接地、操作切替は未合格。 |
| [sources/edge-17c34286/](sources/edge-17c34286/) | 31件 | EDGE原典。Windows実推論・依存未検証。 |
| [sources/edge-aistpp-4d8440e/](sources/edge-aistpp-4d8440e/) | 7件 | MIT表記の変換重み・設定・再取得手順。198MBの実重みは一時環境で検査したがGitHubに存在しない。音響フロントエンド・対応ランタイム・利用条件未確定。 |
| [sources/univrm-v0.131.4/](sources/univrm-v0.131.4/) | 13件 | VRM0/1・VRMA・Unity向け候補を1フォルダに統合。全依存/Windows Player未検証。 |
| [sources/godot-vrm-e15199f98006/](sources/godot-vrm-e15199f98006/) | 4件 | Windows向けエンジン候補比較。VRMAの42byteスタブは未実装の反証で、使用可能コードに数えない。 |
| [sources/unity-standalone-file-browser-04a5d49ed254/](sources/unity-standalone-file-browser-04a5d49ed254/) | 8件 | Windowsファイル選択候補。依存DLL本体・実機未検証。 |
| [sources/meshoptimizer-v0.22/](sources/meshoptimizer-v0.22/) | 4件 | GLB圧縮検査で使ったデコーダ・検査用原典。Windows採用確定ではない。 |
| [fixtures/](fixtures/) | 1件 | Polybot骨格検査用。 |
| [evidence/](evidence/) | 18件 | 実取得・検査・失敗・自動実行診断・実操作ログ。**削除しない。** |

## 制作候補から分離（参考用。実行・製品同梱しない）

- 旧ブラウザ参考19件を現行mainから削除（[旧固定版](https://github.com/wakazo1985/step-drive-autodev/tree/d7346f1f854a11374c1ec07b64c52ec50fe6c17d/research/coordination/source-collection/phase01-B/reference/web)、[共通削除記録](../CLEANUP_20261223.md)）。遷移/揺れの過去試験・失敗ログは保持。
- [reference/ai-blocked/](reference/ai-blocked/)：TeMuDance 28件。MITの実コードは保存するが、学習済み重み・利用許諾未確認のためAIモデル取得済み/製品採用と数えない。
- 同一SHAでも別ライブラリの必須初期化ファイルやライセンスは削除しない。クリップは別テイクも保持。

## 整理履歴・参照先

整理前固定commit：[801c21c19f9197abe13935dd860f4e8e3e560a65](https://github.com/wakazo1985/step-drive-autodev/tree/801c21c19f9197abe13935dd860f4e8e3e560a65/research/coordination/source-collection/phase01-B)。過去の台帳・証拠中の旧パスは当時の記録として保存している。

| 整理前 | 現在 |
|---|---|
| `sources/univrm-0.131.4/` | [`sources/univrm-v0.131.4/`](sources/univrm-v0.131.4/) |
| `sources/three-r180/` | [履歴参照](https://github.com/wakazo1985/step-drive-autodev/tree/d7346f1f854a11374c1ec07b64c52ec50fe6c17d/research/coordination/source-collection/phase01-B/reference/web/three-r180) |
| `sources/three-vrm-3.4.2-springbone/` | [履歴参照](https://github.com/wakazo1985/step-drive-autodev/tree/d7346f1f854a11374c1ec07b64c52ec50fe6c17d/research/coordination/source-collection/phase01-B/reference/web/three-vrm-3.4.2-springbone) |
| `sources/temudance-b278116f/` | [`reference/ai-blocked/temudance-b278116f/`](reference/ai-blocked/temudance-b278116f/) |

UniVRMは旧フォルダ5件を原典固定commit `efd20f62f1bf0ac3fcc34de1e497324c5197d146` と5/5照合。完全一致の2件を重複除去、固有3件を無改変で統合。別製品の同一内容ファイルはそれぞれの依存・許諾を保つ。

実ファイルのSHA/bytes・未取得／残件：[collection-state.json](collection-state.json)。取得の履歴：[phase01-B.md](../phase01-B.md)。

工程01未合格。次は新規ダンス実素材・AI重み追加、音響フロントエンド、固定依存/Windows推論・VRMリターゲット検証。

2026-12-23 共通整理：旧Web参考19件のみ現行treeから除去。実モーション51本、AI候補、未確定モデル代替、ネイティブVRM候補、検証証拠は維持。
