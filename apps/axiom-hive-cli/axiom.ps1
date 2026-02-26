[CmdletBinding()]
param(
  [Parameter(Position=0)]
  [string]$Command = 'help',

  [Parameter(Position=1)]
  [string]$Subcommand = '',

  [string]$File = '',
  [string]$OutFile = '',

  [double]$Confidence = [double]::NaN,
  [double]$Threshold = 0.85,

  [switch]$Json
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Write-Usage {
  Write-Host @"
AXIOM HIVE CLI (PowerShell)

Usage:
  powershell -ExecutionPolicy Bypass -File apps/axiom-hive-cli/axiom.ps1 <command> <subcommand> [options]

Commands:
  pcaw init   -OutFile <path>
  pcaw check  -File <path>

  vectors lint-deanthro -File <path>
  vectors abstain       -Confidence <0..1> [-Threshold <0..1>]

  help

Examples:
  powershell -ExecutionPolicy Bypass -File apps/axiom-hive-cli/axiom.ps1 pcaw init -OutFile examples/brief.json
  powershell -ExecutionPolicy Bypass -File apps/axiom-hive-cli/axiom.ps1 pcaw check -File examples/brief.json

  powershell -ExecutionPolicy Bypass -File apps/axiom-hive-cli/axiom.ps1 vectors lint-deanthro -File README.md
  powershell -ExecutionPolicy Bypass -File apps/axiom-hive-cli/axiom.ps1 vectors abstain -Confidence 0.72 -Threshold 0.85
"@
}

function Fail([string]$Message, [int]$Code = 2) {
  Write-Error $Message
  exit $Code
}

function Require-File([string]$Path) {
  if ([string]::IsNullOrWhiteSpace($Path)) {
    Fail "Missing -File."
  }
  if (-not (Test-Path -LiteralPath $Path)) {
    Fail "File not found: $Path"
  }
}

function Read-JsonFile([string]$Path) {
  $raw = Get-Content -LiteralPath $Path -Raw
  try {
    return ($raw | ConvertFrom-Json -ErrorAction Stop)
  } catch {
    Fail ("Invalid JSON in {0}: {1}" -f $Path, $_.Exception.Message)
  }
}

function Write-JsonFile([object]$Obj, [string]$Path) {
  $json = $Obj | ConvertTo-Json -Depth 20
  $dir = Split-Path -Parent $Path
  if (-not [string]::IsNullOrWhiteSpace($dir)) {
    New-Item -ItemType Directory -Force -Path $dir | Out-Null
  }
  Set-Content -LiteralPath $Path -Value $json -Encoding UTF8
}

function New-PcawBrief {
  param([string]$Path)

  if ([string]::IsNullOrWhiteSpace($Path)) {
    Fail "Missing -OutFile."
  }

  $brief = [ordered]@{
    title = ""
    objective_category = ""
    primary_kpi = ""
    secondary_kpis = @()
    audience = ""
    problem_statement = ""
    takeaway = ""
    angle = "teach|reframe|demonstrate|prove"
    format_platform = ""
    hook = ""
    outline = [ordered]@{
      hook = ""
      tension = ""
      shift = ""
      proof = ""
      cta = ""
    }
    cta = ""
    assets_needed = @()
    licensing_permissions_notes = ""
    publish_datetime = ""
    measurement_window = "1h|24h|72h|7d"
  }

  Write-JsonFile -Obj $brief -Path $Path
  Write-Host "Wrote PCAW brief template to: $Path"
}

function Test-PcawBrief {
  param([string]$Path)

  $obj = Read-JsonFile -Path $Path

  $requiredStrings = @(
    'title',
    'objective_category',
    'primary_kpi',
    'audience',
    'problem_statement',
    'takeaway',
    'format_platform',
    'hook',
    'cta'
  )

  $missing = @()
  foreach ($k in $requiredStrings) {
    if (-not ($obj.PSObject.Properties.Name -contains $k)) {
      $missing += $k
      continue
    }
    $v = [string]$obj.$k
    if ([string]::IsNullOrWhiteSpace($v)) {
      $missing += $k
    }
  }

  if ($missing.Count -gt 0) {
    Write-Host "PCAW CHECK: FAIL" -ForegroundColor Red
    Write-Host "Missing/empty fields:" -ForegroundColor Red
    $missing | Sort-Object -Unique | ForEach-Object { Write-Host "- $_" -ForegroundColor Red }
    exit 2
  }

  Write-Host "PCAW CHECK: PASS" -ForegroundColor Green
  exit 0
}

function Test-DeAnthropomorphization {
  param([string]$Path)

  $text = Get-Content -LiteralPath $Path -Raw

  # Minimal, explicit filter set (expand only when operator states additional patterns).
  $patterns = @(
    '\bI\b',
    "\bI'm\b",
    "\bI've\b",
    "\bI'd\b",
    '\bme\b',
    '\bmy\b',
    '\bmine\b',
    '\bwe\b',
    '\bus\b',
    '\bour\b',
    '\bours\b'
  )

  $hits = @()
  foreach ($p in $patterns) {
    if ($text -match $p) {
      $hits += $p
    }
  }

  if ($hits.Count -gt 0) {
    Write-Host "DE-ANTHRO LINT: FAIL" -ForegroundColor Yellow
    Write-Host "Matched patterns:" -ForegroundColor Yellow
    $hits | Sort-Object -Unique | ForEach-Object { Write-Host "- $_" -ForegroundColor Yellow }
    exit 2
  }

  Write-Host "DE-ANTHRO LINT: PASS" -ForegroundColor Green
  exit 0
}

function Invoke-Abstention {
  param([double]$Conf, [double]$Th)

  if ([double]::IsNaN($Conf)) {
    Fail "Missing -Confidence (0..1)."
  }
  if ($Conf -lt 0.0 -or $Conf -gt 1.0) {
    Fail "-Confidence must be within 0..1."
  }
  if ($Th -lt 0.0 -or $Th -gt 1.0) {
    Fail "-Threshold must be within 0..1."
  }

  if ($Conf -lt $Th) {
    Write-Host "ABSTENTION: TRIGGERED (confidence $Conf < threshold $Th)" -ForegroundColor Yellow
    exit 3
  }

  Write-Host "ABSTENTION: NOT TRIGGERED (confidence $Conf >= threshold $Th)" -ForegroundColor Green
  exit 0
}

switch ($Command.ToLowerInvariant()) {
  'help' {
    Write-Usage
    exit 0
  }

  'pcaw' {
    switch ($Subcommand.ToLowerInvariant()) {
      'init' {
        New-PcawBrief -Path $OutFile
      }
      'check' {
        Require-File -Path $File
        Test-PcawBrief -Path $File
      }
      default {
        Write-Usage
        Fail "Unknown pcaw subcommand: $Subcommand"
      }
    }
  }

  'vectors' {
    switch ($Subcommand.ToLowerInvariant()) {
      'lint-deanthro' {
        Require-File -Path $File
        Test-DeAnthropomorphization -Path $File
      }
      'abstain' {
        Invoke-Abstention -Conf $Confidence -Th $Threshold
      }
      default {
        Write-Usage
        Fail "Unknown vectors subcommand: $Subcommand"
      }
    }
  }

  default {
    Write-Usage
    Fail "Unknown command: $Command"
  }
}
