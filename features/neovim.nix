{ pkgs, ... } : {
  programs.neovim = {
    enable = true;
    viAlias = true;
    vimAlias = true;
    defaultEditor = true;
    withRuby = false;
    withPerl = false;
    withNodeJs = false;
    withPython3 = true;
    plugins = with pkgs.vimPlugins; [
      blink-cmp
      gitsigns-nvim
      glance-nvim
      hlargs-nvim
      lualine-nvim
      mini-bracketed
      mini-indentscope
      mini-starter
      night-owl-nvim
      nvim-colorizer-lua
      nvim-lspconfig
      nvim-treesitter-context
      nvim-treesitter.withAllGrammars
      quicker-nvim
      vim-gutentags
      which-key-nvim
      vim-startuptime
      vim-fugitive
      nvim-web-devicons
      todo-comments-nvim
    ];
    initLua = ''

      vim.loader.enable()
      vim.opt.cursorline = true
      vim.opt.title = true
      vim.opt.number = true
      vim.opt.confirm = true
      vim.opt.ignorecase = true
      vim.opt.smartcase = true
      vim.opt.showmode = false
      vim.opt.timeoutlen = 200
      vim.opt.updatetime = 100
      vim.opt.winborder = 'rounded'
      vim.opt.termguicolors = true

      -- Indent
      vim.opt.tabstop = 4
      vim.opt.softtabstop = 4
      vim.opt.shiftwidth = 4
      vim.opt.expandtab = true
      vim.opt.autoindent = true

      vim.opt.swapfile = false
      vim.opt.mouse = 'a'
      vim.opt.clipboard = "unnamedplus"
      vim.opt.splitbelow = true
      vim.opt.splitright = true
      vim.opt.shortmess = 'FaWc'
      vim.opt.scrolloff = 8 -- keep at least 8 lines (based off @ThePrimeagen)

      vim.opt.foldmethod = 'syntax'
      vim.opt.foldcolumn = '1'
      vim.opt.foldlevelstart = 99

      vim.opt.signcolumn = 'auto:1' -- only keep one column to make things nicier
      vim.opt.completeopt = "menu,menuone,noselect"

      vim.opt.spelllang = "en_us"

      -- Create an augroup to group all of our commands
      local group_id = vim.api.nvim_create_augroup("init.lua", {}) -- defaults to clear = true

      -- Line numbers
      -- List of filetypes to ignore my relativenumber/number settings
      local number_ftToIgnore = {
          ['help'] = true,
          ['Glance'] = true,
          ['Navbuddy'] = true,
          ['lazy'] = true,
          ['neo-tree'] = true,
          ['qf'] = true
      }

      vim.api.nvim_create_autocmd({ "BufEnter", "FocusGained", "InsertLeave" }, {
          pattern = { "*" },
          group = group_id,
          callback = function()
              -- NOTE: vista likes to use different filetype names so
              -- we just check to see if it contains vista
              if not number_ftToIgnore[vim.bo.filetype] and not string.find(vim.bo.filetype, 'vista') then
                  vim.opt.relativenumber = true
              else
                  vim.opt.number = false
                  vim.opt.relativenumber = false
              end
          end
      })
      vim.api.nvim_create_autocmd({ "BufLeave", "FocusLost", "InsertEnter" }, {
          pattern = { "*" },
          group = group_id,
          callback = function()
              if not number_ftToIgnore[vim.bo.filetype] then
                  vim.opt.relativenumber = false
                  vim.opt.number = true
              end
          end
      })

      vim.g.mapleader = " "      -- Change leader to space which is easier to reach
      vim.g.maplocalleader = ',' -- Change localleader to ,

      vim.keymap.set('n', 'Q', '<nop>', { desc = 'no need for ex mode' })

      vim.keymap.set('n', 'yy', '"+yy', { desc = 'Yank to system clipboard' })
      vim.keymap.set('n', 'dd', '"+dd', { desc = 'Delete and copy to system clipboard' })
      vim.keymap.set('n', 'p', '"+gP', { desc = 'Paste from system clipboard' })


      -- From @ThePrimeagan: autocenter the next match on the screen
      vim.keymap.set('n', 'n', "nzzzv")
      vim.keymap.set('n', 'N', "Nzzzv")

      vim.keymap.set('n', '<C-c>', '"+yy', { desc = 'Copy to system clipboard' })
      vim.keymap.set('v', '<C-c>', '"+y', { desc = 'Copy to system clipboard' })
      vim.keymap.set('n', '<C-x>', '"+dd', { desc = 'Cut to system clipboard' })
      vim.keymap.set('v', '<C-x>', '"+d', { desc = 'Cut to system clipboard' })

      vim.keymap.set('n', '<Right>', ':bnext<CR>', { desc = 'move to next buffer' })
      vim.keymap.set('n', '<Left>', ':bprev<CR>', { desc = 'move to previous buffer' })
      vim.keymap.set('n', '<leader>T', ':enew<CR>', { desc = 'open a new buffer' })

      -- NOTE: more lsp mappings that I like. Some are handled by glances
      vim.keymap.set('n', '<leader>lc', vim.lsp.buf.code_action, { desc = 'lsp-code_action' })
      vim.keymap.set('n', '<leader>lD', vim.lsp.buf.declaration, { desc = 'lsp-declaration' })
      vim.keymap.set('n', '<leader>lf', vim.lsp.buf.format, { desc = 'lsp-formatting' })
      vim.keymap.set('n', '<leader>lI', "<cmd>LspCapabilities<cr>", { desc = 'lsp-capabilities' })
      vim.keymap.set('n', '<leader><c-k>', '<cmd>lua vim.lsp.buf.signature_help()<cr>', { desc = 'lsp-sighelp' })
      vim.keymap.set('n', '<leader>lR', vim.lsp.buf.rename, { desc = 'lsp-rename' })
      vim.keymap.set('n', '<leader>lr', vim.lsp.buf.references, { desc = 'lsp-references' })
      vim.keymap.set('n', '<leader>l0', vim.lsp.buf.document_symbol, { desc = 'lsp-docsymbol' })
      vim.keymap.set('n', '<leader>lW', vim.lsp.buf.workspace_symbol, { desc = 'lsp-workspacesymbol' })
      vim.keymap.set('n', '<leader>ll', vim.lsp.codelens.run, { desc = 'lsp-codelens-run' })


           require('which-key').setup {
            win = {
                 border = "rounded",
             },
             disable = { filetypes = { "neo-tree" } },
             plugins = {
                 spelling = {
                     enabled = true,
                 },
             },
             icons = {
                 mappings = false -- disable icons for which-key
             }
           }

           require('colorizer').setup {
             filetypes = {
                 "*",         -- highlight all filetypes
                 "!neo-tree", -- neo-tree has # numbers and we don't want that to highlight
             }
           }
           require('mini.bracketed').setup()
           require('mini.indentscope').setup()
           require('mini.starter').setup()
           require('gitsigns').setup {
                attach_to_untracked = false,
                preview_config = {
                    border = 'rounded',
                },
           }
           require('blink.cmp').setup {

             cmdline = {
                 keymap = { preset = 'default' },
                 completion = {
                     menu = {
                         auto_show = function(_)
                             return vim.fn.getcmdtype() == ':'
                             -- enable for inputs as well, with:
                             -- or vim.fn.getcmdtype() == '@'
                         end,
                     }
                 },
             },

             keymap = {
                 preset = 'super-tab',
                 -- Adding both Ctrl-Y and Enter keys because I can't decide on selection and
                 -- I like super tab for snippets/cmdline
                 ['<C-y>'] = { 'select_and_accept' },
                 ['<CR>'] = { 'accept', 'fallback' },
             },

           }
           require('lualine').setup()

           require('glance').setup()

           require('hlargs').setup {
           	color = "#95ffa4",
             hl_priority = 10000,
           }

           vim.g.gutentags_ctags_exclude = {
               '*.git', '*.svg', '*.hg',
               '*/tests/*',
               'build',
               'dist',
               '*sites/*/files/*',
               'bin',
               'node_modules',
               'bower_components',
               'cache',
               'compiled',
               'docs',
               'example',
               'bundle',
               'vendor',
               '*.md',
               '*-lock.json',
               '*.lock',
               '*bundle*.js',
               '*build*.js',
               '.*rc*',
               '*.json',
               '*.min.*',
               '*.map',
               '*.bak',
               '*.zip',
               '*.pyc',
               '*.class',
               '*.sln',
               '*.Master',
               '*.csproj',
               '*.tmp',
               '*.csproj.user',
               '*.cache',
               '*.ccls-cache',
               '*.pdb',
               'tags*',
               'cscope.*',
               '*.css',
               '*.less',
               '*.scss',
               '*.exe', '*.dll',
               '*.mp3', '*.ogg', '*.flac',
               '*.swp', '*.swo',
               '*.bmp', '*.gif', '*.ico', '*.jpg', '*.png',
               '*.rar', '*.zip', '*.tar', '*.tar.gz', '*.tar.xz', '*.tar.bz2',
               '*.pdf', '*.doc', '*.docx', '*.ppt', '*.pptx',
           }

           --vim.g.gutentags_cache_dir = vim.fn.expand('~/.cache/vim/ctags/')

           --
           --" a -> acccess or export of class members
           --" i -> inheritance information
           --" l -> language of input file containing tag
           --" m -> implementation information
           --" n -> line number of tag definition
           --" S -> Signature of routine (prototype or parameter list)
           --
           vim.g.gutentags_ctags_extra_args = {
               '--tag-relative=yes',
               '--fields=+ailmnS',
           }


           vim.lsp.enable({'nixd', 'clangd'})
           vim.lsp.inlay_hint.enable()

           -- Global Keymaps for LSP functionality
           vim.keymap.set('n', 'K', vim.lsp.buf.hover, {})
           vim.keymap.set('n', 'gd', vim.lsp.buf.definition, {})
           vim.keymap.set('n', '<leader>ca', vim.lsp.buf.code_action, {})

           -- NOTE: setup autoformat
           local augroup_format = vim.api.nvim_create_augroup("Custom LSP Format", {}) -- defaults to clear = true

           local autocmd_format = function(async, filter)
                   vim.api.nvim_clear_autocmds { buffer = 0, group = augroup_format }
                   vim.api.nvim_create_autocmd("BufWritePre", {
                       buffer = 0,
                       callback = function()
                       vim.lsp.buf.format { async = async, filter = filter }
                       end,
                   })
           end

           local filetype_attach = setmetatable({
                   python = function()
                       autocmd_format(false)
                   end,
                   lua = function()
                       autocmd_format(false)
                   end,
                   c = function()
                       -- I want to use Ctags over the LSP stuff for PMD decomp since I
                       -- also have assembly files with tags that are referenced.
                       local current_dir = vim.fn.getcwd(-1, -1)
                       local basename = vim.fs.basename(current_dir)
                       --print(basename)
                       if basename == "pmd-red" or basename == "pmd-sky" then
                       vim.bo.tagfunc = ""
                   end

                   -- Register this custom command we get from Clangd LSP
                   vim.keymap.set('n', '<leader>la', '<cmd>ClangdSwitchSourceHeader<CR>', { noremap = true, silent = true })
                   end,
                   }, {
                    __index = function()
                           return function()
                           end
                        end,
                   })


           vim.api.nvim_create_autocmd('LspAttach', {
                   callback = function(ev)
                   local client = assert(vim.lsp.get_client_by_id(ev.data.client_id))

                   if client.server_capabilities.inlayHintProvider then
                   vim.lsp.inlay_hint.enable()
                   end

                   -- Setup codelens for supported LSPs
                   if client.server_capabilities.codeLensProvider then
                   vim.api.nvim_create_autocmd({ "BufEnter", "CursorHold", "InsertLeave" }, {
                           buffer = 0,
                           callback = function()
                                vim.lsp.codelens.enable()
                           end,
                        })
                   end

                   local bufnr = vim.api.nvim_get_current_buf()

                   local filetype = vim.api.nvim_get_option_value("filetype", { buf = bufnr })

                   filetype_attach[filetype](client)
                end
           })

            -- Taken from @pseudometapseudo on Reddit
            vim.api.nvim_create_user_command("LspCapabilities", function()
                local curBuf = vim.api.nvim_get_current_buf()
                local clients = vim.lsp.get_clients { bufnr = curBuf }

                for _, client in pairs(clients) do
                    local capAsList = {}
                    for key, value in pairs(client.server_capabilities) do
                        if value and key:find("Provider") then
                            local capability = key:gsub("Provider$", "")
                            table.insert(capAsList, "- " .. capability)
                        end
                    end
                    table.sort(capAsList) -- sorts alphabetically
                    local msg = "# " .. client.name .. "\n" .. table.concat(capAsList, "\n")
                    vim.notify(msg, vim.log.levels.TRACE, {
                        on_open = function(win)
                            local buf = vim.api.nvim_win_get_buf(win)
                            vim.api.nvim_set_option_value("tiletype", "markdown", { buf = buf })
                        end,
                        timeout = 14000,
                    })
                    vim.fn.setreg("+", "Capabilities = " .. vim.inspect(client.server_capabilities))
                end
            end, {})

            -- Noob coding from yours truly on a hex to decimal to stop using the internet just to figure these out
            vim.api.nvim_create_user_command("HexCalc", function()
                local input = vim.fn.input('Enter value in hex: ')
                local new_s = string.gsub(input, "0x", "")
                local num = tonumber(new_s, 16)
                if num == nil then return end
                vim.print(" = " .. num)
            end, {})

            --- Enable treesitter
            vim.api.nvim_create_autocmd('FileType', {
                pattern = { 'c', 'lua', 'rust', 'query', 'bash', 'make', 'arm', 'pory', 'poryscript', 'python' },
                callback = function() vim.treesitter.start() end,
            })

            -- NOTE: enable new UI for nvim 0.12
            require('vim._core.ui2').enable({})

    '';
  };
}
