# sunny-viwe-shell — NixOS VM Configuration Management
#
# Usage:
#   HOSTNAME=vm-server make switch    # Build and switch to new config
#   HOSTNAME=vm-server make build     # Build without switching
#   HOSTNAME=vm-server make test      # Build and activate in test mode
#   make validate HOSTNAME=vm-server  # Run all checks
#   make fmt                          # Format all .nix files
#   make lint                         # Run statix linter
#   make check                        # Run nix flake check
#   make show                         # Show all flake outputs

HOSTNAME ?= vm-server

.PHONY: switch build test boot dry-build validate fmt lint check show diff clean help

# — Build & Deploy —

switch: ## Build and switch to new configuration
	sudo nixos-rebuild switch --flake .#$(HOSTNAME)

build: ## Build the configuration (no switch)
	nixos-rebuild build --flake .#$(HOSTNAME)

test: ## Build and activate in test mode (no boot entry)
	sudo nixos-rebuild test --flake .#$(HOSTNAME)

boot: ## Build and add boot entry (activates on next reboot)
	sudo nixos-rebuild boot --flake .#$(HOSTNAME)

dry-build: ## Dry-build to check for errors without building
	nixos-rebuild dry-build --flake .#$(HOSTNAME)

# — Quality —

validate: check fmt-check lint ## Run all validation checks
	@echo "All checks passed!"

fmt: ## Format all .nix files
	nixfmt .

fmt-check: ## Check formatting without modifying
	nixfmt --check .

lint: ## Run statix linter
	statix check .

check: ## Run nix flake check
	nix flake check

# — Info —

show: ## Show all flake outputs
	nix flake show

diff: build ## Show what changed since last build
	nvd diff /run/current-system ./result

# — Dev Shells —

shell: ## Enter default dev shell
	nix develop

shell-claude: ## Enter Claude Code dev shell
	nix develop .#claude

shell-full: ## Enter full dev shell (all languages)
	nix develop .#full

# — Maintenance —

update: ## Update all flake inputs
	nix flake update

update-nixpkgs: ## Update only nixpkgs
	nix flake lock --update-input nixpkgs

gc: ## Run garbage collection
	sudo nix-collect-garbage -d

gc-old: ## Remove old generations (keep last 5)
	sudo nix-env --delete-generations +5 --profile /nix/var/nix/profiles/system
	sudo nix-collect-garbage

clean: ## Remove build result symlink
	rm -f result result-*

# — Help —

help: ## Show this help
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-15s\033[0m %s\n", $$1, $$2}'

.DEFAULT_GOAL := help
