return {
    -- THEMES ==================================================================
  { "rktjmp/shipwright.nvim", },
  { "folke/tokyonight.nvim" },
  { "Mofiqul/vscode.nvim" },
  { "rktjmp/lush.nvim" },
  { "rockyzhang24/arctic.nvim" },
  { "kaiuri/nvim-juliana" },
  { 'RostislavArts/naysayer.nvim' },
  { "rebelot/kanagawa.nvim" },
  { "Shatur/neovim-ayu" },
  { "savq/melange-nvim" },
  { "maxmx03/solarized.nvim",
    config = function(_, opts)
      require('solarized').setup(opts)
    end,
  },
  { "sainnhe/gruvbox-material",
    config = function()
      pattern = 'gruvbox-original'
      vim.g.gruvbox_material_foreground = 'original'
      vim.g.gruvbox_material_enable_italic = '0'
      vim.g.gruvbox_material_disable_italic_comment = '1'
      vim.g.gruvbox_material_background = 'hard'
      -- vim.g.gruvbox_material_transparent_background = '2'
    end
  },
  { "p00f/alabaster.nvim" },
  { "zekzekus/menguless" },
  { "scottmckendry/cyberdream.nvim" },
  { "iibe/gruvbox-high-contrast" },
  { "karoliskoncevicius/distilled-vim" },
  { "preservim/vim-colors-pencil" },
  { "andreasvc/vim-256noir" },
  { "talha-akram/noctis.nvim" },
  { "Mofiqul/dracula.nvim" },
  { "zootedb0t/citruszest.nvim" },
  { "rose-pine/neovim", name = "rose-pine" },
  { "loctvl842/monokai-pro.nvim" },
  { 'mhartington/oceanic-next' },
  { 'nyngwang/nvimgelion' },
  { 'cpea2506/one_monokai.nvim' },
  { "EdenEast/nightfox.nvim" },
  { "WTFox/jellybeans.nvim",
    config = function()
      require('jellybeans').setup({
        italics = false,
      })
    end
  },
  { "darianmorat/gruvdark.nvim" },
  { "ab-dx/ares.nvim" },
  { "Sly-Harvey/radium.nvim" },
  { "alaric/nortia.nvim" },
  { "2giosangmitom/nightfall.nvim" },
  { "armannikoyan/rusty" },
  { "jackplus-xyz/binary.nvim" },
  { "kepano/flexoki" },
  { "nickkadutskyi/jb.nvim" },
  { "Kaikacy/Lemons.nvim", },

  -- GENERAL UTILITIES =========================================================
  { "folke/which-key.nvim", lazy = true },
  { 'stevearc/oil.nvim',
    opts = {},
    dependencies = { "nvim-tree/nvim-web-devicons" },
    lazy = false,
  },
  { 'nvim-telescope/telescope.nvim', tag = '0.1.8',
    dependencies = { 'nvim-lua/plenary.nvim' },
    config = function()
      require("telescope").setup({
        pickers = {
          colorscheme = {
            enable_preview = true
          }
        },
        defaults = {
          layout_strategy = 'vertical',
          borderchars = {
            "─", "│", "─", "│", "┌", "┐", "┘", "└"
          }
        }
      })
    end
  },
  { 'nvim-lualine/lualine.nvim',
    dependencies = 'nvim-tree/nvim-web-devicons',
    config = function()
      require("lualine").setup({
        options = {
          component_separators = { left = '', right = '' },
          section_separators = { left = '', right = '' },
        },
        sections = {
          lualine_a = {'mode'},
          lualine_b = {'branch', 'diff', 'diagnostics'},
          lualine_c = {'filename'},
          lualine_x = {'filetype'},
          lualine_y = {'progress'},
          lualine_z = {'location'}
        },
      })
    end
  },
  { 'windwp/nvim-autopairs',
    event = "InsertEnter",
    config = true
  },

  -- COSMETIC ==================================================================
  { "lukas-reineke/indent-blankline.nvim",
    main = "ibl",
    opts = {},
    config = function()
      require("ibl").setup({
        indent = {
          char = '▏'
        },
        scope = {
          show_start = false,
          show_end = false
        }
      })
    end
  },
  { "lukas-reineke/virt-column.nvim",
    opts = {},
    config = function()
      require("virt-column").setup({
        char = '▏',
      })
    end
  },

  -- LSP =======================================================================
  { "nvim-treesitter/nvim-treesitter",
    branch = 'master',
    lazy = false,
    build = ":TSUpdate",
    config = function()
      require("nvim-treesitter.configs").setup({
      ensure_installed = {
       "javascript",
       "lua",
       "vim",
       "vimdoc",
       "c",
       "cpp",
       "query"
      },
      sync_install = false,
      auto_install = true,
      highlight = {
       enable = true,
       additional_vim_regex_highlighting = false,
      },
    })
    end
  },
  { 'mason-org/mason.nvim'},
  { 'mason-org/mason-lspconfig.nvim'},
  { 'hrsh7th/cmp-nvim-lsp'},
  { 'hrsh7th/nvim-cmp'},
  { 'neovim/nvim-lspconfig',
    config = function()
      require('mason').setup()
      require('mason-lspconfig').setup({
        ensure_installed = {
          'lua_ls',
          'rust_analyzer',
          'omnisharp',
          'pyright',
          'clangd',
        },
      })

      vim.lsp.config('lua_ls', {
          settings = {
              Lua = {
                  runtime = {
                      version = "LuaJIT"
                  },
                  diagnostics = {
                      globals = { 'vim' }
                  },
                  workspace = {
                      library = { vim.env.VIMRUNTIME },
                      checkThirdParty = false
                  },
                  telemetry = {
                      enable = false
                  }
              }
          }
      })

      vim.lsp.enable({
        'lua_ls',
        'rust_analyzer',
        'omnisharp',
        'pyright',
        'clangd',
      })

      local cmp = require('cmp')
      cmp.setup({
        sources = {
          {name = 'nvim_lsp'},
        },
        snippet = {
          expand = function(args)
            vim.snippet.expand(args.body)
          end,
        },
        mapping = cmp.mapping.preset.insert({}),
      })
    end
  },
  { "rachartier/tiny-inline-diagnostic.nvim",
    event = "VeryLazy", -- Or `LspAttach`
    priority = 1000, -- needs to be loaded in first
    config = function()
      -- vim.diagnostic.config({ virtual_text = false }) -- Only if needed in your configuration, if you already have native LSP diagnostics
      require('tiny-inline-diagnostic').setup({
        preset = "classic",
        -- preset = "minimal",
        -- transparent_bg = false,
        options = {
          multilines = {
            enabled = true,
            always_show = true,
          },
          enable_on_insert = true,
        }
      })
    end
  }
}
