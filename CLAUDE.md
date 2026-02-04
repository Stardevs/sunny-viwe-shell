# sunny-viwe-shell

NixOS VM configurations for QEMU/KVM, Cloud, and Apple Virtualization.framework.

## Quick Start

```bash
# Enter dev shell with nix tools + Claude Code
nix develop

# Build a host configuration (dry run)
HOSTNAME=vm-server make dry-build

# Format all .nix files
make fmt

# Run all checks
make validate HOSTNAME=vm-server
```

## Commands

| Command | Purpose |
|---------|---------|
| `make help` | Show all available targets |
| `HOSTNAME=X make switch` | Build and switch to config |
| `HOSTNAME=X make build` | Build without switching |
| `HOSTNAME=X make test` | Build and activate in test mode |
| `HOSTNAME=X make dry-build` | Dry-build to check for errors |
| `make fmt` | Format all .nix files |
| `make lint` | Run statix linter |
| `make check` | Run nix flake check |
| `make show` | Show all flake outputs |
| `make diff` | Show changes since last build |
| `make update` | Update all flake inputs |

## Host Profiles

| Host | Arch | GUI | Guest Module | Boot | Network | Home Config |
|------|------|-----|-------------|------|---------|-------------|
| vm-server | x86_64 | No | qemu-guest | systemd-boot | systemd-networkd | ninja-minimal |
| vm-desktop | x86_64 | Plasma 6 | qemu-guest | systemd-boot | NetworkManager | ninja (full) |
| vm-cloud | x86_64 | No | cloud-init | GRUB | systemd-networkd | ninja-minimal |
| vm-apple | aarch64 | No | apple-guest | systemd-boot | systemd-networkd | ninja-minimal |

## Module Architecture

Features are toggled by commenting/uncommenting imports in each host's `default.nix`:

```nix
# hosts/vm-server/default.nix
imports = [
  ./hardware-configuration.nix
  ../../modules/core              # Always included
  ../../modules/security          # SSH, firewall, fail2ban
  ../../modules/networking        # systemd-networkd, DNS
  ../../modules/virtualisation/qemu-guest.nix
  # ../../modules/desktop         # KDE Plasma 6 (desktop VMs only)
  # ../../modules/virtualisation/docker.nix
];
```

### Module Groups

| Group | Path | Contents |
|-------|------|----------|
| core | `modules/core/` | nix settings, locale, users, boot |
| security | `modules/security/` | firewall, SSH hardening, fail2ban, auditd |
| networking | `modules/networking/` | systemd-networkd, DNS tools, net tools, WireGuard |
| virtualisation | `modules/virtualisation/` | qemu-guest, cloud-init, apple-guest, docker |
| desktop | `modules/desktop/` | KDE Plasma 6, fonts, browsers |
| development | `modules/development/` | git, languages, editors |
| services | `modules/services/` | tailscale, monitoring |

## Dev Shells

| Shell | Command | What's Included |
|-------|---------|----------------|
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

- `home/ninja-minimal.nix` — Shell only (bash, starship, fzf, etc.)
- `home/ninja.nix` — Full config (shell + neovim IDE + plasma)
- Toggle by changing the import in host's `default.nix`

## Code Style

- 2-space indentation in .nix files
- Format with `nixfmt`
- Lint with `statix`
- Dead code detection with `deadnix`

## Adding a New Host

1. Create `hosts/my-host/default.nix` with desired module imports
2. Create `hosts/my-host/hardware-configuration.nix` (from `nixos-generate-config`)
3. Add to `flake.nix` nixosConfigurations:
   ```nix
   my-host = mkSystem { hostname = "my-host"; };
   ```
4. Build: `HOSTNAME=my-host make dry-build`

## Secrets (Agenix)

1. Add public keys to `secrets/secrets.nix`
2. Create encrypted secrets: `agenix -e secrets/my-secret.age`
3. Reference in `modules/secrets.nix`
