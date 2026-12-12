# Setup

## macOS

macOS 向けの開発環境、Zsh/Bash 設定、アプリケーションをセットアップします。

```sh
bash setup.sh
```

Homebrew が未導入の場合は導入し、Git と Codex CLI をインストールします。Git の依存パッケージは Homebrew が導入します。

`~/.zshrc`、`~/.bash_profile`、`~/.bashrc`、`~/.shellrc` が存在しない場合は、このリポジトリ内の対応するファイルへのシンボリックリンクを作成します。Git・Docker のエイリアスと関数は `.shellrc` で共有します。既存ファイルは変更しません。

## Linux（Debian / Ubuntu）

Zsh、Git、Codex CLI を導入します。一般ユーザーで実行すると、システムパッケージの導入に `sudo` を使います。Codex CLI は実行ユーザーの `~/.local/bin` に入ります。

```sh
bash setup-linux.sh
```

このリポジトリのシェル設定も使う場合は、続けて `bash install.sh` を実行してターミナルを開き直します。`.shellrc` が `~/.local/bin` を `PATH` に追加します。自分のシェル設定を使う場合は、その設定で `~/.local/bin` を `PATH` に追加してください。

## RubyMine Dev Container

コンテナ内のターミナルで dotfiles をクローンし、`install.sh` を実行します。クローン済みの場合は、そのディレクトリの `install.sh` を実行してください。

```sh
git clone git@github.com:KON-ch/dotfiles.git "$HOME/dotfiles"
bash "$HOME/dotfiles/setup-linux.sh"
bash "$HOME/dotfiles/install.sh"
```

`install.sh` はコンテナ内の `$HOME` 直下に `.bashrc`、`.bash_profile`、`.shellrc`、`.zshrc` のシンボリックリンクを作ります。すでにクローン内の同じファイルを参照している場合はスキップし、それ以外の既存の設定は `.before-dotfiles` を付けた名前に退避します。

Bash は `~/.bashrc` から `~/.shellrc` を読み込みます。適用後はターミナルを開き直すか、Bash で `source "$HOME/.bashrc"` を実行します。`alias gs` で読み込みを確認できます。
