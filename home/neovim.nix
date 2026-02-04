# Neovim configuration with LSP, completion, and modern plugins
{ pkgs, ... }:

{
  imports = [
    ./neovim/node.nix
    ./neovim/shell.nix
    ./neovim/terraform.nix
    ./neovim/python.nix
    ./neovim/lua.nix
    ./neovim/golang.nix
    ./neovim/rust.nix
    ./neovim/c-cpp.nix
    ./neovim/markdown.nix
  ];

  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;
    withNodeJs = true;
    withPython3 = true;

    plugins = with pkgs.vimPlugins; [
      # Completion
      nvim-cmp
      cmp-nvim-lsp
      cmp-buffer
      cmp-path
      cmp-cmdline
      luasnip
      cmp_luasnip

      # Treesitter
      (nvim-treesitter.withPlugins (p: [
        p.javascript
        p.typescript
        p.tsx
        p.json
        p.html
        p.css
        p.scss
        p.bash
        p.terraform
        p.hcl
        p.python
        p.lua
        p.go
        p.gomod
        p.gosum
        p.rust
        p.c
        p.cpp
        p.nix
        p.yaml
        p.toml
        p.markdown
        p.markdown_inline
        p.vim
        p.vimdoc
        p.query
        p.regex
        p.svelte
        p.astro
      ]))

      # Fuzzy finder
      telescope-nvim
      plenary-nvim

      # File explorer
      neo-tree-nvim
      nvim-web-devicons
      nui-nvim

      # Statusline
      lualine-nvim

      # Git
      gitsigns-nvim

      # Keybinding help
      which-key-nvim

      # Formatting
      conform-nvim

      # Linting
      nvim-lint

      # Theme
      catppuccin-nvim

      # Quality of life
      comment-nvim
      nvim-autopairs
      indent-blankline-nvim

      # Markdown
      render-markdown-nvim

      # Debugging (DAP)
      nvim-dap
      nvim-dap-ui
      nvim-dap-virtual-text
      nvim-nio

      # Testing
      neotest
      neotest-jest
      neotest-playwright
      neotest-python
      neotest-go
      neotest-rust
    ];

    initLua = ''
      -- Leader key
      vim.g.mapleader = " "
      vim.g.maplocalleader = " "

      -- Options
      local opt = vim.opt

      -- Line numbers
      opt.number = true
      opt.relativenumber = true

      -- Tabs and indentation
      opt.tabstop = 2
      opt.shiftwidth = 2
      opt.expandtab = true
      opt.autoindent = true
      opt.smartindent = true

      -- Line wrapping
      opt.wrap = false

      -- Search
      opt.ignorecase = true
      opt.smartcase = true
      opt.hlsearch = true
      opt.incsearch = true

      -- Appearance
      opt.termguicolors = true
      opt.background = "dark"
      opt.signcolumn = "yes"
      opt.cursorline = true
      opt.colorcolumn = "100"

      -- Behavior
      opt.hidden = true
      opt.errorbells = false
      opt.swapfile = false
      opt.backup = false
      opt.undofile = true
      opt.undodir = vim.fn.stdpath("data") .. "/undo"
      opt.scrolloff = 8
      opt.sidescrolloff = 8
      opt.updatetime = 250
      opt.timeoutlen = 300

      -- Split windows
      opt.splitright = true
      opt.splitbelow = true

      -- Clipboard
      opt.clipboard = "unnamedplus"

      -- Mouse
      opt.mouse = "a"

      -- Completion
      opt.completeopt = "menu,menuone,noselect"

      -- Theme
      require("catppuccin").setup({
        flavour = "mocha",
        integrations = {
          cmp = true,
          gitsigns = true,
          neotree = true,
          treesitter = true,
          which_key = true,
          indent_blankline = { enabled = true },
          native_lsp = {
            enabled = true,
            underlines = {
              errors = { "undercurl" },
              hints = { "undercurl" },
              warnings = { "undercurl" },
              information = { "undercurl" },
            },
          },
        },
      })
      vim.cmd.colorscheme("catppuccin")

      -- Lualine
      require("lualine").setup({
        options = {
          theme = "catppuccin",
          component_separators = { left = "", right = "" },
          section_separators = { left = "", right = "" },
        },
        sections = {
          lualine_c = {
            { "filename", path = 1 },
          },
        },
      })

      -- Gitsigns
      require("gitsigns").setup({
        signs = {
          add = { text = "+" },
          change = { text = "~" },
          delete = { text = "_" },
          topdelete = { text = "‾" },
          changedelete = { text = "~" },
        },
      })

      -- Comment
      require("Comment").setup()

      -- Autopairs
      require("nvim-autopairs").setup()

      -- Indent blankline
      require("ibl").setup({
        indent = { char = "│" },
        scope = { enabled = true },
      })

      -- Render-markdown
      require("render-markdown").setup({
        file_types = { "markdown" },
        render_modes = { "n", "c" },
        heading = {
          enabled = true,
          icons = { "# ", "## ", "### ", "#### ", "##### ", "###### " },
        },
        code = {
          enabled = true,
          style = "full",
        },
      })

      -- Which-key
      require("which-key").setup()

      -- Telescope
      local telescope = require("telescope")
      local telescope_builtin = require("telescope.builtin")
      telescope.setup({
        defaults = {
          file_ignore_patterns = { "node_modules", ".git/" },
        },
      })

      -- Neo-tree
      require("neo-tree").setup({
        close_if_last_window = true,
        filesystem = {
          follow_current_file = { enabled = true },
          use_libuv_file_watcher = true,
        },
      })

      -- Treesitter
      vim.treesitter.start = vim.treesitter.start or function() end
      vim.api.nvim_create_autocmd("FileType", {
        callback = function(args)
          pcall(vim.treesitter.start, args.buf)
        end,
      })

      -- LSP Setup (Neovim 0.11+ native API)
      local capabilities = require("cmp_nvim_lsp").default_capabilities()

      -- LSP keymaps on attach
      vim.api.nvim_create_autocmd("LspAttach", {
        callback = function(args)
          local bufnr = args.buf
          local opts = { buffer = bufnr, noremap = true, silent = true }
          vim.keymap.set("n", "gD", vim.lsp.buf.declaration, opts)
          vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
          vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
          vim.keymap.set("n", "gi", vim.lsp.buf.implementation, opts)
          vim.keymap.set("n", "<C-k>", vim.lsp.buf.signature_help, opts)
          vim.keymap.set("n", "<leader>D", vim.lsp.buf.type_definition, opts)
          vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
          vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
          vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
          vim.keymap.set("n", "<leader>ld", vim.diagnostic.open_float, opts)
          vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, opts)
          vim.keymap.set("n", "]d", vim.diagnostic.goto_next, opts)
        end,
      })

      -- Configure LSP servers
      vim.lsp.config("ts_ls", { capabilities = capabilities })
      vim.lsp.config("bashls", { capabilities = capabilities })
      vim.lsp.config("terraformls", { capabilities = capabilities })
      vim.lsp.config("pyright", { capabilities = capabilities })
      vim.lsp.config("lua_ls", {
        capabilities = capabilities,
        settings = {
          Lua = {
            runtime = { version = "LuaJIT" },
            diagnostics = { globals = { "vim" } },
            workspace = {
              library = vim.api.nvim_get_runtime_file("", true),
              checkThirdParty = false,
            },
            telemetry = { enable = false },
          },
        },
      })
      vim.lsp.config("gopls", {
        capabilities = capabilities,
        settings = {
          gopls = {
            analyses = { unusedparams = true },
            staticcheck = true,
          },
        },
      })
      vim.lsp.config("rust_analyzer", {
        capabilities = capabilities,
        settings = {
          ["rust-analyzer"] = {
            checkOnSave = { command = "clippy" },
          },
        },
      })
      vim.lsp.config("clangd", { capabilities = capabilities })
      vim.lsp.config("nil_ls", { capabilities = capabilities })
      vim.lsp.config("marksman", { capabilities = capabilities })
      vim.lsp.config("svelte", { capabilities = capabilities })
      vim.lsp.config("astro", { capabilities = capabilities })
      vim.lsp.config("tailwindcss", {
        capabilities = capabilities,
        filetypes = { "html", "css", "scss", "javascript", "javascriptreact", "typescript", "typescriptreact", "svelte", "astro" },
      })

      -- Enable all configured LSP servers
      vim.lsp.enable({
        "ts_ls",
        "bashls",
        "terraformls",
        "pyright",
        "lua_ls",
        "gopls",
        "rust_analyzer",
        "clangd",
        "nil_ls",
        "marksman",
        "svelte",
        "astro",
        "tailwindcss",
      })

      -- Completion setup
      local cmp = require("cmp")
      local luasnip = require("luasnip")

      cmp.setup({
        snippet = {
          expand = function(args)
            luasnip.lsp_expand(args.body)
          end,
        },
        mapping = cmp.mapping.preset.insert({
          ["<C-b>"] = cmp.mapping.scroll_docs(-4),
          ["<C-f>"] = cmp.mapping.scroll_docs(4),
          ["<C-Space>"] = cmp.mapping.complete(),
          ["<C-e>"] = cmp.mapping.abort(),
          ["<CR>"] = cmp.mapping.confirm({ select = true }),
          ["<Tab>"] = cmp.mapping(function(fallback)
            if cmp.visible() then
              cmp.select_next_item()
            elseif luasnip.expand_or_jumpable() then
              luasnip.expand_or_jump()
            else
              fallback()
            end
          end, { "i", "s" }),
          ["<S-Tab>"] = cmp.mapping(function(fallback)
            if cmp.visible() then
              cmp.select_prev_item()
            elseif luasnip.jumpable(-1) then
              luasnip.jump(-1)
            else
              fallback()
            end
          end, { "i", "s" }),
        }),
        sources = cmp.config.sources({
          { name = "nvim_lsp" },
          { name = "luasnip" },
        }, {
          { name = "buffer" },
          { name = "path" },
        }),
      })

      -- Conform (formatting)
      require("conform").setup({
        formatters_by_ft = {
          javascript = { "prettier" },
          typescript = { "prettier" },
          javascriptreact = { "prettier" },
          typescriptreact = { "prettier" },
          json = { "prettier" },
          html = { "prettier" },
          css = { "prettier" },
          scss = { "prettier" },
          markdown = { "prettier" },
          yaml = { "prettier" },
          svelte = { "prettier" },
          astro = { "prettier" },
          sh = { "shfmt" },
          bash = { "shfmt" },
          terraform = { "terraform_fmt" },
          tf = { "terraform_fmt" },
          python = { "ruff_format", "black" },
          lua = { "stylua" },
          go = { "gofumpt" },
          rust = { "rustfmt" },
          c = { "clang-format" },
          cpp = { "clang-format" },
          nix = { "nixfmt" },
        },
        format_on_save = {
          timeout_ms = 500,
          lsp_fallback = true,
        },
      })

      -- Lint
      require("lint").linters_by_ft = {
        javascript = { "eslint" },
        typescript = { "eslint" },
        javascriptreact = { "eslint" },
        typescriptreact = { "eslint" },
        svelte = { "eslint" },
        astro = { "eslint" },
        sh = { "shellcheck" },
        bash = { "shellcheck" },
        terraform = { "tflint" },
        python = { "ruff" },
        go = { "golangcilint" },
        markdown = { "markdownlint" },
      }

      vim.api.nvim_create_autocmd({ "BufWritePost", "BufReadPost", "InsertLeave" }, {
        callback = function()
          require("lint").try_lint()
        end,
      })

      -- Keymaps
      local keymap = vim.keymap.set
      local opts = { noremap = true, silent = true }

      -- General
      keymap("n", "<leader>w", ":w<CR>", opts)
      keymap("n", "<leader>q", ":q<CR>", opts)
      keymap("n", "<Esc>", ":noh<CR>", opts)

      -- Window navigation
      keymap("n", "<C-h>", "<C-w>h", opts)
      keymap("n", "<C-j>", "<C-w>j", opts)
      keymap("n", "<C-k>", "<C-w>k", opts)
      keymap("n", "<C-l>", "<C-w>l", opts)

      -- Buffer navigation
      keymap("n", "<S-h>", ":bprevious<CR>", opts)
      keymap("n", "<S-l>", ":bnext<CR>", opts)
      keymap("n", "<leader>bd", ":bdelete<CR>", opts)

      -- Telescope
      keymap("n", "<leader>ff", telescope_builtin.find_files, { desc = "Find files" })
      keymap("n", "<leader>fg", telescope_builtin.live_grep, { desc = "Live grep" })
      keymap("n", "<leader>fb", telescope_builtin.buffers, { desc = "Buffers" })
      keymap("n", "<leader>fh", telescope_builtin.help_tags, { desc = "Help tags" })
      keymap("n", "<leader>fr", telescope_builtin.oldfiles, { desc = "Recent files" })
      keymap("n", "<leader>fs", telescope_builtin.lsp_document_symbols, { desc = "Document symbols" })
      keymap("n", "<leader>fw", telescope_builtin.lsp_workspace_symbols, { desc = "Workspace symbols" })

      -- Neo-tree
      keymap("n", "<leader>e", ":Neotree toggle<CR>", opts)
      keymap("n", "<leader>o", ":Neotree focus<CR>", opts)

      -- Formatting
      keymap("n", "<leader>cf", function()
        require("conform").format({ async = true, lsp_fallback = true })
      end, { desc = "Format buffer" })

      -- Git (gitsigns)
      keymap("n", "<leader>gp", ":Gitsigns preview_hunk<CR>", opts)
      keymap("n", "<leader>gb", ":Gitsigns blame_line<CR>", opts)

      -- Diagnostic
      keymap("n", "<leader>xx", vim.diagnostic.setloclist, { desc = "Open diagnostics list" })

      -- Markdown
      keymap("n", "<leader>mp", function()
        require("render-markdown").toggle()
      end, { desc = "Toggle markdown preview" })
      keymap("n", "<leader>mg", ":!glow %<CR>", { desc = "Preview with glow" })

      -- DAP (Debug Adapter Protocol)
      local dap = require("dap")
      local dapui = require("dapui")

      require("nvim-dap-virtual-text").setup()
      dapui.setup()

      dap.listeners.after.event_initialized["dapui_config"] = function()
        dapui.open()
      end
      dap.listeners.before.event_terminated["dapui_config"] = function()
        dapui.close()
      end
      dap.listeners.before.event_exited["dapui_config"] = function()
        dapui.close()
      end

      -- Node.js / TypeScript debugging
      dap.adapters["pwa-node"] = {
        type = "server",
        host = "localhost",
        port = "''${port}",
        executable = {
          command = "node",
          args = { vim.fn.stdpath("data") .. "/mason/packages/js-debug-adapter/js-debug/src/dapDebugServer.js", "''${port}" },
        },
      }

      for _, lang in ipairs({ "javascript", "typescript", "javascriptreact", "typescriptreact" }) do
        dap.configurations[lang] = {
          {
            type = "pwa-node",
            request = "launch",
            name = "Launch file",
            program = "''${file}",
            cwd = "''${workspaceFolder}",
          },
          {
            type = "pwa-node",
            request = "attach",
            name = "Attach",
            processId = require("dap.utils").pick_process,
            cwd = "''${workspaceFolder}",
          },
        }
      end

      -- DAP keymaps
      keymap("n", "<leader>db", dap.toggle_breakpoint, { desc = "Toggle breakpoint" })
      keymap("n", "<leader>dB", function()
        dap.set_breakpoint(vim.fn.input("Breakpoint condition: "))
      end, { desc = "Conditional breakpoint" })
      keymap("n", "<leader>dc", dap.continue, { desc = "Continue" })
      keymap("n", "<leader>di", dap.step_into, { desc = "Step into" })
      keymap("n", "<leader>do", dap.step_over, { desc = "Step over" })
      keymap("n", "<leader>dO", dap.step_out, { desc = "Step out" })
      keymap("n", "<leader>dr", dap.repl.open, { desc = "Open REPL" })
      keymap("n", "<leader>dl", dap.run_last, { desc = "Run last" })
      keymap("n", "<leader>du", dapui.toggle, { desc = "Toggle DAP UI" })
      keymap("n", "<leader>dx", dap.terminate, { desc = "Terminate" })

      -- Neotest
      local neotest = require("neotest")
      neotest.setup({
        adapters = {
          require("neotest-jest")({
            jestCommand = "npm test --",
            jestConfigFile = "jest.config.js",
            env = { CI = true },
            cwd = function()
              return vim.fn.getcwd()
            end,
          }),
          require("neotest-playwright").adapter({
            options = {
              persist_project_selection = true,
              enable_dynamic_test_discovery = true,
            },
          }),
          require("neotest-python")({
            dap = { justMyCode = false },
            runner = "pytest",
          }),
          require("neotest-go"),
          require("neotest-rust"),
        },
      })

      -- Neotest keymaps
      keymap("n", "<leader>tt", function() neotest.run.run() end, { desc = "Run nearest test" })
      keymap("n", "<leader>tf", function() neotest.run.run(vim.fn.expand("%")) end, { desc = "Run file tests" })
      keymap("n", "<leader>ta", function() neotest.run.run(vim.fn.getcwd()) end, { desc = "Run all tests" })
      keymap("n", "<leader>ts", function() neotest.summary.toggle() end, { desc = "Toggle test summary" })
      keymap("n", "<leader>to", function() neotest.output.open({ enter = true }) end, { desc = "Show test output" })
      keymap("n", "<leader>tO", function() neotest.output_panel.toggle() end, { desc = "Toggle output panel" })
      keymap("n", "<leader>tS", function() neotest.run.stop() end, { desc = "Stop test" })
      keymap("n", "<leader>tw", function() neotest.watch.toggle(vim.fn.expand("%")) end, { desc = "Watch file tests" })
      keymap("n", "<leader>td", function() neotest.run.run({ strategy = "dap" }) end, { desc = "Debug nearest test" })
    '';
  };

  home.packages = with pkgs; [
    nil
    nixfmt
  ];
}
