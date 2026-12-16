# 04 完成詳細ロードマップ（01収集中・公開未承認）
2026-12-16 A。正本 ROADMAP.md 9ed58df06c531c5ab382bed6e9f5977aca71c9bb、GAME_REQUIREMENTS.md c72bf6475fd8db5e23f8f386c0bb5fcab0822114。03合格まで公開禁止。
## 入力根拠
02計画 blob 6e6d3ebc13f601ed0651e21ed872cc0d8d02751b、03計画 blob 90383d2e84e161ee213f01e5fcfe2508718a7a82。いずれも部分成果。
StepFever LICENSE blob ad2e4e0dd70d0134fa2692be492f7edc16a476d8 を再取得。MIT著作権・許諾文を配布物に保持。judgment-engine.ts blob 99c2830eb34a2bf10b7f3613c155074f9e408846 を再取得。素材の権利は別。
quality-methods.md blob e1929331faacbe78fc1b2f4c47198d76c98f813c のUnderPressure研究限定条件に従いゲーム配布物に含めない。
## 2026-12-16公開条件調査
- https://docs.github.com/en/pages/getting-started-with-github-pages/github-pages-limits : 公開サイト1GB上限、月100GB帯域目安、商用SaaS等の制約。
- https://docs.github.com/en/pages/getting-started-with-github-pages/creating-a-github-pages-site : 静的配信、サーバー側Python非対応。
- https://github.com/game4automation/realvirtual-WEB/blob/main/doc-deploy.md : GLB外部配信のCORS、WASM MIME、サブパス、COOP/COEPの実装上の注意。
- https://elad12390.github.io/three-virtual-geometry/guide/cdn : HTTPS/localhostとモデル読込例。
- https://developers.meta.com/vr/documentation/web/web-hosting/ : HTTPS静的配信例。公開方式は候補であり採用未確定。
## 実行順（03合格後のみ）
|順|入力|実作業・成果候補|合格条件|
|---|---|---|---|
|1|03独立合格版commit、全試験ログ|版固定、配布対象一覧|未解消FAILなし、版一致|
|2|assets/manifest.json、依存lock、全権利原文|配布ファイル別権利・ハッシュ・容量・クレジット一覧|VRM/音源3曲/SE/15譜面/モーション/AI重みの権利が個別に確認済み。研究限定素材を除外|
|3|実ビルドと推論環境|ローカル静的配信試験、候補ホスト比較|必要な推論がブラウザで成立、容量・HTTPS・MIME・CORS・必要ヘッダを満たす。追加課金なし。満たさなければ別の適法な候補を01で調査|
|4|承認済み公開方式、固定版|公開手順と復旧手順、公開URL・版記録|未承認Actions起動なし、秘密情報なし、配布物一致|
|5|公開URLと03独立入力|HTTP応答、アセット読込、全画面、4入力、全曲・全譜面、VRM差替え、成功/MISS/再成功、AI推論の実プレイ|03合格条件を公開環境でも満たす。実機入力と映像を保存。404/HTML誤応答/キャッシュ旧版を検出|
|6|公開試験結果|不具合修正・同一入力再試験・回帰・完成記録|独立判定とA照合、未検証をPASSにしない|
## 試験記録
URL解決試験を functions.exec の new URL(input,base) で試みたが ReferenceError: URL is not defined。試験0件完了。ブラウザ標準URL APIを使う実環境で再試験する。今回の保存は試験処理から分離して実施する。実HTTP・ブラウザ試験なし。
未取得のモデル・重み・音源・独立正解、実ビルド、公開権限、E合格は残件。04計画は部分制作であり01合格ではない。

## A再試験：URL API実行環境の修正
前回の ReferenceError は URL API が実行環境に存在しなかったため。Node.js の標準 URL API に変更し、実コマンド node -e で以下の3入力を検査。base=https://wakazo1985.github.io/step-drive-autodev/。
|入力|実出力|期待値一致|
|---|---|---|
|assets/a.vrm|https://wakazo1985.github.io/step-drive-autodev/assets/a.vrm|PASS|
|/assets/a.vrm|https://wakazo1985.github.io/assets/a.vrm|PASS|
|../a.vrm|https://wakazo1985.github.io/a.vrm|PASS|
3/3 PASS、終了コード0。後者2件はプロジェクト外へ解決される負例であり配信成功ではない。実HTTP/ブラウザ/ビルド未検証。Vite採用時は https://vite.dev/guide/build と https://ja.vite.dev/guide/static-deploy のbase設定、https://github.com/orgs/community/discussions/145772 の白画面事例を踏まえ、動的VRM・音源URLもビルド後に検査する。公開方式は未確定。


## 2026-12-16 A追記：楽曲配布の権利・実体のゲート（04未着手）
- 同梱候補3曲 ep1/ep4/ep5 の音源生成コードと CC0 ライセンス原文を固定版で取得。音声ファイルは未生成・未検査であり、公開アセットとして採用済みではない。上流固定commit 0ec68c92558fe2cb3007d74b932ca0947bde3cb1、証拠 assets/manifest.json と research/licenses-and-compatibility.md を参照。
- 公開前は「生成実行・音声SHA256・長さ/BPM/拍・15譜面・帰属/派生素材・再配布権利・HTTP音声読込」のチェックと、03の独立検証証拠の一致が必須。公開方式はまだ未確定であり、未許可Actions/追加課金/02～04実行を行わない。
