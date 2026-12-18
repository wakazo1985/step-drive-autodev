# 04 完成詳細ロードマップ（01収集中・公開未承認）
2026-12-18 要件改訂。正本 ROADMAP.md a5b51b9bf3451a931edee83c9e7b8c2da57763bc、GAME_REQUIREMENTS.md 7fe2d2c012bc32c3c94018611a7ba7d0be312a5b。Windows PCスタンドアロンゲームを対象とし、ブラウザゲーム・Webサイトでのプレイは対象外。01の合格までゲーム本体の制作・検証・配布は開始しない。過去のWeb用参照ソースと試験は履歴であり、Windows版の採用・合格には再評価が必要。
## 入力根拠
02/03計画はWindows PC向けに改訂中。01の実取得証拠と最新SHAを照合して確定する。
StepFever LICENSE blob ad2e4e0dd70d0134fa2692be492f7edc16a476d8 を再取得。MIT著作権・許諾文を配布物に保持。judgment-engine.ts blob 99c2830eb34a2bf10b7f3613c155074f9e408846 を再取得。素材の権利は別。
quality-methods.md blob e1929331faacbe78fc1b2f4c47198d76c98f813c のUnderPressure研究限定条件に従いゲーム配布物に含めない。
## Windows PC配布条件の候補（01で検証する）
- [Godot Windows出力](https://docs.godotengine.org/en/stable/tutorials/export/exporting_for_windows.html) はWindows実行ファイルとデータを出力する候補。UniVRM/Unityなど他のエンジンも比較し、採用エンジンと版、OS/GPU別の起動・推論の実証、追加課金なしの利用/配布条件を確認。
- [GitHub Releases](https://docs.github.com/en/repositories/releasing-projects-on-github/about-releases) はバイナリ配布の候補。実配布権限・容量制約・取得後のハッシュ一致・ランタイム同梱権利を確認。候補であり採用確定ではない。
- ユーザーの持込楽曲はPC内で扱い、そのファイルを無断配布しない。検証曲3曲/15生成譜面、VRM/SE/モデル/依存の個別再配布条件を区別し、配布を許諾されていない素材は同梱しない。
## 実行順（03合格後のみ）
|順|入力|実作業・成果候補|合格条件|
|---|---|---|---|
|1|03独立合格版commit、全試験ログ|版固定、配布対象一覧|未解消FAILなし、版一致|
|2|assets/manifest.json、依存lock、全権利原文|配布ファイル別権利・ハッシュ・容量・クレジット一覧|VRM/同梱検証曲/SE/生成譜面/モーション/AI重み/実行ランタイムの権利を個別確認し研究限定素材を除外|
|3|実ビルドと推論環境|Windows実行ファイル・依存・ローカルデータ保存先のパッケージ作成、クリーン環境起動・GPU/音声/入力機器・推論・音源/VRM読込の試験|開発環境なしで起動・実際の処理・必要ファイル・権利・容量・追加課金なしの要件に合格|
|4|承認済み配布方式と固定版|配布物のハッシュ、操作・インストール/アンインストールまたは展開手順、リリース記録|未承認Actions起動なし、秘密情報なし、配布物一致|
|5|配布実行ファイルと03独立入力|別Windows PCの起動、任意曲取込→5難易度譜面/AI振付生成→演奏、全画面、VRM差し替え、成功/MISS/再成功、再起動後データ再利用と全曲試験|03合格条件を配布PC版でも満たす。実機入力と映像・ログ、配布版のハッシュを保存|
|6|配布PC版試験結果|不具合修正・同一入力再試験・回帰・完成記録|独立判定とA照合、未検証をPASSにしない|
## 未確定
Windowsエンジン・対応OS/GPU・推論環境・実行ファイルビルド・実素材・独立試験・配布権限は01で確認する。04未着手。

## 2026-12-16 A追記：楽曲配布の権利・実体のゲート（04未着手）
- 検証用候補3曲 ep1/ep4/ep5 の音源生成コードと CC0 ライセンス原文を固定版で取得。音声ファイルは未生成・未検査であり、公開アセットとして採用済みではない。上流固定commit 0ec68c92558fe2cb3007d74b932ca0947bde3cb1、証拠 assets/manifest.json と research/licenses-and-compatibility.md を参照。
- 公開前は「生成実行・音声SHA256・長さ/BPM/拍・自動生成15譜面・曲別AI振付・帰属/派生素材・再配布権利・Windowsローカル音声読込」のチェックと、03の独立検証証拠の一致が必須。公開方式はまだ未確定であり、未許可Actions/追加課金/02～04実行を行わない。


## 過去のWeb向け調査・試験記録（歴史的証拠・現在の採用/作業指示ではない）
以前のブラウザ向け調査はユーザーの2026-12-18 PCゲーム指定により採用条件から外す。実行結果の履歴を保持する。旧URL試験をWindows配布版合格として使用しない。
### 過去のWeb公開候補
- https://docs.github.com/en/pages/getting-started-with-github-pages/github-pages-limits : 公開サイト1GB上限、月100GB帯域目安、商用SaaS等の制約。
- https://docs.github.com/en/pages/getting-started-with-github-pages/creating-a-github-pages-site : 静的配信、サーバー側Python非対応。
- https://github.com/game4automation/realvirtual-WEB/blob/main/doc-deploy.md : GLB外部配信のCORS、WASM MIME、サブパス、COOP/COEPの実装上の注意。
- https://elad12390.github.io/three-virtual-geometry/guide/cdn : HTTPS/localhostとモデル読込例。
- https://developers.meta.com/vr/documentation/web/web-hosting/ : HTTPS静的配信例。公開方式は候補であり採用未確定。

### 過去の試験記録
URL解決試験を functions.exec の new URL(input,base) で試みたが ReferenceError: URL is not defined。試験0件完了。当時の再試験予定はPC版の完成条件には適用しない。今回の保存は試験処理から分離して実施する。実HTTP・ブラウザ試験なし。
未取得のモデル・重み・音源・独立正解、実ビルド、公開権限、E合格は残件。04計画は部分制作であり01合格ではない。

### 過去のA再試験：URL API実行環境の修正
前回の ReferenceError は URL API が実行環境に存在しなかったため。Node.js の標準 URL API に変更し、実コマンド node -e で以下の3入力を検査。base=https://wakazo1985.github.io/step-drive-autodev/。
|入力|実出力|期待値一致|
|---|---|---|
|assets/a.vrm|https://wakazo1985.github.io/step-drive-autodev/assets/a.vrm|PASS|
|/assets/a.vrm|https://wakazo1985.github.io/assets/a.vrm|PASS|
|../a.vrm|https://wakazo1985.github.io/a.vrm|PASS|
3/3 PASS、終了コード0。後者2件はプロジェクト外へ解決される負例であり配信成功ではない。実HTTP/ブラウザ/ビルド未検証。Vite採用時は https://vite.dev/guide/build と https://ja.vite.dev/guide/static-deploy のbase設定、https://github.com/orgs/community/discussions/145772 の白画面事例を踏まえ、動的VRM・音源URLもビルド後に検査する。当時のWeb公開方式は現在対象外。





## 2026-12-18 A｜ネイティブ配布前提・権利追記（04未着手）
根拠: `research/coordination/source-collection/phase01-A/sources/godot-demo-projects-4.7-6ad6167/SOURCE_MANIFEST.json`、`research/coordination/source-collection/phase01-A/evidence/20261218-godot-native-audio.json`、担当A～Dの2026-12-18最新台帳（確認main 848fc7baedc84df14cefa8f5d81c5cdffedf1c9f）。
- Godot本体MIT・Windows exportは候補。上流デモのMIT原文と個別ファイルSHAを保存し、配布時は該当採用コード/エンジン/追加ライブラリの通知を維持する。Unity Personalは資格制限、UEには条件付きロイヤリティ。未採用のため課金/契約変更なし。
- テスト音声5ファイルは自作の2秒合成信号（破損テキスト・2形式のOgg含む）で研究用、実曲3件として数えない。デモのゲーム譜面・曲・画像は同梱しない。ユーザー持込音源はローカル扱い。
- Windowsクリーン環境で音源異常処理と再読込、VRM0/1/VRMA、実推論ランタイム/依存・モデル権利、操作・物理同期、ローカル保存、配布ファイル/依存ハッシュを実証した後にパッケージ手段を確定する。03未合格のためビルド配布/公開未実行。
