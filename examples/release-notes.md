# Release Notes - v{{VERSION}}

## Release Date
{{DATE}}

## Overview
Brief description of this release.

## Changes
### Features
- Feature 1: Description
- Feature 2: Description

### Bug Fixes
- Fix 1: Description
- Fix 2: Description

### Security
- Security improvement 1
- Security improvement 2

## Deployment Steps
1. Verify CI pipeline passes
2. Approve deployment to staging
3. Run smoke tests on staging
4. Approve deployment to production
5. Verify GitOps sync status
6. Run post-deployment validation

## Rollback Plan
1. Revert to previous stable image tag
2. Trigger GitOps sync
3. Verify rollback in production

## Dependencies
- **Terraform**: v1.5.7
- **Docker**: v24+
- **Kubernetes**: v1.28+

## Checklist
- [ ] CI pipeline green
- [ ] Security scan passed
- [ ] Terraform plan approved
- [ ] Staging deployment verified
- [ ] Production deployment approved
- [ ] GitOps synced
