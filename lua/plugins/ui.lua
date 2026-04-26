return {
  {
    "b0o/incline.nvim",
    event = "VeryLazy",
    config = function()
      local helpers = require("incline.helpers")
      require("incline").setup({
        window = {
          margin = { horizontal = 0, vertical = 0 },
        },
        render = function(props)
          local filename = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(props.buf), ":t")
          if filename == "" then
            filename = "[No Name]"
          end
          local ft_icon, ft_color = require("nvim-web-devicons").get_icon_color(filename)

          local res = {
            { ft_icon and { " ", ft_icon, " " } or "", guibg = ft_color or "none", guifg = ft_color and helpers.contrast_color(ft_color) or "none" },
            { " ", filename, " " },
          }

          if vim.api.nvim_get_option_value("modified", { buf = props.buf }) then
            res[2][2] = res[2][2] .. "● "
          end

          return res
        end,
      })
    end,
  },
  {
    "nvim-lualine/lualine.nvim",
    event = "VeryLazy",
    opts = function(_, opts)
      if not opts.sections then
        opts.sections = {}
      end
      opts.sections.lualine_c = {
        {
          "filename",
          path = 1, -- 1 = relative path
        },
      }
      return opts
    end,
  },
  {
    "akinsho/bufferline.nvim",
    opts = function(_, opts)
      opts.options = vim.tbl_deep_extend("force", opts.options or {}, {
        mode = "tabs",
        show_buffer_close_icons = false,
        show_close_icon = false,
      })
      return opts
    end,
  },
}
