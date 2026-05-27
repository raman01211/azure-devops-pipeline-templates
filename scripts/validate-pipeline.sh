#!/usr/bin/env bash
set -euo pipefail

SCRIPTS_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPTS_DIR/.." && pwd)"

echo "Validating Azure Pipeline YAML templates..."
echo "=========================================="

errors=0

validate_file() {
    local file="$1"
    echo -n "Validating $file ... "

    if command -v yq &> /dev/null; then
        if yq eval . "$file" > /dev/null 2>&1; then
            echo "OK"
        else
            echo "FAILED (invalid YAML)"
            errors=$((errors + 1))
        fi
    else
        python3 -c "import yaml; yaml.safe_load(open('$file'))" 2>/dev/null && echo "OK" || {
            echo "FAILED (invalid YAML)"
            errors=$((errors + 1))
        }
    fi
}

while IFS= read -r -d '' file; do
    validate_file "$file"
done < <(find "$REPO_ROOT/pipelines" "$REPO_ROOT/templates" -name '*.yml' -print0)

echo ""
if [ "$errors" -eq 0 ]; then
    echo "All templates validated successfully."
    exit 0
else
    echo "$errors template(s) failed validation."
    exit 1
fi
