# 火山方舟 Skills 分发包安装脚本 (Windows PowerShell)
param(
  [string]$TargetSkillsDir = ""
)

$ErrorActionPreference = "Stop"

$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$Src = Join-Path $ScriptDir "skills"
$HomeDir = $env:USERPROFILE

$SkillNames = @(
  "ark-docs-assistant",
  "ark-docs-reader",
  "ark-model-benchmark",
  "sd2-pe",
  "sd25-pe",
  "seed-audio-1-5-pe"
)

$Candidates = @(
  (Join-Path $HomeDir ".workbuddy\skills"),
  (Join-Path $HomeDir ".claude\skills"),
  (Join-Path $HomeDir ".codex\skills"),
  (Join-Path $HomeDir ".cursor\skills")
)

if (-not (Test-Path $Src)) {
  Write-Error "ERROR: skills source directory not found: $Src"
  exit 1
}

foreach ($name in $SkillNames) {
  $skillMd = Join-Path (Join-Path $Src $name) "SKILL.md"
  if (-not (Test-Path $skillMd)) {
    Write-Error "ERROR: missing skill: $skillMd"
    exit 1
  }
}

if ($TargetSkillsDir) {
  $Targets = @($TargetSkillsDir)
} else {
  $Targets = @()
  foreach ($candidate in $Candidates) {
    $parent = Split-Path -Parent $candidate
    if (Test-Path $parent) {
      $Targets += $candidate
    }
  }
  if ($Targets.Count -eq 0) {
    Write-Error "ERROR: no known Agent skills directory found. Pass -TargetSkillsDir explicitly."
    exit 1
  }
}

foreach ($target in $Targets) {
  if (-not (Test-Path $target)) {
    New-Item -ItemType Directory -Path $target -Force | Out-Null
  }
  Write-Output "Installing to: $target"
  foreach ($name in $SkillNames) {
    $dest = Join-Path $target $name
    if (Test-Path $dest) {
      Remove-Item -LiteralPath $dest -Recurse -Force
    }
    Copy-Item -LiteralPath (Join-Path $Src $name) -Destination $dest -Recurse -Force
    Write-Output "  + $name"
  }
}

Write-Output ""
Write-Output "Done. Restart your AI Agent session to load the skills."
