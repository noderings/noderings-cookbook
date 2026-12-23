# Thin wrapper so the commands are the same in every NodeRings repository.
# The tasks themselves are in the Rakefile. Cinc or Chef Workstation supplies
# Ruby, rake, cookstyle and rspec.
WORKSTATION := $(shell command -v cinc || command -v chef)
RAKE ?= $(WORKSTATION) exec rake

.PHONY: check lint fmt hooks

check: ## Cookstyle, yamllint, markdownlint and ChefSpec, as CI runs them; changes no files
	$(RAKE) check

lint: ## Cookstyle, yamllint and markdownlint
	$(RAKE) lint

fmt: ## Auto-correct Cookstyle offenses
	$(RAKE) fmt

hooks: ## Use the tracked git hooks (.githooks/pre-push runs `make lint`)
	git config core.hooksPath .githooks
