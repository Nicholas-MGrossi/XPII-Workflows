# Security Policy

Authorship & attribution remain with **Nicholas Michael Grossi / Alexis M Adams**.

## Scope
This repository primarily contains documentation, templates, and operational workflow material.
Even so, security and privacy hygiene are mandatory because:
- documents can accidentally include sensitive information
- future automation and tooling may be added

## Reporting a vulnerability
If you discover a security issue (including accidental leakage of secrets or personal data), do not open a public issue.

Use one of these channels:
- Preferred: open a GitHub Security Advisory (if enabled)
- Otherwise: contact the maintainers privately

If you need an email-based channel, add it here:
- Security contact: <ADD-SECURITY-EMAIL-HERE>

## High-level threat model (documentation repos)
Common risks we explicitly defend against:
- Secret leakage (API keys, tokens, credentials) in docs, screenshots, or examples
- Personal data leakage (names, emails, addresses, IDs) in examples or attachments
- Supply chain risk through scripts or CI additions
- Malicious contributions attempting to embed unsafe instructions

## Hard rules
- Never commit secrets. Use environment variables and secret managers.
- Redact sensitive data in screenshots.
- Avoid publishing exploit details in issues/PRs; use private reporting.
- Keep examples non-sensitive and non-identifying.

## Recommended repo protections
- Enable secret scanning (platform-provided)
- Protect main branch (required reviews)
- Require signed commits (optional)
- Require status checks (lint/links) when CI exists

## Dependency / automation hygiene (future-proofing)
If this repo later adds scripts or automation:
- pin dependencies
- review third-party actions
- run least-privilege tokens
- avoid storing long-lived credentials
