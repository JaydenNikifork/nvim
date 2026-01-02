local bindings = require('consts.bindings')

return {
  "nvim-neo-tree/neo-tree.nvim",
  branch = "v3.x",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-tree/nvim-web-devicons", -- optional, for nice icons
    "MunifTanjim/nui.nvim",
  },
  config = function ()
    local neotree = require("neo-tree")

    vim.keymap.set('n', bindings.neotreeToggle, ':Neotree toggle<CR>', { desc = 'Toggle Explorer' })

    neotree.setup({
      close_if_last_window = true,
      popup_border_style = "rounded",
      default_component_configs = {
        indent = { padding = 0 },
      },
      window = {
        width = 25,
      },
      filesystem = {
        follow_current_file = {
          enabled = true,
        },
        filtered_items = {
          visible = true,
          hide_dotfiles = false,
          hide_gitignored = true,
        },
      },
      sort_function = function (a, b)
        if a.type == b.type and a.type == "directory" then
          return a.path < b.path
        end

        if a.type == "directory" then return true
        elseif a.type == "directory" then return false
        end

        local a_ext = a.path:match("%.(%w+)$") or ""
        local b_ext = b.path:match("%.(%w+)$") or ""

        if a_ext == b_ext then return a.path < b.path
        else return a_ext < b_ext
        end
      end
    })
  end
}
