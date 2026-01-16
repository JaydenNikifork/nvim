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
        local a_path = a.path or ""
        local b_path = b.path or ""

        local a_type = a.type or ""
        local b_type = b.type or ""

        if a_type == b_type and a_type == "directory" then
          return a_path < b_path
        end

        if a_type == "directory" then return true
        elseif b_type == "directory" then return false
        end

        local a_ext = a_path:match("%.(%w+)$") or ""
        local b_ext = b_path:match("%.(%w+)$") or ""

        if a_ext == b_ext then return a_path < b_path
        else return a_ext < b_ext
        end
      end
    })
  end
}
