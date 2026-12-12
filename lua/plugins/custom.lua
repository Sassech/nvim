-- Custom plugins derived from VS Code extension setup
return {

  -- ──────────────────────────────────────────────────────────────────────
  -- Smear cursor: smooth cursor movement animation
  -- ──────────────────────────────────────────────────────────────────────
  {
    "sphamba/smear-cursor.nvim",
    opts = {
      stiffness = 0.5,
      trailing_stiffness = 0.49,
      never_draw_over_target = false,
    },
  },

  -- ──────────────────────────────────────────────────────────────────────
  -- Mason manages EVERY tool (portable: open nvim on a new machine and it
  -- installs everything). LSP servers are installed automatically from
  -- `lspconfig.servers` below and from each extra; the extras also add their
  -- own formatters/linters/DAPs to this list (opts_extend).
  -- Here: tools referenced by this config that no extra installs.
  -- ──────────────────────────────────────────────────────────────────────
  {
    "mason-org/mason.nvim",
    opts = {
      ensure_installed = {
        -- Formatters used in conform below
        "clang-format",
        "hclfmt",
        "pgformatter",
        "sqlfmt",
        "biome",
        -- Shell linting (used by bash-language-server)
        "shellcheck",
        -- XML formatter
        "xmlformatter",
        -- GraphQL LSP
        "graphql-language-service-cli",
        -- nginx LSP + formatter
        "nginx-language-server",
        "nginx-config-formatter",
        -- Groovy / Jenkins
        "groovy-language-server",
        "npm-groovy-lint",
        -- Python DAP
        "debugpy",
        -- JSON formatter
        "fixjson",
        -- Git
        "gitlint",
        "gitleaks",
      },
    },
  },

  -- ──────────────────────────────────────────────────────────────────────
  -- Treesitter: ensure parsers for all languages in use
  -- ──────────────────────────────────────────────────────────────────────
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      vim.list_extend(opts.ensure_installed, {
        "bash",
        "css",
        "dockerfile",
        "go",
        "gomod",
        "gowork",
        "graphql",
        "html",
        "java",
        "javascript",
        "json",
        "json5",
        "jsonc",
        "kotlin",
        "lua",
        "markdown",
        "markdown_inline",
        "python",
        "regex",
        "rust",
        "sql",
        "toml",
        "tsx",
        "typescript",
        "vim",
        "vimdoc",
        "xml",
        "yaml",
      })
    end,
  },

  -- ──────────────────────────────────────────────────────────────────────
  -- Colorscheme: keep tokyonight (closest to Monokai Pro used in VS Code)
  -- Uncomment the block below to switch to catppuccin-mocha instead.
  -- ──────────────────────────────────────────────────────────────────────
  {
    "LazyVim/LazyVim",
    opts = { colorscheme = "catppuccin-mocha" },
  },

  -- ──────────────────────────────────────────────────────────────────────
  -- Formatters: mapeo filetype → formateador(es)
  -- Mason provee las herramientas; conform las orquesta al guardar
  -- ──────────────────────────────────────────────────────────────────────
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        -- Python todo vía ruff
        python = { "ruff_format", "ruff_fix", "ruff_organize_imports" },
        -- C / C++ via clang-format
        c = { "clang-format" },
        cpp = { "clang-format" },
        -- Terraform / HCL via hclfmt
        terraform = { "hclfmt" },
        tf = { "hclfmt" },
        hcl = { "hclfmt" },
        -- PostgreSQL (se suma a sqlfmt general)
        sql = { "pgformatter", "sqlfmt" },
      },
    },
  },

  -- ──────────────────────────────────────────────────────────────────────
  -- Biome (mirrors biomejs.biome): format with biome when the project has
  -- a biome.json(c); otherwise fall back to prettier (formatting.prettier extra).
  -- Function opts so it runs after the prettier extra and overrides its lists.
  -- ──────────────────────────────────────────────────────────────────────
  {
    "stevearc/conform.nvim",
    opts = function(_, opts)
      opts.formatters = opts.formatters or {}
      opts.formatters.biome = { require_cwd = true }
      opts.formatters_by_ft = opts.formatters_by_ft or {}
      for _, ft in ipairs({
        "javascript",
        "javascriptreact",
        "typescript",
        "typescriptreact",
        "json",
        "jsonc",
        "css",
      }) do
        opts.formatters_by_ft[ft] = { "biome", "prettier", stop_after_first = true }
      end
    end,
  },

  -- ──────────────────────────────────────────────────────────────────────
  -- nvim-jdtls: the lang.java extra always injects Mason's lombok.jar as a
  -- -javaagent. Guard for when jdtls resolves from a non-Mason PATH (no jar);
  -- a missing javaagent jar makes the JVM abort on startup.
  -- ──────────────────────────────────────────────────────────────────────
  {
    "mfussenegger/nvim-jdtls",
    opts = function(_, opts)
      local lombok = vim.fn.expand("$MASON/share/jdtls/lombok.jar")
      if vim.fn.filereadable(lombok) == 0 then
        opts.cmd = { vim.fn.exepath("jdtls") }
      end
    end,
  },

  -- ──────────────────────────────────────────────────────────────────────
  -- LSP: extra servers not covered by any extra (Mason installs them).
  -- helm_ls: LazyVim has no Helm extra. lemminx: XML. biome: only attaches
  -- in projects with biome.json(c) (root markers).
  -- ──────────────────────────────────────────────────────────────────────
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        bashls = {},
        sqlls = {},
        helm_ls = {},
        taplo = {},
        lemminx = {},
        biome = {},
        -- kotlin-language-server 1.3.x crashes on Java 22+ (old Kotlin
        -- compiler); run it with the newest JDK 11-21 when one is installed.
        kotlin_language_server = {
          cmd_env = (function()
            local home = require("config.java").find_home(11, 21)
            return home and { JAVA_HOME = home } or nil
          end)(),
        },
      },
    },
  },

  -- ──────────────────────────────────────────────────────────────────────
  -- Trouble: keep diagnostic signs  (mirrors usernamehw.errorlens)
  -- ──────────────────────────────────────────────────────────────────────
  {
    "folke/trouble.nvim",
    opts = { use_diagnostic_signs = true },
  },

  -- ──────────────────────────────────────────────────────────────────────
  -- Rainbow CSV: colorea columnas en archivos CSV/TSV
  -- ──────────────────────────────────────────────────────────────────────
  {
    "mechatroner/rainbow_csv",
    ft = { "csv", "tsv", "csv_semicolons" },
    init = function()
      vim.g.rainbow_csv_autodetect = 1
    end,
  },

  -- ──────────────────────────────────────────────────────────────────────
  -- package-info.nvim: muestra versión disponible de npm packages
  -- en package.json (similar a VersionLens de VSCode)
  -- Usá <leader>pt (toggle), <leader>pu (update), <leader>pd (details)
  -- ──────────────────────────────────────────────────────────────────────
  {
    "vuki656/package-info.nvim",
    dependencies = {
      "MunifTanjim/nui.nvim",
    },
    ft = "json",
  },

  -- ──────────────────────────────────────────────────────────────────────
  -- Snacks.nvim: colección de micro-plugins QoL
  -- LazyVim ya lo registra; aquí activamos explícitamente cada módulo.
  -- ──────────────────────────────────────────────────────────────────────
  {
    "folke/snacks.nvim",
    opts = {
      -- ── Core ────────────────────────────────────────────────────────
      -- Deshabilita plugins pesados en archivos grandes (>1 MB)
      bigfile = { enabled = true },
      -- Pantalla de inicio / welcome screen
      dashboard = { enabled = true },
      -- Árbol de archivos (picker disfrazado de explorador)
      explorer = { enabled = true },
      -- Buscador principal (reemplaza Telescope)
      picker = {
        enabled = true,
        sources = {
          explorer = {
            layout = {
              layout = {
                position = "right",
              },
            },
          },
        },
      },
      -- Renderiza el archivo inmediatamente antes de cargar plugins
      quickfile = { enabled = true },
      -- Reemplaza vim.notify con notificaciones flotantes
      notifier = {
        enabled = true,
        timeout = 3000, -- ms que dura la notificación
      },

      -- ── UI / Edición ────────────────────────────────────────────────
      -- Guías de indentación con resaltado del scope activo
      indent = { enabled = true },
      -- Reemplaza vim.ui.input con un float más bonito
      input = { enabled = true },
      -- Detección de scopes, text objects y saltos (treesitter/indent)
      scope = { enabled = true },
      -- Columna de estado mejorada (números, signos git, fold)
      statuscolumn = { enabled = true },
      -- Resalta todas las referencias LSP del símbolo bajo el cursor
      words = { enabled = true },
      -- Scroll suavizado
      scroll = { enabled = true },

      -- ── Extras ──────────────────────────────────────────────────────
      -- Abre LazyGit en float con colorscheme y integración Neovim
      lazygit = { enabled = true },
      -- Terminales flotantes y splits togglables
      terminal = { enabled = true },
      -- Modo zen / distraction-free
      zen = { enabled = true },
      -- Atenúa el código fuera del scope activo (complementa scope)
      dim = { enabled = true },
      -- Buffers temporales con archivo persistente en disco
      scratch = { enabled = true },
    },
  },
}
