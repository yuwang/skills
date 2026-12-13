#!/usr/bin/env pwsh
<#
  把本仓库 skills/ 下的技能目录，以「目录联接 (Junction) / 符号链接」方式，
  链接到当前用户的 agent 技能目录，默认 ~/.agents/skills。

  - 仓库内更新技能，链接目标即时生效，无需复制。
  - Windows 用目录联接（Junction），无需管理员权限；macOS/Linux 用符号链接。
  - 新增技能目录后重新运行本脚本即可；已存在且有效的跳过，失效的会自动重建。
  - 目标目录可用环境变量 AGENTS_HOME 覆盖（默认 ~/.agents）。
#>
$ErrorActionPreference = 'Stop'

$src = Join-Path $PSScriptRoot 'skills'
if (-not (Test-Path -LiteralPath $src)) { throw "技能源目录不存在: $src" }

$homeDir = if ($HOME) { $HOME } elseif ($env:USERPROFILE) { $env:USERPROFILE } else { throw '无法确定用户主目录' }
$agentsHome = if ($env:AGENTS_HOME) { $env:AGENTS_HOME } else { Join-Path $homeDir '.agents' }
$dst = Join-Path $agentsHome 'skills'
New-Item -ItemType Directory -Force -Path $dst | Out-Null

$isWindowsOS = if ($null -ne $IsWindows) { $IsWindows } else { $env:OS -eq 'Windows_NT' }

function Remove-ReparsePoint([string]$path) {
    if ($isWindowsOS) { cmd /c rmdir "$path" | Out-Null }
    else { [System.IO.Directory]::Delete($path, $false) }
}

Get-ChildItem -Directory -LiteralPath $src | ForEach-Object {
    $name = $_.Name
    if (-not (Test-Path -LiteralPath (Join-Path $_.FullName 'SKILL.md'))) {
        Write-Host "[skip] $name (缺少 SKILL.md)"
        return
    }

    $link = Join-Path $dst $name
    $existing = Get-Item -LiteralPath $link -Force -ErrorAction SilentlyContinue
    if ($existing) {
        if ($existing.LinkType) {
            $tgt = $existing.Target
            if ($tgt -and (Test-Path -LiteralPath $tgt)) {
                Write-Host "[ok]   $name -> $tgt"
                return
            }
            Remove-ReparsePoint $link
            Write-Host "[fix]  $name 链接已失效，正在重建"
        } else {
            Write-Warning "[skip] $name : 目标已存在真实目录 $link"
            return
        }
    }

    $ok = $false
    try {
        if ($isWindowsOS) {
            cmd /c mklink /J "$link" "$($_.FullName)" | Out-Null
            $ok = ($LASTEXITCODE -eq 0)
        } else {
            New-Item -ItemType SymbolicLink -Path $link -Value $_.FullName -ErrorAction Stop | Out-Null
            $ok = $true
        }
    } catch { $ok = $false }

    if ($ok) { Write-Host "[link] $name -> $($_.FullName)" }
    else { Write-Warning "[fail] $name" }
}
