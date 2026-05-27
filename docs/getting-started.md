# Getting Started with Azure DevOps Pipeline Templates

## Prerequisites

1. **Azure DevOps Organization** - Create one at https://dev.azure.com
2. **GitHub Repository** - Your application code repository
3. **Service Connections** - Azure RM service connection for deployments
4. **Agent Pool** - Azure Pipelines hosted agents or self-hosted

## Installation

### Option 1: Import templates directly (recommended)

Add the following to your `azure-pipelines.yml`:

```yaml
resources:
  repositories:
    - repository: templates
      type: github
      name: raman01211/azure-devops-pipeline-templates
      ref: refs/tags/v1.0.0
      endpoint: github-connection

extends:
  template: pipelines/ci-build.yml@templates
  parameters:
    buildConfiguration: Release
    runSecurityScan: true
```

### Option 2: Copy templates into your repo

```bash
git subtree add --prefix=.azure/templates \
  https://github.com/raman01211/azure-devops-pipeline-templates.git main --squash
```

### Option 3: Use as a Git submodule

```bash
git submodule add https://github.com/raman01211/azure-devops-pipeline-templates.git .azure/templates
```

## Configuration

### Step 1: Create Variable Groups

```bash
./scripts/generate-variables.sh MyProject
```

### Step 2: Set Up Service Connection

```bash
./scripts/setup-service-connection.sh MyProject my-azure-connection
```

### Step 3: Create Your Pipeline

Copy and customize `examples/azure-pipelines.yml` to your repository root.

## Using Specific Templates

### CI Build Only
```yaml
resources:
  repositories:
    - repository: templates
      type: github
      name: raman01211/azure-devops-pipeline-templates
      endpoint: github-connection

stages:
  - template: pipelines/ci-build.yml@templates
    parameters:
      buildConfiguration: Release
```

### CD Deploy Only
```yaml
stages:
  - template: pipelines/cd-deploy.yml@templates
    parameters:
      environments:
        - name: dev
          autoApprove: true
        - name: prod
          autoApprove: false
```

## Validation

Validate your templates locally:

```bash
make validate-templates
# or
./scripts/validate-pipeline.sh
```

## Best Practices

- Pin template versions using git tags or commit SHAs
- Use variable groups for environment-specific configuration
- Enable approval gates for production deployments
- Run security scans on every build
- Store secrets in Azure Key Vault, not in YAML files
