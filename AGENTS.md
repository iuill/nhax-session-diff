# NHAX session diff

- 個人用のローカル解析ツール。元のNHAX、フィッティングソフトウェアのデータベース、補聴器には書き込まない。
- 実データと解析結果は `local-data/` に置き、コミットしない。
- 実ファイルで確認できた構造と仮説を区別する。NHAXがXMLやZIPであると決めつけない。
- メーカー固有の不透明なデータのバイト差分を、設定値の差分として表示しない。
- ユーザーの別名を自動で統合しない。異なるユーザーに属するセッションも明示的に選んで比較できる設計にする。
- 共通解析とCLIはGo、Pagesは同じ解析のWebAssembly版を使う構成にする。
- Python実装は調査用の参照。確認: `python3 -m unittest discover -s tests`。
- 開発はDev Container内またはGoが利用できる環境で行う。詳細は `docs/development.md`。
- Goの検証は `go test ./...` と `go vet ./...`。ビルドは `bash scripts/build.sh`。
- 公開文書は汎用的なNHAX比較ツールとして記述し、特定の機器・メーカー・フィッティングソフト名や個人環境の補助コマンドを記載しない。
- コミットメッセージは日本語で記述する。
- Dev Container の起動・ビルドにホストの認証情報を要求しない。GitHub CLI の認証が必要な場合は `docs/development.md` に従う。認証情報をリポジトリやイメージへコピーしない。
- `main` への push で GitHub Pages が公開されるため、PR のマージは明示的な依頼がある場合に限る。
