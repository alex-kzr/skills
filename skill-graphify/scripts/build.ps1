param(
    [Parameter(Mandatory = $true)]
    [string]$SkillsDir
)

$ErrorActionPreference = "Stop"

# Share junction-safe output placement and failure handling with Bash.
& bash (Join-Path $PSScriptRoot 'build.sh') $SkillsDir
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
