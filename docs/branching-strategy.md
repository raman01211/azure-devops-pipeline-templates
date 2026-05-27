# Branching Strategy

This repository follows **GitHub Flow** with release branches for production deployments.

## Branches

| Branch | Purpose | Pipeline Trigger |
|--------|---------|-----------------|
| `main` | Production-ready code | CI + CD deploy to prod |
| `develop` | Integration branch | CI build + deploy to dev |
| `feature/*` | Feature development | CI build only |
| `release/*` | Release preparation | CI + deploy to staging |
| `hotfix/*` | Urgent production fixes | CI + deploy to staging + prod |

## Workflow

### Feature Development

```
feature/my-feature → develop → main
```

1. Create feature branch from `develop`
2. Implement and commit with conventional commits
3. Open PR to `develop` — CI build runs automatically
4. After review, squash-merge to `develop`
5. CI builds and deploys to dev environment

### Release Process

```
develop → release/v1.x.x → main
```

1. Create `release/v1.x.x` from `develop`
2. Run full CI + deploy to staging
3. Perform QA and regression tests
4. Open PR from `release/v1.x.x` to `main`
5. After approval, merge to `main`
6. CI runs security scans + deploy to production
7. Tag release: `git tag v1.x.x && git push --tags`

### Hotfix Process

```
main → hotfix/urgent-fix → main
```

1. Create `hotfix/urgent-fix` from `main`
2. Fix and commit
3. CI build + deploy directly to staging and prod
4. Merge to `main` and `develop`

## Pipeline Triggers by Branch

| Pipeline | `main` | `develop` | `feature/*` | `release/*` | `hotfix/*` |
|----------|--------|-----------|-------------|-------------|------------|
| CI Build | ✓ | ✓ | ✓ | ✓ | ✓ |
| CD Deploy | prod | dev | — | staging | staging+prod |
| Terraform | apply | plan | — | plan | apply |
| Docker Build | push | push | — | push | push |
| Security Scan | full | sast | sast | full | full |
| GitOps Sync | ✓ | — | — | ✓ | ✓ |

## Commit Convention

```
<type>(<scope>): <description>
```

- `feat` — New feature
- `fix` — Bug fix
- `chore` — Maintenance
- `docs` — Documentation
- `ci` — Pipeline changes
- `security` — Security fix
- `infra` — Terraform/infrastructure changes

## Tagging

Use semantic versioning:

```bash
git tag -a v1.2.3 -m "v1.2.3: Release description"
git push origin v1.2.3
```

Tags trigger the release pipeline with full deployment.
