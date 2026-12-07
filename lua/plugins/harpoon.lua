return {
  {
    "ThePrimeagen/harpoon",
    branch = "harpoon2",
    dependencies = { "nvim-lua/plenary.nvim" },
    config = function()
      local harpoon = require("harpoon")

      -- REQUIRED
      harpoon:setup()
      -- Additional config
      harpoon:extend({
        UI_CREATE = function(cx)
          vim.keymap.set("n", "<M-v>", function()
            harpoon.ui:select_menu_item({ vsplit = true })
          end, { buffer = cx.bufnr })

          vim.keymap.set("n", "<M-x>", function()
            harpoon.ui:select_menu_item({ split = true })
          end, { buffer = cx.bufnr })

          vim.keymap.set("n", "<M-t>", function()
            harpoon.ui:select_menu_item({ tabedit = true })
          end, { buffer = cx.bufnr })
        end,
      })

      --add file
      vim.keymap.set("n", "<leader>A", function()
        harpoon:list():add()
        local current_file = vim.fn.expand("%:t")
        print("added " .. current_file .. " to harpoon list")
      end, { desc = "Add current file to harpoon file list" } )

      --open harpoon file N in split / vsplit / new tab
      local open_cmds = { x = "split", v = "vsplit", t = "tabedit" }
      for key, cmd in pairs(open_cmds) do
        for i = 1, 9 do
          vim.keymap.set("n", "<leader>a" .. key .. i, function()
            local item = harpoon:list():get(i)
            if item then
              vim.cmd(cmd .. " " .. vim.fn.fnameescape(item.value))
            else
              print("no harpoon file at slot " .. i)
            end
          end, { desc = "Harpoon file " .. i .. " in " .. cmd })
        end
      end

      --toggle menu
      vim.keymap.set("n", "+", function() harpoon.ui:toggle_quick_menu(harpoon:list()) end)

    end
  },
}
