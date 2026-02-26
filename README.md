# XPII Workflows (AXIOM HIVE)

Authorship & attribution remain with **Nicholas Michael Grossi / Alexis M Adams**.

## What this repository is
This repository is a documentation-first, governance-first workspace for **XPII / AXIOM HIVE** publishing operations.
It contains the canonical workflow, templates, and compliance gates used to create and publish content with:
- Strategic intent before creation
- Quality and accessibility checks before publishing
- Measurable outcomes and a closed-loop optimization cycle after publishing

## The core system: PCAW
**PCAW (Pre-Publishing Content Analysis Workflow)** is a gate-controlled lifecycle:
1. Strategic “Why”
2. Blueprint / build plan
3. Quality control & compliance (pre-publish audit)
4. Launch execution
5. Performance analysis
6. Tweak / feedback loop

If any gate fails, the asset is revised or scrapped. No “random posting.”

## Quickstart (Operator)
1. Read the SOP: `docs/PCAW_SOP.md`
2. Use the templates: `docs/TEMPLATES.md`
3. For a public, end-to-end example: `docs/AXIOM_HIVE_POWER_WORKFLOW_EXAMPLE.md`
4. Long-form primitive article: `docs/CAPABILITY_LATTICE.md`
5. AI safety architecture framework: `docs/AI_LOGIC_ARCHITECTURE_VECTORS.md`
6. Agent card (will-less engine): `docs/AGENT_CARD_WILL_LESS_ARTIFACT_ENGINE.md`
7. Prompt engineering framework: `docs/LEX_SCHOOL_PHILOSOPHICAL_GRAMMAR.md`

## Working apps
This repo includes a minimal working app (PowerShell CLI) that makes parts of the workflow executable.

- CLI entrypoint: `apps/axiom-hive-cli/axiom.ps1`
- CLI usage: `apps/axiom-hive-cli/README.md`

Run (from repo root):

```powershell
powershell -ExecutionPolicy Bypass -File apps/axiom-hive-cli/axiom.ps1 help
```

## Repository structure
- `apps/` — working apps (currently: PowerShell CLI)
- `docs/` — workflow documents and templates
- `examples/` — sample inputs for the apps
- `.github/` — issue and PR templates
- `SECURITY.md` — security policy and reporting
- `CONTRIBUTING.md` — contribution and review rules
- `CODE_OF_CONDUCT.md` — community conduct expectations

## Operating principles
- **Human-in-the-loop control is mandatory.**
- **Risk is not an option.** If licensing, permissions, accessibility, or claim validity is uncertain, pause and resolve before publishing.
- Prefer measurable objectives and verifiable proof.

## License
See `LICENSE`.
