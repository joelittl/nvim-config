return {
    -- COLORS ==================================================================
  { "Kaikacy/Lemons.nvim",
    config = function()
      require("lemons").setup({
          italic_comments = false
      })
    end
  },
  { "g-kirti/hardhat.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      require("hardhat").setup({
        -- optional settings
      })
      vim.cmd.colorscheme("hardhat")
    end,
  },
  { "mcauley-penney/techbase.nvim",
    opts = {
      italic_comments = false,
      transparent = false,
      hl_overrides = {},
    },
    init = function() vim.cmd.colorscheme("techbase") end,
    priority = 1000
  },
  { 'wuelnerdotexe/vim-enfocado' },
  { "voylin/godot_color_theme" },
  { "0x-ximon/acario.nvim" },

  -- GENERAL UTILITIES =========================================================
  { "folke/which-key.nvim", lazy = true },
  { 'stevearc/oil.nvim',
    opts = {},
    dependencies = { "nvim-tree/nvim-web-devicons" },
    lazy = false,
    config = function()
      require("oil").setup({
        view_options = {
          show_hidden = true
        }
      })
      vim.keymap.set('n', "-", "<CMD>Oil<CR>")
    end
  },
  { 'nvim-telescope/telescope.nvim', version = '*',
    dependencies = {
      'nvim-lua/plenary.nvim',
      { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
    },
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
      local builtin = require('telescope.builtin')
      vim.keymap.set('n', '<leader>ff', builtin.find_files)
      vim.keymap.set('n', '<leader>fg', builtin.live_grep)
      vim.keymap.set('n', '<leader>fb', builtin.buffers)
      vim.keymap.set('n', '<leader>fh', builtin.help_tags)
      vim.keymap.set('n', '<leader>fc', builtin.colorscheme)
      vim.keymap.set('n', '<leader>gd', builtin.lsp_definitions)
      vim.keymap.set('n', '<leader>gr', builtin.lsp_references)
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
  { 'psliwka/termcolors.nvim' },

  -- COSMETIC ==================================================================
  { 'saghen/blink.indent',
    config = function()
      require('blink.indent').setup({
        static = {
          char = '▏',
        },
        scope = {
          char = '▏',
          highlights = { 'BlinkIndentBlue' },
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
  { "neovim/nvim-lspconfig" },
  { "nvim-treesitter/nvim-treesitter",
    lazy = false,
    build = ":TSUpdate",
  },
  { "jmbuhr/otter.nvim" }, -- for combining lsps when one file contains multiple languages
  {
    'saghen/blink.cmp',
    dependencies = { 'rafamadriz/friendly-snippets' },
    version = '1.*',
    ---@module 'blink.cmp'
    ---@type blink.cmp.Config
    opts = {
      keymap = { preset = 'default' },
      appearance = {
        nerd_font_variant = 'mono'
      },
      completion = { documentation = { auto_show = false } },
      sources = {
        default = { 'lsp', 'path', 'snippets', 'buffer' },
      },
      fuzzy = { implementation = "prefer_rust_with_warning" }
    },
    opts_extend = { "sources.default" }
  }
}
