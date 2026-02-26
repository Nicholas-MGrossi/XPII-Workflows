$ErrorActionPreference = 'Stop'

$gitCmd = 'C:\Program Files\Git\cmd\git.exe'
$ghExe  = 'C:\Program Files\GitHub CLI\gh.exe'

if (-not (Test-Path -LiteralPath $gitCmd)) {
  throw "Git not found at: $gitCmd"
}
if (-not (Test-Path -LiteralPath $ghExe)) {
  throw "GitHub CLI not found at: $ghExe"
}

# Ensure gh can find git on PATH.
$env:Path = 'C:\Program Files\Git\cmd;' + $env:Path

Write-Host 'Configuring git credential helper via GitHub CLI...'
& $ghExe auth setup-git

Write-Host 'Verifying gh authentication status...'
& $ghExe auth status

Write-Host 'Credential helper (repo-local, if set):'
& $gitCmd -C (Split-Path -Parent $PSScriptRoot) config --local --get credential.helper

Write-Host 'Credential helper (global, if set):'
& $gitCmd config --global --get credential.helper
