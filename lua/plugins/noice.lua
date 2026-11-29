return {
  "folke/noice.nvim",
  event = "VeryLazy",
  opts = {
    notify = {
      stages = "fade_in_slide_out",
      timeout = 700,
      fps = 60,
      render = "compact",
    },
    views = {
      notify = {
        merge = true,
        replace = true,
      },
      mini = {
        win_options = {
          winblend = 0,
        },
      },
    },
    lsp = {
      -- override markdown rendering so that other plugins use **Treesitter**
      override = {
        ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
        ["vim.lsp.util.stylize_markdown"] = true,
      },
      -- signature help is handled by blink.cmp (noice's popup steals the cursor
      -- when signature help is requested again while it is open)
      signature = {
        enabled = false,
      },
    },
    -- you can enable a preset for easier configuration
    presets = {
      bottom_search = true, -- use a classic bottom cmdline for search
      command_palette = true, -- position the cmdline and popupmenu together
      long_message_to_split = true, -- long messages will be sent to a split
      inc_rename = false, -- enables an input dialog for inc-rename.nvim
      lsp_doc_border = false, -- add a border to hover docs and signature help
    },
  },
  dependencies = {
    "MunifTanjim/nui.nvim",
    "rcarriga/nvim-notify",
  },
}
