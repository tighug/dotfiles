# dotfiles

tighug 個人用の dotfiles。主な対象環境は Windows 上の WSL2 (Ubuntu)、Karabiner のみ macOS 向け。

## Installation

```bash
curl -L raw.githubusercontent.com/tighug/dotfiles/main/install.sh | zsh
```

`.zshrc`、`.gitconfig`、`.vimrc`、`.config/`、`.zsh/`、`.claude/` 配下の設定を `$HOME` にシンボリックリンクする。

### Windows 側の Claude Code

Windows ネイティブの Claude Code にも同じ `.claude/` 配下の設定（`CLAUDE.md`、`settings.json`、`statusline.py`）を使わせるため、Windows 側にも clone して `install.ps1` を実行する。開発者モードを有効にした PowerShell 7 か、管理者として起動した PowerShell で実行する。

```powershell
git clone https://github.com/tighug/dotfiles.git $HOME\dotfiles
powershell -ExecutionPolicy Bypass -File $HOME\dotfiles\install.ps1
```

WSL 側と Windows 側の clone は別物なので、片方で push したらもう片方で `git pull` する。

## 管理対象外のファイル

`.wezterm.lua` はこのリポジトリの管理対象外で、Windows ホスト側 (`C:\Users\<user>\.wezterm.lua`) へ手動で配置する必要がある。

## 設定変更の反映

シンボリックリンク経由のため、ファイルを編集すると即座に反映される。ただし zsh のみ `source ~/.zshrc` または新しいシェルの起動が必要。

## License

[MIT](./LICENSE)
