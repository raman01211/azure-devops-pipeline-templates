.PHONY: validate-pipelines lint test-templates clean

validate-pipelines:
	@echo "Validating pipeline YAML files..."
	@for f in pipelines/*.yml templates/*.yml examples/*.yml; do \
		echo "  $$f"; \
		python3 -c "import yaml; yaml.safe_load(open('$$f'))" 2>/dev/null || { echo "FAILED: $$f"; exit 1; }; \
	done
	@echo "All pipelines validated."

lint:
	@echo "Linting YAML files..."
	yamllint --no-warnings pipelines/ templates/ examples/ scripts/ docs/
	@echo "Lint passed."

test-templates:
	@echo "Testing template references..."
	@for f in pipelines/*.yml; do \
		echo "Testing $$f..."; \
		az pipelines template validate --file $$f || exit 1; \
	done
	@echo "All templates tested."

clean:
	@echo "Cleaning temporary files..."
	rm -rf .azure-pipelines-cache/
	rm -f *.log
	find . -name '.DS_Store' -delete
	@echo "Clean complete."
