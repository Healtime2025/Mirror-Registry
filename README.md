# Mirror Registry

**Status:** Foundational Registry  
**Version:** 0.1.0  
**Owner:** Prof Solly  
**Created:** 2026-07-08

Mirror Registry is the living catalogue of the Mirror ecosystem. It records every repository, subsystem, Alpha, Brick, API, integration, responsibility, and Constitution compliance status.

This repository exists so Mirror does not drift.

## Governance Authority

This repository is governed by **Mirror Governance v1** and must comply with:

- `MIRROR_GENESIS_CONSTITUTION.md`
- `GOVERNANCE_V1_DECLARATION.md`
- `REPOSITORY_COMPLIANCE_POLICY.md`

## Purpose

Mirror Registry answers five questions:

1. What repositories exist in the Mirror ecosystem?
2. Which subsystem owns each responsibility?
3. Which Alpha or Brick created each capability?
4. Which APIs and integrations are active?
5. Is each repository compliant with the Mirror Constitution?

## Folder Structure

```text
Mirror-Registry/
├── README.md
├── GOVERNANCE.md
├── MIRROR_REGISTRY_MANIFEST.md
├── registry/
│   ├── repositories.json
│   ├── repositories.csv
│   ├── subsystems.json
│   ├── alphas.json
│   ├── bricks.json
│   ├── apis.json
│   └── integrations.json
├── docs/
│   ├── REGISTRY_STANDARD.md
│   ├── REVIEW_PROCESS.md
│   ├── MIRROR_REGISTRY_ROADMAP.md
│   └── initial-inventory/
├── templates/
├── scripts/
└── .github/
```

## Current Registry Status

This first version is an **initial inventory**. Entries should be reviewed and updated during **Alpha 18 — System Reconciliation**.

## Constitution Rule

Every entry must have a single clear responsibility.

If a repository duplicates another repository's responsibility, it must be flagged for review.
