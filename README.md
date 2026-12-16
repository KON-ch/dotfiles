# Setup

## macOS

macOS 向けの開発環境、Zsh/Bash 設定、アプリケーションをセットアップします。

```sh
bash setup.sh
```

Homebrew が未導入の場合は導入し、Git、mise、Codex CLI をインストールします。Git の依存パッケージは Homebrew が導入します。

`~/.zshrc`、`~/.bash_profile`、`~/.bashrc`、`~/.shellrc` が存在しない場合は、このリポジトリ内の対応するファイルへのシンボリックリンクを作成します。Git・Docker のエイリアスと関数は `.shellrc` で共有します。既存ファイルは変更しません。

## Linux

このリポジトリをクローンしたディレクトリで `install.sh` を実行し、シェル設定を適用します。

```sh
bash install.sh
```

Git や Codex CLI など、使うツールは環境に合わせて別途インストールします。

## RubyMine Dev Container

コンテナ内のターミナルで dotfiles をクローンし、`install.sh` を実行します。クローン済みの場合は、そのディレクトリの `install.sh` を実行してください。

```sh
git clone git@github.com:KON-ch/dotfiles.git "$HOME/dotfiles"
bash "$HOME/dotfiles/install.sh"
```

`install.sh` はコンテナ内の `$HOME` 直下に `.bashrc`、`.bash_profile`、`.shellrc`、`.zshrc` のシンボリックリンクを作ります。すでにクローン内の同じファイルを参照している場合はスキップし、それ以外の既存の設定は `.before-dotfiles` を付けた名前に退避します。

Bash は `~/.bashrc` から `~/.shellrc` を読み込みます。適用後はターミナルを開き直すか、Bash で `source "$HOME/.bashrc"` を実行します。`alias gs` で読み込みを確認できます。
