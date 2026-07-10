SHELL := bash
.SHELLFLAGS := -euo pipefail -c
.ONESHELL:

export PATH := $(CURDIR)/node_modules/.bin:$(PATH)

help: ## 🧾 Print this message
	$(call print_help)
.PHONY: help

start: ## 🚀 Start the project in development mode
	@trap "exit 0" INT
	gulp
.PHONY: start

build: clean ## 🏗️  Build the project for production
	@NODE_ENV=production gulp
.PHONY: build

preview: build ## 🧐 Preview the production built
	@trap "exit 0" INT
	browser-sync start -s dist/ --cors --no-notify --no-ui
.PHONY: preview

clean: ## 🧹 Clean the project dist
	@rm -rf dist
.PHONY: clean

lint: ## 🧪 Check code by oxlint and stylelint
	@bash -c '\
		oxlint & pid1=$$! ; \
		stylelint "src/**/*.css" & pid2=$$! ; \
		wait $$pid1 ; code1=$$? ; \
		wait $$pid2 ; code2=$$? ; \
		if [ $$code1 -ne 0 ] || [ $$code2 -ne 0 ]; then exit 1 ; fi \
	'
.PHONY: lint

optimize: ## 🖼️  Optimize graphic assets
	@optimize assets
.PHONY: optimize

ANSI_RESET := \033[0m
ANSI_BOLD := \033[1m
ANSI_BOLD_CYAN := \033[1;36m

define print_help
	@printf "\n    📜 $(ANSI_BOLD)Available targets:$(ANSI_RESET)\n\n"
	grep -E '^[a-zA-Z0-9_-]+:.*?## ' $(MAKEFILE_LIST) \
	| awk -F ':|##' '\
	BEGIN { \
		ANSI_BOLD_CYAN = "$(ANSI_BOLD_CYAN)"; \
		ANSI_RESET = "$(ANSI_RESET)"; \
	} \
	{ \
		targets[NR]=$$1; descs[NR]=$$3; \
		if (length($$1) > max) max = length($$1); \
	} \
	END { \
		for (i = 1; i <= NR; i++) { \
			printf "  %s%" max "s%s —%s\n", ANSI_BOLD_CYAN, targets[i], ANSI_RESET, descs[i]; \
		} \
		printf "\n" \
	}'
endef
