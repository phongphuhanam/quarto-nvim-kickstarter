return {
  -- https://github.com/chrisgrieser/nvim-lsp-endhints
  {
    'chrisgrieser/nvim-lsp-endhints',
    event = 'LspAttach',
    opts = {}, -- required, even if empty
  },
  {
    'lervag/vimtex',
    lazy = false, -- we don't want to lazy load VimTeX
    -- tag = "v2.15", -- uncomment to pin to a specific release
    init = function()
      -- VimTeX configuration goes here, e.g.
      -- In init.lua
      vim.g.tex_flavor = 'latex'
      -- Viewer selection, probed from the session, not hardcoded:
      --  * X session (DISPLAY + xdotool): 'wzathura' -- pgrep-based view that
      --    hands --synctex-forward to the running single-instance zathura and
      --    finds its window via xdotool (see autoload/vimtex/view/wzathura.vim).
      --  * Wayland session: upstream 'zathura' -- there is no standard CLI for
      --    Wayland window ids, so this branch only works once vimtex grows
      --    native Wayland support; it is the seam for that day.
      --  * VIMTEX_VIEW_METHOD overrides the probe by hand.
      local function pick_view_method()
        local override = vim.env.VIMTEX_VIEW_METHOD
        if override ~= nil and override ~= "" then
          return override
        end
        if vim.env.DISPLAY ~= nil and vim.env.DISPLAY ~= ""
            and vim.fn.executable("xdotool") == 1 then
          return "wzathura"
        end
        if vim.env.WAYLAND_DISPLAY ~= nil and vim.env.WAYLAND_DISPLAY ~= ""
          then
          return "zathura"
        end
        return "wzathura"
      end
      vim.g.vimtex_view_method = pick_view_method()

      -- vim.g.vimtex_quickfix_open_on_warning = 0
      vim.g.vimtex_quickfix_mode = 0
      -- let g:vimtex_view_method = 'zathura'
      -- vim.g.vimtex_view_zathura_options = '--mode fullscreen'

      vim.g.vimtex_view_forward_search_on_start = 0

      vim.g.vimtex_compiler_method = 'latexmk'
      vim.g.vimtex_compiler_latexmk = {
        out_dir = '/dev/shm/vimtex_build/',
        options = {
          '-pdf',
          '-interaction=nonstopmode',
          '-synctex=1',
          '-file-line-error',
          '-max-print-line=200',
        },
      }

      vim.g.vimtex_doc_enabled = 0
      vim.g.vimtex_complete_enabled = 0
      vim.g.vimtex_imaps_enabled = 0

      vim.g.vimtex_syntax_enabled = 1
      vim.g.vimtex_syntax_conceal_disable = 1
      -- Configure concealment (replaces LaTeX commands with symbols like α)
      -- vim.g.vimtex_syntax_conceal = {
      --   additions = 1,
      --   bibtex = 1,
      --   greek = 1,
      --   math_bounds = 1,
      --   sections = 1,
      --   styles = 1,
      -- }
      -- vim.g.vimtex_view_method = 'general'
      -- vim.g.vimtex_view_general_options = 'okular'
      -- vim.g.vimtex_view_general_options = '--unique file:@pdf#src:@line@tex'
    end,
    vim.keymap.set('n', '<F2>', ':VimtexView<cr>', { desc = 'VimTexView current cursors' }),
  },
}
