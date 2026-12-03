# Installs the ultimate-design skill for Claude Code and/or Codex on Windows.
#
#   .\install.ps1                 # both tools, for your user (all projects)
#   .\install.ps1 -Claude         # Claude Code only
#   .\install.ps1 -Codex          # Codex only
#   .\install.ps1 -Project        # into the current repo instead of your user folder
#   .\install.ps1 -Uninstall      # remove it again
#   .\install.ps1 -Force          # replace a folder this script didn't create
#
# If scripts are blocked: powershell -ExecutionPolicy Bypass -File .\install.ps1

param(
  [switch]$Claude,
  [switch]$Codex,
  [switch]$Project,
  [switch]$Uninstall,
  [switch]$Force
)

$ErrorActionPreference = 'Stop'
$SkillName = 'ultimate-design'
$Src = Join-Path $PSScriptRoot "skills\$SkillName"
$Marker = '.ultimate-design'

if (-not $Claude -and -not $Codex) { $Claude = $true; $Codex = $true }

if (-not $Uninstall -and -not (Test-Path (Join-Path $Src 'SKILL.md'))) {
  Write-Error "Can't find $Src\SKILL.md. Run this script from inside the cloned repo."
}

$root = if ($Project) { (Get-Location).Path } else { $HOME }
$targets = @()
if ($Claude) { $targets += @{ Label = 'Claude Code'; Base = Join-Path $root '.claude\skills' } }
if ($Codex)  { $targets += @{ Label = 'Codex';       Base = Join-Path $root '.agents\skills' } }

$scope = if ($Project) { 'project' } else { 'user' }
$verb = if ($Uninstall) { 'uninstall' } else { 'install' }
Write-Host "ultimate-design: $verb ($scope scope)"

$failed = $false
foreach ($t in $targets) {
  $dest = Join-Path $t.Base $SkillName
  $ours = Test-Path (Join-Path $dest $Marker)

  if ($Uninstall) {
    if (-not (Test-Path $dest)) { Write-Host "  $($t.Label): not installed at $dest"; continue }
    if ($ours -or $Force) { Remove-Item $dest -Recurse -Force; Write-Host "  $($t.Label): removed $dest" }
    else { Write-Warning "  $($t.Label): $dest wasn't installed by this script. Use -Force to remove it anyway." }
    continue
  }

  if (Test-Path $dest) {
    if ($ours -or $Force) { Remove-Item $dest -Recurse -Force }
    else {
      Write-Warning "  $($t.Label): $dest already exists and wasn't installed by this script. Use -Force to replace it."
      $failed = $true; continue
    }
  }

  New-Item -ItemType Directory -Force -Path $t.Base | Out-Null
  Copy-Item $Src $dest -Recurse
  $evals = Join-Path $dest 'evals'
  if (Test-Path $evals) { Remove-Item $evals -Recurse -Force }  # test cases aren't part of the installed skill
  New-Item -ItemType File -Path (Join-Path $dest $Marker) | Out-Null
  Write-Host "  $($t.Label): installed -> $dest"

  foreach ($old in 'ux-motion', 'ui-principles', 'ui-principles-3', 'frontend-design-studio') {
    if (Test-Path (Join-Path $t.Base "$old\SKILL.md")) {
      Write-Host "    note: $($t.Base)\$old is also installed and covers the same ground. Consider removing it so the two don't compete."
    }
  }
}

if (-not $Uninstall -and -not $failed) {
  Write-Host ""
  Write-Host "Done. Claude Code picks it up right away; restart Codex to load it."
  Write-Host 'Call it explicitly with /ultimate-design (Claude Code) or $ultimate-design (Codex).'
}
if ($failed) { exit 1 }
