{
  description = "sunny-viwe-shell - NixOS VM configurations and development environments";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    nixpkgs-stable.url = "github:NixOS/nixpkgs/nixos-24.11";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    plasma-manager = {
      url = "github:nix-community/plasma-manager";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "home-manager";
    };

    agenix = {
      url = "github:ryantm/agenix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      nixpkgs,
      nixpkgs-stable,
      home-manager,
      plasma-manager,
      agenix,
      ...
    }@inputs:
    let
      # Helper function to create NixOS system configurations
      mkSystem =
        {
          hostname,
          system ? "x86_64-linux",
        }:
        let
          pkgs-stable = import nixpkgs-stable {
            inherit system;
            config.allowUnfree = true;
          };
        in
        nixpkgs.lib.nixosSystem {
          inherit system;

          specialArgs = {
            inherit inputs pkgs-stable;
          };

          modules = [
            ./hosts/${hostname}
            agenix.nixosModules.default
            home-manager.nixosModules.home-manager
            {
              home-manager = {
                useGlobalPkgs = true;
                useUserPackages = true;
                extraSpecialArgs = {
                  inherit inputs pkgs-stable;
                };
                sharedModules = [
                  plasma-manager.homeModules.plasma-manager
                ];
              };
            }
          ];
        };

      # Systems to support for dev shells
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "x86_64-darwin"
        "aarch64-darwin"
      ];

      # Generate outputs for each system
      forAllSystems = nixpkgs.lib.genAttrs systems;

    in
    {
      # NixOS VM configurations
      nixosConfigurations = {
        vm-server = mkSystem { hostname = "vm-server"; };
        vm-desktop = mkSystem { hostname = "vm-desktop"; };
        vm-cloud = mkSystem { hostname = "vm-cloud"; };
        vm-apple = mkSystem {
          hostname = "vm-apple";
          system = "aarch64-linux";
        };
      };

      # Development shells
      devShells = forAllSystems (
        system:
        let
          pkgs = import nixpkgs {
            inherit system;
            config.allowUnfree = true;
          };

          # Claude Code auto-install hook
          claudeCodeHook = ''
            export NPM_CONFIG_PREFIX="$PWD/.npm-global"
            export PATH="$PWD/.npm-global/bin:$PATH"
            export USE_BUILTIN_RIPGREP=0
            mkdir -p .npm-global
            if ! command -v claude &> /dev/null; then
              echo "Installing Claude Code..."
              npm install -g @anthropic-ai/claude-code
            fi
          '';

          # Shell banner helper
          mkBanner = title: tools: ''
            echo ""
            echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
            echo "  ${title}"
            echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
            ${tools}
            echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
            echo ""
          '';

          # Package lists for reuse
          nixTools = with pkgs; [
            nil
            nixfmt
            statix
            deadnix
            nvd
            nix-output-monitor
            git
            gnumake
            jq
            agenix.packages.${system}.default
          ];

          nodejsPackages = with pkgs; [
            nodejs_22
            nodePackages.npm
            nodePackages.typescript
            nodePackages.typescript-language-server
            nodePackages.prettier
            nodePackages.eslint
          ];

          pythonPackages = with pkgs; [
            python312
            python312Packages.pip
            python312Packages.virtualenv
            pyright
            ruff
            black
            uv
          ];

          goPackages = with pkgs; [
            go
            gopls
            gofumpt
            golangci-lint
            delve
          ];

          rustPackages = with pkgs; [
            rustc
            cargo
            rust-analyzer
            rustfmt
            clippy
          ];

          terraformPackages = with pkgs; [
            terraform
            terraform-ls
            tflint
            terragrunt
          ];

          luaPackages = with pkgs; [
            lua5_4
            luajit
            luarocks
            lua-language-server
            stylua
          ];

        in
        {
          # Default shell: Nix tools + Node.js + Claude Code
          default = pkgs.mkShell {
            buildInputs = nixTools ++ [ pkgs.nodejs_22 ];

            shellHook =
              claudeCodeHook
              + mkBanner "sunny-viwe-shell" ''
                echo "  Nix:     $(nix --version | awk '{print $3}')"
                echo "  Node.js: $(node --version)"
                echo "  Claude:  $(claude --version 2>/dev/null || echo 'installing...')"
                echo ""
                echo "  Available tools:"
                echo "  - nil, nixfmt, statix, deadnix (Nix dev)"
                echo "  - nvd, nom (Nix helpers)"
                echo "  - agenix (secrets management)"
                echo "  - claude (AI coding assistant)"
              '';
          };

          # Claude-focused shell
          claude = pkgs.mkShell {
            buildInputs = with pkgs; [
              nodejs_22
              git
              ripgrep
              curl
              gh
            ];

            shellHook =
              claudeCodeHook
              + mkBanner "Claude Code Environment" ''
                echo "  Node.js: $(node --version)"
                echo "  Claude:  $(claude --version 2>/dev/null || echo 'installing...')"
                echo ""
                echo "  Ready for AI-assisted development"
              '';
          };

          # Node.js development shell
          nodejs = pkgs.mkShell {
            buildInputs = nodejsPackages;

            shellHook = mkBanner "Node.js Development" ''
              echo "  Node.js:    $(node --version)"
              echo "  npm:        $(npm --version)"
              echo "  TypeScript: $(tsc --version)"
              echo ""
              echo "  Tools: prettier, eslint, typescript-language-server"
            '';
          };

          # Python development shell
          python = pkgs.mkShell {
            buildInputs = pythonPackages;

            shellHook = mkBanner "Python Development" ''
              echo "  Python: $(python --version)"
              echo "  pip:    $(pip --version | awk '{print $2}')"
              echo "  uv:     $(uv --version)"
              echo ""
              echo "  Tools: pyright, ruff, black, virtualenv"
            '';
          };

          # Go development shell
          go = pkgs.mkShell {
            buildInputs = goPackages;

            shellHook = mkBanner "Go Development" ''
              echo "  Go:     $(go version | awk '{print $3}')"
              echo "  gopls:  $(gopls version | head -n1)"
              echo ""
              echo "  Tools: gofumpt, golangci-lint, delve"
            '';
          };

          # Rust development shell
          rust = pkgs.mkShell {
            buildInputs = rustPackages;

            shellHook = mkBanner "Rust Development" ''
              echo "  Rust:   $(rustc --version)"
              echo "  Cargo:  $(cargo --version)"
              echo ""
              echo "  Tools: rust-analyzer, rustfmt, clippy"
            '';
          };

          # Terraform development shell
          terraform = pkgs.mkShell {
            buildInputs = terraformPackages;

            shellHook = mkBanner "Terraform/IaC Development" ''
              echo "  Terraform:  $(terraform version | head -n1)"
              echo "  Terragrunt: $(terragrunt --version)"
              echo ""
              echo "  Tools: terraform-ls, tflint"
            '';
          };

          # Lua development shell
          lua = pkgs.mkShell {
            buildInputs = luaPackages;

            shellHook = mkBanner "Lua Development" ''
              echo "  Lua:    $(lua -v)"
              echo "  LuaJIT: $(luajit -v)"
              echo ""
              echo "  Tools: lua-language-server, stylua, luarocks"
            '';
          };

          # Full development shell: everything
          full = pkgs.mkShell {
            buildInputs =
              nixTools
              ++ nodejsPackages
              ++ pythonPackages
              ++ goPackages
              ++ rustPackages
              ++ terraformPackages
              ++ luaPackages;

            shellHook =
              claudeCodeHook
              + mkBanner "Full Development Environment" ''
                echo "  Languages:"
                echo "  - Node.js:    $(node --version)"
                echo "  - Python:     $(python --version)"
                echo "  - Go:         $(go version | awk '{print $3}')"
                echo "  - Rust:       $(rustc --version | awk '{print $2}')"
                echo "  - Lua:        $(lua -v | awk '{print $1, $2}')"
                echo ""
                echo "  Infrastructure:"
                echo "  - Terraform:  $(terraform version | head -n1 | awk '{print $2}')"
                echo "  - Nix:        $(nix --version | awk '{print $3}')"
                echo ""
                echo "  AI Assistance:"
                echo "  - Claude:     $(claude --version 2>/dev/null || echo 'installing...')"
                echo ""
                echo "  All language tools and LSPs available"
              '';
          };
        }
      );
    };
}
