# C｜01 正本不整合の実証（2026-12-16）
最新 ROADMAP.md blob 9ed58df06c531c5ab382bed6e9f5977aca71c9bb はゲーム本体の4工程（01調べる・集める→02制作→03検証→04完成）。旧システム用台帳・契約・研究記録を実行指示に使用しないと明記。
state/autodev-workboard.json blob dcb85e96578490dfad96f03dfdd02fb5d8c61aab と ops/automation-contract.md blob 47fd5bd8f95b982a8e98a9eef45a64999ab47395 は旧5工程・01-5・8機能の自動開発システムを指示。現行ROADMAPの成果物・合格条件と不一致。Cが旧8機能表を作成しても現行ゲームの01を満たさない。
GitHub Contents API fetch_file、ref main、対象 repo wakazo1985/step-drive-autodev の以下5件は全て NOT_FOUND HTTP 404: research/game-requirements-and-source-map.md, research/requirements-matrix.md, research/technical-evidence.md, assets/manifest.json, research/01-C-capability.md。アクセス可能な正本3件は取得成功。404は当該パスの取得失敗でありリポジトリ全体の接続障害ではない。
Aへの引継ぎ: 現行ROADMAPのゲーム01に対応する非競合の所有パスと割当を確定し、旧台帳・契約との矛盾を解消すること。Cは現行ゲームの要求→実取得→検証→公開条件の対応を担当可能。旧dance変更、工程移行、旧8機能表の作成は行わない。Eの独立判定は未実施。ゲーム素材の取得・試験は未実施。
