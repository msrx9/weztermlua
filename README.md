# weztermLua

このリポジトリは WezTerm 設定ファイル `.wezterm.lua` を管理するためのものです。

## 1. シンボリックリンクで $HOME 配下に追加する方法

WezTerm は通常、`$HOME/.wezterm.lua` を読み込みます。
このリポジトリの設定を使うために、`$HOME` 配下へシンボリックリンクを作成します。

### PowerShell で作成

```powershell
New-Item -ItemType SymbolicLink -Path "$HOME\.wezterm.lua" -Target "D:\repo\weztermLua\.wezterm.lua" -Force
```

補足:
- "D:\repo\weztermLua\.wezterm.lua" は自身のパスに置き換えてください。


確認:

```powershell
Get-Item "$HOME\.wezterm.lua" | Format-List FullName, LinkType, Target
```


## 2. 追加したコマンドの説明

`.wezterm.lua` の `launch_menu` には以下のコマンドを登録しています。

- cmd
  - 実行内容: `cmd.exe`
  - 目的: 標準のコマンドプロンプトを開く

- PowerShell
  - 実行内容: `powershell.exe -NoLogo`
  - 目的: Windows PowerShell をロゴなしで起動

- PowerShell 7
  - 実行内容: `pwsh.exe -NoLogo`
  - 目的: PowerShell 7 をロゴなしで起動

- Git Bash
  - 実行内容: `C:\Program Files\Git\bin\bash.exe --login -i`
  - 目的: Git Bash をログインシェルとして起動

- cmd admin
  - 実行内容: `powershell.exe -NoProfile -Command "Start-Process wezterm-gui.exe -Verb RunAs -ArgumentList 'start','--','cmd.exe'"`
  - 目的: 管理者権限で新しい WezTerm を起動し、その中で `cmd.exe` を開始

- PowerShell admin
  - 実行内容: `powershell.exe -NoProfile -Command "Start-Process wezterm-gui.exe -Verb RunAs -ArgumentList 'start','--','powershell.exe','-NoLogo'"`
  - 目的: 管理者権限で新しい WezTerm を起動し、その中で PowerShell を開始

### 管理者メニューの動作ポイント

- `-Verb RunAs`
  - UAC 昇格でプロセスを管理者として実行します。

- `wezterm-gui.exe start -- ...`
  - 新しい WezTerm プロセスを起動し、`--` 以降のプログラム（`cmd.exe` など）をそのタブで実行します。
