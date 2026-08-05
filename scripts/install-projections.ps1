param(
  [Parameter(Mandatory = $true)]
  [string]$Target,

  [ValidateSet("codex", "claude", "cursor", "trae", "all")]
  [string]$Agent = "all",

  [switch]$Force
)

$ErrorActionPreference = "Stop"

$skillRoot = Resolve-Path (Join-Path $PSScriptRoot "..")
$targetRoot = Resolve-Path $Target
$targetSkill = Join-Path $targetRoot "vibecodingskill"

$projectionMap = @{
  codex  = @{ Source = "AGENTS.md";     Destination = "AGENTS.md" }
  claude = @{ Source = "CLAUDE.md";     Destination = "CLAUDE.md" }
  cursor = @{ Source = ".cursorrules";  Destination = ".cursorrules" }
  trae   = @{ Source = "TRAE.md";       Destination = "TRAE.md" }
}

function Copy-PathChecked {
  param(
    [string]$From,
    [string]$To
  )

  if ((Test-Path $To) -and -not $Force) {
    throw "Refusing to overwrite existing path: $To. Re-run with -Force to replace it."
  }

  $parent = Split-Path -Parent $To
  if ($parent -and -not (Test-Path $parent)) {
    New-Item -ItemType Directory -Path $parent | Out-Null
  }

  Copy-Item -LiteralPath $From -Destination $To -Recurse -Force:$Force
}

if ((Test-Path $targetSkill) -and -not $Force) {
  throw "Target already has vibecodingskill/: $targetSkill. Re-run with -Force to refresh it."
}

if (Test-Path $targetSkill) {
  Remove-Item -LiteralPath $targetSkill -Recurse -Force
}

New-Item -ItemType Directory -Path $targetSkill | Out-Null

foreach ($name in @("SKILL.md", "core", "context", "triggers")) {
  Copy-Item -LiteralPath (Join-Path $skillRoot $name) -Destination (Join-Path $targetSkill $name) -Recurse -Force
}

$agents = if ($Agent -eq "all") { @("codex", "claude", "cursor", "trae") } else { @($Agent) }

foreach ($agentName in $agents) {
  $entry = $projectionMap[$agentName]
  $from = Join-Path (Join-Path $skillRoot "projections") $entry.Source
  $to = Join-Path $targetRoot $entry.Destination
  Copy-PathChecked -From $from -To $to
  Write-Output "Installed $agentName projection: $to"
}

$corePath = Join-Path $targetSkill "SKILL.md"
if (-not (Test-Path $corePath)) {
  throw "Install failed: core skill not found at $corePath"
}

Write-Output "Installed core skill: $corePath"
Write-Output "Activation path inside projections: vibecodingskill/SKILL.md"
