# dotfiles

tighug 個人用の dotfiles。主な対象環境は Windows 上の WSL2 (Ubuntu)、Karabiner のみ macOS 向け。

## Installation

```bash
curl -L raw.githubusercontent.com/tighug/dotfiles/main/install.sh | zsh
```

`.zshrc`、`.gitconfig`、`.vimrc`、`.config/`、`.zsh/`、`.claude/` 配下の設定を `$HOME` にシンボリックリンクする。

### Windows 側の Claude Code

Windows ネイティブの Claude Code にも同じ `.claude/` 配下の設定（`CLAUDE.md`、`settings.json`、`statusline.py`）を使わせるため、Windows 側にも Git Bash で clone して `install-windows.sh` を実行する。Windows の開発者モードを有効にするか、Git Bash を管理者として起動しておく必要がある。

```bash
# Git Bash で実行する
git clone https://github.com/tighug/dotfiles.git ~/dotfiles
bash ~/dotfiles/install-windows.sh
```

WSL 側と Windows 側の clone は別物なので、片方で push したらもう片方で `git pull` する。

## 管理対象外のファイル

`.wezterm.lua` はこのリポジトリの管理対象外で、Windows ホスト側 (`C:\Users\<user>\.wezterm.lua`) へ手動で配置する必要がある。

## 設定変更の反映

シンボリックリンク経由のため、ファイルを編集すると即座に反映される。ただし zsh のみ `source ~/.zshrc` または新しいシェルの起動が必要。

## License

[MIT](./LICENSE)
