# Azure DevOps Pipeline Templates

![Azure DevOps](https://img.shields.io/badge/Azure%20DevOps-Pipeline-blue)
![Terraform](https://img.shields.io/badge/Terraform-Infrastructure-7B42BC)
![Docker](https://img.shields.io/badge/Docker-Container-2496ED)
![Security](https://img.shields.io/badge/Security-Scanned-brightgreen)

Production-grade reusable Azure DevOps YAML pipeline templates with security scanning, multi-stage deployment, Terraform, Docker, and GitOps integration.

## Features

- **CI Build** — .NET restore, build, test, and artifact publishing
- **CD Deploy** — Multi-stage deployment (dev → staging → prod) with approval gates
- **Infrastructure as Code** — Terraform plan/apply with remote state and manual approval
- **Docker Build & Push** — Multi-stage builds, ACR/ECR push, image scanning
- **GitOps Sync** — ArgoCD manifest updates, sync wait, and health verification
- **Security Scanning** — Checkmarx, SonarQube, Trivy, OPA, CredScan, Dependency Check
- **Reusable Step Templates** — Terraform, Docker, security, approval, and deploy steps
- **Scripts** — Pipeline validation, variable group generation, service connection setup

## Architecture

```
┌─────────────────────────────────────────────────────┐
│                   Source Control                     │
│                    (GitHub)                          │
└──────────┬──────────────────────────────────────────┘
           │ trigger
┌──────────▼──────────────────────────────────────────┐
│                   CI Pipeline                        │
│  ┌──────────┐  ┌──────────┐  ┌───────────────────┐  │
│  │  Build   ├──►│  Test   ├──►│  Security Scan    │  │
│  └──────────┘  └──────────┘  └───────────────────┘  │
│                           │                          │
│                    ┌──────▼──────┐                   │
│                    │   Publish   │                   │
│                    │  Artifacts  │                   │
│                    └─────────────┘                   │
└──────────┬──────────────────────────────────────────┘
           │ trigger (with approval)
┌──────────▼──────────────────────────────────────────┐
│                  CD Pipeline                         │
│  ┌──────────┐  ┌──────────┐  ┌───────────────────┐  │
│  │    Dev   ├──►│ Staging  ├──►│   Production     │  │
│  │ (auto)   │  │(approval)│  │  (approval)       │  │
│  └──────────┘  └──────────┘  └───────────────────┘  │
└─────────────────────────────────────────────────────┘
```

## Directory Structure

```
azure-devops-pipeline-templates/
├── pipelines/                  # Complete pipeline definitions
│   ├── ci-build.yml            # CI build pipeline
│   ├── cd-deploy.yml           # CD multi-stage deploy pipeline
│   ├── infra-pipeline.yml      # Terraform infrastructure pipeline
│   ├── docker-build.yml        # Docker build & push pipeline
│   ├── gitops-sync.yml         # GitOps sync via ArgoCD
│   └── security-scan.yml       # Security scan pipeline
├── templates/                  # Reusable step templates
│   ├── terraform-steps.yml     # Terraform init/plan/apply steps
│   ├── docker-steps.yml        # Docker build/push with buildx
│   ├── security-steps.yml      # Security scan tools
│   ├── approval-steps.yml      # Manual approval gates
│   └── deploy-steps.yml        # Kubernetes deploy (Helm/Kubectl)
├── scripts/                    # Utility scripts
│   ├── validate-pipeline.sh    # Validate YAML pipeline files
│   ├── generate-variables.sh   # Create Azure DevOps variable groups
│   └── setup-service-connection.sh  # Create Azure service connection
├── examples/                   # Example configurations
│   ├── azure-pipelines.yml     # Full end-to-end pipeline
│   ├── variable-groups.yml     # Variable group definitions
│   └── release-notes.md        # Release notes template
├── docs/                       # Documentation
│   ├── getting-started.md      # Step-by-step usage guide
│   └── branching-strategy.md   # Git branching strategy
├── Makefile                    # Automation targets
├── .gitignore                  # Git ignore rules
└── README.md                   # This file
```

## Prerequisites

- [Azure DevOps](https://dev.azure.com) organization and project
- [Terraform](https://www.terraform.io/) (v1.5+)
- [Docker](https://www.docker.com/) (v24+)
- Azure CLI (`az`) configured
- Service connections set up in Azure DevOps

## Quick Start

```bash
# Clone the repository
git clone https://github.com/raman01211/azure-devops-pipeline-templates.git

# Validate all pipeline templates
make validate-pipelines

# Lint all YAML files
make lint

# Run template validation scripts
./scripts/validate-pipeline.sh
```

## How to Use Templates

Reference templates from your `azure-pipelines.yml`:

```yaml
resources:
  repositories:
    - repository: templates
      type: github
      name: raman01211/azure-devops-pipeline-templates
      ref: refs/tags/v1.0.0
      endpoint: github-connection

stages:
  - template: pipelines/ci-build.yml@templates
    parameters:
      buildConfiguration: Release
```

## Template Reference

| Command / Target | Description |
|-----------------|-------------|
| `make validate-pipelines` | Validate all YAML pipeline files |
| `make lint` | Lint all YAML files with yamllint |
| `make test-templates` | Test template syntax with Azure CLI |
| `make clean` | Remove temporary/cache files |
| `scripts/validate-pipeline.sh` | Validate all pipeline YAML files |
| `scripts/generate-variables.sh` | Create Azure DevOps variable groups |
| `scripts/setup-service-connection.sh` | Set up Azure service connection |

## License

MIT
