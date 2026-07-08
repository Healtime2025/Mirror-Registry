# Mirror Registry Standard

## Required Repository Fields

Every repository entry must include:

- `repoName`
- `displayName`
- `category`
- `subsystem`
- `singleResponsibility`
- `owner`
- `status`
- `constitutionCompliance`
- `riskLevel`
- `lastReviewed`
- `nextAction`
- `notes`

## Required Subsystem Fields

Every subsystem entry must include:

- `id`
- `name`
- `role`
- `responsibility`
- `owns`
- `mustNotOwn`
- `primaryRepositories`
- `status`

## Required API Fields

Every API entry must include:

- `route`
- `ownerSubsystem`
- `consumerSubsystems`
- `purpose`
- `status`
- `authRequired`
- `notes`

## Required Integration Fields

Every integration entry must include:

- `name`
- `source`
- `target`
- `purpose`
- `status`
- `riskLevel`
- `nextAction`

## Naming Standard

Use clear lowercase names for repo slugs where possible:

```text
mirror-governance
mirror-registry
mirror-genesis
mirror-news-intel
mirror-command
mirror-os
```

GitHub display names may use title case, but internal registry IDs should remain consistent.
