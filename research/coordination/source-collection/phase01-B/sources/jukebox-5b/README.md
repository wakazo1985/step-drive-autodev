# STEP DRIVE｜01-B Jukebox 5B（EDGE音楽特徴抽出）
Jukeboxは音楽生成として使用せず、任意のローカル音源をEDGEの入力特徴（layer 66 / 4800次元 / 30 fps）に変換するための依存候補。EDGEの重みとは別の2ファイルが必要。

- [公式Jukebox固定版](https://github.com/openai/jukebox/tree/08efbbc1d4ed1a3cef96e08a931944c8b4d63bb3)
- [jukemirlib固定版・公式取得先](https://github.com/rodrigo-castellon/jukemirlib/blob/a91d87fcae0dd89085752421e794ea7e1b300735/jukemirlib/constants.py)
- [EDGE変換版モデルカード・SHA-256](https://huggingface.co/ZeyuLing/Motius-EDGE-AISTPP/blob/4d8440edeb35c6330c7a3997183fb2033f4cddf7/README.md)
- [元の利用規約](LICENSE): 非商用利用のみ。製品採用承認ではない。

| 実ファイル | バイト数 |
|---|---:|
| vqvae.pth.tar | 7,726,329 |
| prior_level_2.pth.tar | 10,288,727,721 |
| 合計 | 10,296,454,050 |

Windows PowerShellで `./download-verified.ps1` を実行すると、公式配布元から本体を取得し、ファイルサイズとSHA-256を照合する。既定の保存先は jukemirlib が使用するユーザーの `.cache/jukemirlib`。途中ファイルは再開できる。GitHubの公開リポジトリにはダウンロード手順と照合情報を収録し、実モデルのミラーはしない。

Git LFSはFree/Proで1ファイル2GB、最大のEnterpriseでも5GB。10.29GBの単一priorファイルはそのまま格納不能。追加費用禁止および非商用利用条件を維持。OS上の推論・EDGE連携・VRoid動作は未検証であり、工程01合格ではない。