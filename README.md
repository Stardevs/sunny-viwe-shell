# sunny-viwe-shell

Modular NixOS configurations for virtual machines. Supports QEMU/KVM, Cloud (AWS/GCP/Azure), and Apple Virtualization.framework across x86_64 and aarch64.

[![CI](https://github.com/Stardevs/sunny-viwe-shell/actions/workflows/ci.yml/badge.svg)](https://github.com/Stardevs/sunny-viwe-shell/actions/workflows/ci.yml)

## Features

- **Toggle-able modules** — enable features by adding imports, no complex option flags
- **4 VM profiles** — headless server, desktop with Plasma 6, cloud instances, Apple Silicon VMs
- **9 dev shells** — language-specific environments with LSPs, formatters, and linters
- **Full Neovim IDE** — LSP, completion, DAP debugging, testing for 9 languages
- **Security hardened** — SSH key-only auth, fail2ban, auditd, kernel hardening
- **Secrets management** — agenix for encrypted secrets

## Quick Start

```bash
# Enter dev shell
nix develop

# Validate the flake
nix flake check

# Dry-build a host configuration
HOSTNAME=vm-server make dry-build

# Format and lint
make fmt
make lint
```

## Host Profiles

| Host | Arch | GUI | Guest | Boot | Network | Home |
|------|------|-----|-------|------|---------|------|
| `vm-server` | x86_64 | No | QEMU | systemd-boot | systemd-networkd | minimal |
| `vm-desktop` | x86_64 | Plasma 6 | QEMU | systemd-boot | NetworkManager | full |
| `vm-cloud` | x86_64 | No | cloud-init | GRUB | systemd-networkd | minimal |
| `vm-apple` | aarch64 | No | Apple VF | systemd-boot | systemd-networkd | minimal |

## Module Architecture

```
modules/
├── core/            # nix, locale, users, boot (always imported)
├── security/        # firewall, SSH, fail2ban, auditd
├── networking/      # systemd-networkd, DNS tools, WireGuard
├── virtualisation/  # qemu-guest, cloud-init, apple-guest, docker
├── desktop/         # KDE Plasma 6, fonts, browsers
├── development/     # git, languages, editors
├── services/        # tailscale, monitoring
└── secrets.nix      # agenix integration
```

Features are toggled by importing modules in each host's `default.nix`:

```nix
# hosts/vm-server/default.nix
imports = [
  ./hardware-configuration.nix
  ../../modules/core
  ../../modules/security
  ../../modules/networking
  ../../modules/virtualisation/qemu-guest.nix
  # ../../modules/desktop         # uncomment for GUI
  # ../../modules/virtualisation/docker.nix
];
```

## Dev Shells

| Shell | Command | Contents |
|-------|---------|----------|
| default | `nix develop` | Nix tools + Claude Code |
| claude | `nix develop .#claude` | Claude Code focused |
| nodejs | `nix develop .#nodejs` | Node 22, TypeScript, prettier |
| python | `nix develop .#python` | Python 3.12, pyright, ruff |
| go | `nix develop .#go` | Go, gopls, golangci-lint |
| rust | `nix develop .#rust` | rustc, cargo, rust-analyzer |
| terraform | `nix develop .#terraform` | terraform, tflint, terragrunt |
| lua | `nix develop .#lua` | Lua 5.4, LuaJIT, stylua |
| full | `nix develop .#full` | All languages + Claude Code |

## Home Manager

Two variants for different VM types:

- **`ninja-minimal.nix`** — bash, starship, fzf, zoxide, eza, bat, delta, direnv
- **`ninja.nix`** — everything above + Neovim IDE (9 language LSPs) + Plasma desktop

## Adding a New Host

1. Create `hosts/my-host/default.nix` with desired module imports
2. Generate hardware config: `nixos-generate-config --show-hardware-config > hosts/my-host/hardware-configuration.nix`
3. Add to `flake.nix`:
   ```nix
   my-host = mkSystem { hostname = "my-host"; };
   ```
4. Validate: `HOSTNAME=my-host make dry-build`

## Make Targets

```
make help           # Show all targets
make switch         # Build and switch (requires HOSTNAME)
make build          # Build without switching
make dry-build      # Dry-build to check for errors
make validate       # Run all checks (flake check + fmt + lint)
make fmt            # Format all .nix files
make lint           # Run statix linter
make update         # Update flake inputs
make diff           # Show changes since last build
make gc             # Run garbage collection
```

## License

MIT
