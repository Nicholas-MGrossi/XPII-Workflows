# AXIOM HIVE CLI (PowerShell)

This is a minimal **working app** implemented in PowerShell 5.1+.

## Run
From the repo root:

```powershell
powershell -ExecutionPolicy Bypass -File apps/axiom-hive-cli/axiom.ps1 help
```

## PCAW brief
Create a PCAW brief template:

```powershell
powershell -ExecutionPolicy Bypass -File apps/axiom-hive-cli/axiom.ps1 pcaw init -OutFile examples/brief.json
```

Validate a PCAW brief:

```powershell
powershell -ExecutionPolicy Bypass -File apps/axiom-hive-cli/axiom.ps1 pcaw check -File examples/brief.json
```

## Vectors
De-anthropomorphization lint (Vector 3):

```powershell
powershell -ExecutionPolicy Bypass -File apps/axiom-hive-cli/axiom.ps1 vectors lint-deanthro -File README.md
```

Abstention check (Vector 2):

```powershell
powershell -ExecutionPolicy Bypass -File apps/axiom-hive-cli/axiom.ps1 vectors abstain -Confidence 0.72 -Threshold 0.85
```

Exit codes:
- `0` pass
- `2` fail
- `3` abstention triggered
