#!/usr/bin/env bash
set -euo pipefail

echo "Setting up Azure DevOps Service Connection..."
echo "=============================================="

if ! command -v az &> /dev/null; then
    echo "Error: Azure CLI is not installed."
    exit 1
fi

PROJECT="${1:-}"
SERVICE_CONNECTION_NAME="${2:-azure-service-connection}"

if [ -z "$PROJECT" ]; then
    echo "Usage: $0 <azure-devops-project-name> [service-connection-name]"
    echo "Example: $0 MyProject my-azure-connection"
    exit 1
fi

ORG="${AZURE_DEVOPS_ORG:-https://dev.azure.com/your-organization}"

echo "Project: $PROJECT"
echo "Organization: $ORG"
echo "Connection Name: $SERVICE_CONNECTION_NAME"
echo ""

# Create Azure Resource Manager service connection
echo "Creating Azure Resource Manager service connection..."

az devops service-endpoint create \
    --org "$ORG" \
    --project "$PROJECT" \
    --name "$SERVICE_CONNECTION_NAME" \
    --type azurerm \
    --authorization-scheme ServicePrincipal \
    --azure-rm-service-principal-certificate-path /dev/null

echo ""
echo "Service connection '$SERVICE_CONNECTION_NAME' created successfully."
echo ""
echo "Next steps:"
echo "  1. Go to Azure DevOps > Project Settings > Service connections"
echo "  2. Select '$SERVICE_CONNECTION_NAME'"
echo "  3. Click 'Manage Service Principal' to assign permissions"
echo "  4. Grant the service principal 'Contributor' role on your subscription"
