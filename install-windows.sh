#!/usr/bin/env bash
# Windows 側の Claude Code 設定を dotfiles へシンボリックリンクする（Git Bash 用）。
# ネイティブのシンボリックリンクを作るため、Windows の開発者モードを有効にするか、
# Git Bash を管理者として起動しておく必要がある。
set -euo pipefail

REPO="https://github.com/tighug/dotfiles.git"
DOTFILES="${HOME}/dotfiles"

# Git Bash の ln -s は既定でコピーになる。nativestrict はネイティブのリンクを作り、
# 作れないときはコピーせずに失敗する
export MSYS=winsymlinks:nativestrict

if ! command -v git >/dev/null 2>&1; then
    echo "Error: git is not found."
    exit 1
fi

[[ -d "${DOTFILES}" ]] || git clone "${REPO}" "${DOTFILES}"

echo -e "\nLinking..."
mkdir -p "${HOME}/.claude"
backup_suffix=".bak.$(date +%Y%m%d%H%M%S)"
claude_items=(".claude/statusline.py" ".claude/CLAUDE.md" ".claude/settings.json")
for i in "${claude_items[@]}"; do
    target="${HOME}/$i"
    if [[ -e "${target}" && ! -L "${target}" ]]; then
        echo "Backing up existing ${target} to ${target}${backup_suffix}"
        mv "${target}" "${target}${backup_suffix}"
    fi
    rm -f "${target}"
    ln -sv "${DOTFILES}/$i" "${target}"
done

echo -e "\nDone. Restart Claude Code to apply."
