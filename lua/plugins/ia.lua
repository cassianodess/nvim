return {
  -- GitHub Copilot
  {
    "github/copilot.vim",
    enabled = true,
    event = { "BufReadPre", "BufNewFile" },
    config = function()
      -- Desativa o mapeamento padrão da tecla Tab para não conflitar
      vim.g.copilot_no_tab_map = true

      -- Aceitar sugestão com Ctrl+Y (igual ao seu codeium#Accept)
      vim.keymap.set("i", "<C-y>", 'copilot#Accept("\\<CR>")', {
        expr = true,
        replace_keycodes = false,
        silent = true,
      })

      -- Recusar sugestao
      vim.keymap.set("i", "<C-x>", "<Plug>(copilot-dismiss)", { silent = true })

      -- Próxima sugestão (Next) com Ctrl+;
      vim.keymap.set("i", "<C-;>", "<Plug>(copilot-next)", { silent = true })

      -- Sugestão anterior (Previous) com Ctrl+,
      vim.keymap.set("i", "<C-,>", "<Plug>(copilot-previous)", { silent = true })

      -- Limpar/dispensar sugestão com Ctrl+N (igual ao seu codeium#Clear)
      vim.keymap.set("i", "<C-n>", "<Plug>(copilot-dismiss)", { silent = true })
    end,
  },
  -- CodeIum
  -- {
    -- 	"Exafunction/windsurf.vim",
    -- 	-- event = "BufEnter",
    -- 	enabled = true,
    -- 	event = { "BufReadPre", "BufNewFile" },
    -- 	config = function()
      -- 		-- Desabilita mapeamentos padrão do Codeium
      --      -- Codeium Auth
      --      -- url para login: https://windsurf.com/windsurf/signin?response_type=token&redirect_uri=show-auth-token&state=abc&scope=openid%20profile%20email&redirect_parameters_type=query&prompt=login
      --      --
      -- 		vim.g.codeium_enabled = true
      -- 		-- vim.g.codeium_disable_bindings = 1
      --
      -- 		-- Aceitar sugestão com Ctrl+Y
      -- 		vim.keymap.set("i", "<C-y>", function()
        -- 			return vim.fn["codeium#Accept"]()
        -- 		end, { expr = true, silent = true })
        --
        -- 		-- Ciclar sugestões com Ctrl+; e Ctrl+,
        -- 		-- vim.keymap.set("i", "<c-;>", function()
          -- 		--   return vim.fn
          -- 		-- end, { expr = true, silent = true })
          -- 		-- vim.keymap.set("i", "<c-,>", function()
            -- 		--   return vim.fn["codeium#CycleCompletions"](-1)
            -- 		-- end, { expr = true, silent = true })
            -- 		--
            -- 		-- Limpar sugestão com Ctrl+X
            -- 		vim.keymap.set("i", "<C-n>", function()
              -- 			return vim.fn["codeium#Clear"]()
              -- 		end, { expr = true, silent = true })
              -- 	end,
              -- },
              --


            }