# 開発環境

対象チェックアウトのルートで実行する。
Dev Containerを使う場合は、VS Codeの「Reopen in Container」で開き、コンテナ内のターミナルで同じコマンドを実行する。

```bash
python3 -m unittest discover -s tests
go version
node --version
go test ./...
go vet ./...
bash scripts/build.sh
```

Go 1.26、Node.js 24、Python 3、GitHub CLIを用意する。
ReleaseのCLI利用には開発ツールは不要。ソースからのCLIビルドにはGoが必要。Node.jsはブラウザ用アダプターの検証、Pythonは調査版の検証に使う。
Dev Container の起動やビルドにホストの認証情報は不要。GitHub CLI を使う場合はコンテナ内でログインする。

## アプリの構成方針

- 公開の `nhax-session-diff` は、Goの共通解析パッケージ、CLI、PagesのWeb画面を持つ。
- CLIとWebAssemblyから同じGoパッケージを使う。UIやファイル操作は共通解析から分離する。
- NHAXはブラウザ内またはCLIの実行環境で解析する。Pagesへ送信するAPIは設けない。
- Python実装は調査用の参照として保持し、Go実装の移行検証に使う。
  共通パッケージは `internal/nhax`、CLIは `cmd/nhax-diff`、ブラウザアダプターは `cmd/nhax-wasm`。
- 非公開の履歴リポジトリはNHAXと変更メモを管理する別リポジトリ。
- 履歴リポジトリのエージェントはCLIで比較し、その結果からコミットメッセージを作る。
  比較元は明示し、未検証の項目の意味や単位を推測しない。

Goのブラウザ向けビルドは `GOOS=js GOARCH=wasm` を使う。
[Go公式WebAssemblyガイド](https://go.dev/wiki/WebAssembly)を参照。

ブラウザアダプターは `nhaxParse(Uint8Array)` と
`nhaxCompare(beforeBytes, beforeSelector, afterBytes, afterSelector)` を公開し、
JSON文字列の `{result: ...}` または `{error: ...}` を返す。
CLIとの一致は `node scripts/check-wasm.cjs FILE BEFORE AFTER EXPECTED_JSON` で検証できる。

## Web版と配布

```bash
bash scripts/build.sh
npm ci
npx playwright install --with-deps chromium
npm run test:web
python3 -m http.server 5173 --directory dist/browser
```

ブラウザテストには生成した架空データだけを使う。`dist/browser/` がPagesの配信対象。
mainへのpushでテストとPagesデプロイが走る。PRではテストのみ実行する。

```bash
bash scripts/package-release.sh v0.1.0
```

Linux/Windowsのamd64/arm64をCGO無効でビルドし、アーカイブとSHA256SUMSを生成する。
`v*` タグのpushでReleaseワークフローが走る。LinuxとWindowsのamd64実行を検証してから公開する。
arm64はクロスビルドのみで、実機動作は未検証。
