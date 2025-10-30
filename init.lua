vim.o.background = "light"
vim.cmd.colorscheme("PaperColor")

-- Fuente para Neovide
vim.o.guifont = "DejaVu Sans Mono:h24"

require('uimenu')
require('manuel')
require('number')
require('lua_setup')
require('autocompletado')
require('git_master')



return require('packer').startup(function(use)
    use 'hrsh7th/nvim-cmp'         -- Plugin principal de autocompletado
    use 'hrsh7th/cmp-buffer' 
    use {
      "lukas-reineke/indent-blankline.nvim",
      config = function()
        require("ibl").setup({
          indent = { char = "│" },
          scope = { enabled = false },
          exclude = {
            filetypes = { "help", "terminal", "dashboard", "lazy" },
          },
        })
      end
    }
    use {
        "ibhagwan/fzf-lua",
          requires = { "nvim-tree/nvim-web-devicons" } -- opcional
        }
    use 'wbthomason/packer.nvim'     -- Packer se gestiona a sí mismo
    use 'NLKNguyen/papercolor-theme' -- Tema PaperColor
    use {
      "nvim-neo-tree/neo-tree.nvim",
      branch = "v3.x",
      requires = {
        "nvim-lua/plenary.nvim",
        "nvim-tree/nvim-web-devicons", -- opcional, pero recomendado
        "MunifTanjim/nui.nvim",
      },
      config = function()
        require("neo-tree").setup({
            filesystem = {
                window = {
                  mappings = {
                    ["o"] = "open", -- asigna "i" a la acción de abrir archivo/carpeta
                  }
                }
              }
        })
      end
    } 
end)


