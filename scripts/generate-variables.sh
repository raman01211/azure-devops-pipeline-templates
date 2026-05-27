#!/usr/bin/env bash
set -euo pipefail

SCRIPTS_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPTS_DIR/.." && pwd)"

echo "Generating Azure DevOps Variable Groups..."
echo "==========================================="

if ! command -v az &> /dev/null; then
    echo "Error: Azure CLI is not installed."
    exit 1
fi

PROJECT="${1:-}"
if [ -z "$PROJECT" ]; then
    echo "Usage: $0 <azure-devops-project-name>"
    echo "Example: $0 MyProject"
    exit 1
fi

ORG="${AZURE_DEVOPS_ORG:-https://dev.azure.com/your-organization}"

create_variable_group() {
    local name="$1"
    local description="$2"
    local vars_file="$3"

    echo ""
    echo "Creating variable group: $name"

    local group_id
    group_id=$(az pipelines variable-group create \
        --org "$ORG" \
        --project "$PROJECT" \
        --name "$name" \
        --description "$description" \
        --query "id" -o 2>/dev/null || true)

    if [ -z "$group_id" ]; then
        echo "  Variable group '$name' already exists. Updating variables..."
        group_id=$(az pipelines variable-group list \
            --org "$ORG" \
            --project "$PROJECT" \
            --query "[?name=='$name'].id" -o tsv)
    fi

    if [ -n "$vars_file" ] && [ -f "$vars_file" ]; then
        while IFS='=' read -r key value; do
            [[ -z "$key" || "$key" == \#* ]] && continue
            key=$(echo "$key" | xargs)
            value=$(echo "$value" | xargs)

            if az pipelines variable-group variable list \
                --org "$ORG" --project "$PROJECT" \
                --group-id "$group_id" \
                --query "[?name=='$key']" &>/dev/null; then
                az pipelines variable-group variable update \
                    --org "$ORG" --project "$PROJECT" \
                    --group-id "$group_id" \
                    --name "$key" --value "$value" > /dev/null
            else
                az pipelines variable-group variable create \
                    --org "$ORG" --project "$PROJECT" \
                    --group-id "$group_id" \
                    --name "$key" --value "$value" > /dev/null
            fi
            echo "  Variable '$key' set."
        done < "$vars_file"
    fi

    echo "  Variable group '$name' ready."
}

create_variable_group "build-variables" "Build pipeline variables" "$REPO_ROOT/examples/variable-groups.yml"
create_variable_group "deploy-variables" "Deployment pipeline variables" ""
create_variable_group "terraform-variables" "Terraform infrastructure variables" ""
create_variable_group "docker-variables" "Docker build variables" ""
create_variable_group "security-variables" "Security scan variables" ""
create_variable_group "gitops-variables" "GitOps sync variables" ""

echo ""
echo "All variable groups created/updated successfully."
