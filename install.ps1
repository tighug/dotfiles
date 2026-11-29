# Windows 側の Claude Code 設定を dotfiles へシンボリックリンクする。
# シンボリックリンクの作成には、開発者モードを有効にした PowerShell 7 か、
# 管理者として起動した PowerShell が必要。
$ErrorActionPreference = 'Stop'

$Repo = 'https://github.com/tighug/dotfiles.git'
$Dotfiles = Join-Path $HOME 'dotfiles'

if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    throw 'git is not found.'
}

if (-not (Test-Path -LiteralPath $Dotfiles)) {
    git clone $Repo $Dotfiles
    if ($LASTEXITCODE -ne 0) { throw 'git clone failed.' }
}

$ClaudeDir = Join-Path $HOME '.claude'
New-Item -ItemType Directory -Force -Path $ClaudeDir | Out-Null

$Items = @('statusline.py', 'CLAUDE.md', 'settings.json')
$BackupSuffix = '.bak.' + (Get-Date -Format 'yyyyMMddHHmmss')

Write-Host "`nLinking..."
foreach ($Item in $Items) {
    $Target = Join-Path $ClaudeDir $Item
    $Source = Join-Path $Dotfiles (Join-Path '.claude' $Item)

    $Existing = Get-Item -LiteralPath $Target -Force -ErrorAction SilentlyContinue
    if ($Existing) {
        if ($Existing.LinkType -eq 'SymbolicLink') {
            Remove-Item -LiteralPath $Target -Force
        } else {
            Write-Host "Backing up existing $Target to $Target$BackupSuffix"
            Move-Item -LiteralPath $Target -Destination "$Target$BackupSuffix"
        }
    }

    New-Item -ItemType SymbolicLink -Path $Target -Target $Source | Out-Null
    Write-Host "$Target -> $Source"
}

Write-Host "`nDone. Restart Claude Code to apply."
