.PHONY: check lint hygiene build audit clean

check: lint hygiene build

lint:
	@echo "==> Validating YAML files..."
	@ruby -ryaml -rdate -e ' \
	  files = ["_config.yml"] + Dir.glob(".github/**/*.yml").sort; \
	  files.each do |f| \
	    YAML.safe_load_file(f, permitted_classes: [Date, Time]); \
	    puts "  OK: #{f}"; \
	  end'

hygiene:
	@echo "==> Checking repository hygiene..."
	@bytes=$$(wc -c < .agents/rules/invariants.md); \
	  if [ "$$bytes" -gt 24000 ]; then \
	    echo "ERROR: .agents/rules/invariants.md is $$bytes bytes (limit: 24000)" >&2; \
	    exit 1; \
	  fi; \
	  echo "  OK: .agents/rules/invariants.md ($$bytes / 24000 bytes)"
	@if grep -rnE '<OWNER>|<REPO>' README.md CONTRIBUTING.md SECURITY.md CODE_OF_CONDUCT.md ACCESSIBILITY.md CHANGELOG.md .github/ .agents/ 2>/dev/null; then \
	  echo "ERROR: Unresolved template placeholders found" >&2; \
	  exit 1; \
	fi
	@echo "  OK: No unresolved template placeholders"

build:
	@echo "==> Building Jekyll site..."
	bundle exec jekyll build --strict_front_matter
	@test -s _site/index.html || { echo "ERROR: _site/index.html is missing or empty" >&2; exit 1; }
	@grep -q "<html" _site/index.html || { echo "ERROR: _site/index.html did not render a full HTML layout" >&2; exit 1; }

audit:
	@echo "==> Running Ruby dependency security audit..."
	@if command -v bundle-audit >/dev/null 2>&1; then \
	  if [ -f Gemfile.lock ]; then \
	    bundle-audit check --update; \
	  else \
	    echo "INFO: No Gemfile.lock present; skipping bundle-audit check."; \
	  fi; \
	else \
	  echo "INFO: bundler-audit not installed (install with: gem install bundler-audit)."; \
	fi

clean:
	rm -rf _site .jekyll-cache .sass-cache .jekyll-metadata
