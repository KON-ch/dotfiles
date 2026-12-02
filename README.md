# Setup

macOS 向けの開発環境、Zsh/Bash 設定、アプリケーションをセットアップします。

```sh
bash setup.sh
```

Homebrew が未導入の場合は導入し、Git、Docker Desktop、Google Chrome、Visual Studio Code、Firefox、Microsoft Edge、Zoom をインストールします。

`~/.zshrc`、`~/.bash_profile`、`~/.bashrc`、`~/.shellrc` が存在しない場合は、このリポジトリ内の対応するファイルへのシンボリックリンクを作成します。Git・Docker のエイリアスと関数は `.shellrc` で共有します。既存ファイルは変更しません。
