local function get_pkg_path(pkg, path)
  local root = vim.env.MASON or (vim.fn.stdpath 'data' .. '/mason')
  path = path or ''
  return root .. '/packages/' .. pkg .. '/' .. path
end

return {
  'neovim/nvim-lspconfig',

  dependencies = {
    { 'mason-org/mason.nvim', opts = {} },
    'mason-org/mason-lspconfig.nvim',

    -- Useful status updates for LSP.
    { 'j-hui/fidget.nvim', opts = {} },
  },

  config = function()
    local mapl = function(keys, func, desc, buf, mode)
      mode = mode or 'n'
      vim.keymap.set(mode, keys, func, { buffer = buf, desc = '[L]SP ' .. desc })
    end
    local map = function(keys, func, desc, buf, mode)
      mode = mode or 'n'
      vim.keymap.set(mode, keys, func, { buffer = buf, desc = 'LSP ' .. desc })
    end

    vim.api.nvim_create_autocmd('LspAttach', {
      group = vim.api.nvim_create_augroup('disc-lsp-attach', { clear = true }),
      callback = function(event)
        mapl('<leader>lr', vim.lsp.buf.rename, '[R]ename', event.buf)
        mapl('<leader>la', vim.lsp.buf.code_action, 'Code [A]ction', event.buf)
        map('gR', require('telescope.builtin').lsp_references, '[G]oto [R]eferences', event.buf)
        map('gi', require('telescope.builtin').lsp_implementations, '[G]oto [I]mplementation', event.buf)
        map('gd', require('telescope.builtin').lsp_definitions, '[G]oto [D]efinition', event.buf)
        map('gD', vim.lsp.buf.declaration, '[G]oto [D]eclaration', event.buf)
        mapl('<leader>ls', require('telescope.builtin').lsp_document_symbols, 'Open Document [S]ymbols', event.buf)
        mapl('<leader>lS', require('telescope.builtin').lsp_dynamic_workspace_symbols, 'Open Workspace [S]ymbols', event.buf)
        mapl('<leader>lt', require('telescope.builtin').lsp_type_definitions, 'Goto [T]ype Definition', event.buf)
        map('K', vim.lsp.buf.hover, 'Hover', event.buf)
        map('H', vim.lsp.buf.signature_help, 'Signature [H]elp', event.buf)

        -- This function resolves a difference between neovim nightly (version 0.11) and stable (version 0.10)
        ---@param client vim.lsp.Client
        ---@param method vim.lsp.protocol.Method
        ---@param bufnr? integer some lsp support methods only in specific files
        ---@return boolean
        local function client_supports_method(client, method, bufnr)
          return client:supports_method(method, bufnr)
        end

        -- The following two autocommands are used to highlight references of the
        -- word under your cursor when your cursor rests there for a little while.
        --    See `:help CursorHold` for information about when this is executed
        --
        -- When you move your cursor, the highlights will be cleared (the second autocommand).
        local client = vim.lsp.get_client_by_id(event.data.client_id)
        if client and client_supports_method(client, vim.lsp.protocol.Methods.textDocument_documentHighlight, event.buf) then
          local highlight_augroup = vim.api.nvim_create_augroup('disc-lsp-highlight', { clear = false })
          vim.api.nvim_create_autocmd({ 'CursorHold', 'CursorHoldI' }, {
            buffer = event.buf,
            group = highlight_augroup,
            callback = vim.lsp.buf.document_highlight,
          })

          vim.api.nvim_create_autocmd({ 'CursorMoved', 'CursorMovedI' }, {
            buffer = event.buf,
            group = highlight_augroup,
            callback = vim.lsp.buf.clear_references,
          })

          vim.api.nvim_create_autocmd('LspDetach', {
            group = vim.api.nvim_create_augroup('disc-lsp-detach', { clear = true }),
            callback = function(event2)
              vim.lsp.buf.clear_references()
              vim.api.nvim_clear_autocmds { group = 'disc-lsp-highlight', buffer = event2.buf }
            end,
          })
        end

        -- The following code creates a keymap to toggle inlay hints in your
        -- code, if the language server you are using supports them
        --
        -- This may be unwanted, since they displace some of your code
        if client and client_supports_method(client, vim.lsp.protocol.Methods.textDocument_inlayHint, event.buf) then
          mapl('<leader>lH', function()
            vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled { bufnr = event.buf })
          end, 'Toggle Inlay [H]ints')
        end
      end,
    })

    vim.lsp.config('lua_ls', {
      settings = {
        Lua = {
          completion = {
            callSnippet = 'Replace',
          },
          diagnostics = {
            globals = { 'vim' },
          },
        },
      },
    })

    vim.lsp.client.on_attach = function(client, bufnr)
      if client.name == 'clangd' then
        mapl('<leader>lw', function()
          vim.cmd 'LspClangdSwitchSourceHeader'
        end, 'Switch Between Source and Header', bufnr)
      end
    end

    -- -- Manually set up ocamllsp because we install it via opam rather than Mason
    -- local language_id_of = {
    --   menhir = 'ocaml.menhir',
    --   ocaml = 'ocaml',
    --   ocamlinterface = 'ocaml.interface',
    --   ocamllex = 'ocaml.ocamllex',
    --   reason = 'reason',
    --   dune = 'dune',
    -- }
    --
    -- vim.lsp.config('ocamllsp', {
    --   filetypes = { 'ocaml', 'menhir', 'ocamlinterface', 'ocamllex', 'reason', 'dune' },
    --   root_dir = function(bufnr, on_dir)
    --     local fname = vim.api.nvim_buf_get_name(bufnr)
    --     on_dir(require('lspconfig.util').root_pattern('*.opam', 'esy.json', 'package.json', '.git', 'dune-project', 'dune-workspace')(fname))
    --   end,
    --   get_language_id = function(_, ftype)
    --     return language_id_of[ftype]
    --   end,
    -- })
    -- vim.lsp.enable 'ocamllsp'
  end,
}
