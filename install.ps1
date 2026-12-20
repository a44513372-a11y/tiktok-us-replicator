$ErrorActionPreference = "Stop"
$srcSkill = Join-Path $PSScriptRoot "skills\tiktok-us-replicator"
$agentsDir = Join-Path $HOME ".agents\skills"
New-Item -ItemType Directory -Force -Path $agentsDir | Out-Null
$linkPath = Join-Path $agentsDir "tiktok-us-replicator"
if (Test-Path $linkPath) { Remove-Item $linkPath -Recurse -Force }
New-Item -ItemType Junction -Path $linkPath -Target $srcSkill | Out-Null
Write-Host "Installed tiktok-us-replicator junction at $linkPath"
