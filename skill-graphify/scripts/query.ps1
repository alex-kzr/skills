param(
    [Parameter(Mandatory = $true)]
    [string]$Question
)

$ErrorActionPreference = "Stop"

& bash (Join-Path $PSScriptRoot 'query.sh') $Question
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
