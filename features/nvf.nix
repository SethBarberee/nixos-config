{pkgs, ...}: {
    programs.nvf = {
        enable = true;
        settings = {
            vim.opts = {
                cursorline = true;
                title = true;
                number = true;
                confirm = true;
                ignorecase = true;
                smartcase = true;
                showmode = false;
                timeoutlen = 200;
                updatetime = 100;
                winborder = "rounded";

                tabstop = 4;
                softtabstop = 4;
                shiftwidth = 4;
                expandtab = true;
                autoindent = true;

                splitbelow = true;
                splitright = true;
                scrolloff = 8;

                foldmethod = "syntax";
                foldexpr = "syntax";
                foldcolumn = "1";
                foldlevelstart = 99;

                signcolumn = "auto:1";
                completeopt = "menu,menuone,noselect";

                spelllang = "en_us";
            };
            vim.viAlias = true;
            vim.vimAlias = true;

            vim.globals = {
                mapleader = " ";
                maplocalleader = ",";
            };

            vim.lsp = {
                enable = true;
                lspconfig.enable = true;
            };
            vim.languages = {
                nix.enable = true;
                nix.lsp.servers = ["nixd"];
                clang.enable = true;
                enableTreesitter = true;
                enableFormat = true;
            };
            vim.autocomplete.blink-cmp = {
                enable = true;
                setupOpts.keymap.preset = "super-tab";
                friendly-snippets.enable = true;
            };
            vim.mini = {
                starter.enable = true;
                bracketed.enable = true;
                indentscope.enable = true;
            };
            vim.treesitter.context.enable = true;
            vim.ui.borders = {
                enable = true;
                globalStyle = "rounded";
                plugins = {
                        nvim-cmp.enable = true;
                };
            };
            vim.ui.nvim-ufo.enable = true;
            vim.ui.colorizer.enable = true;
            vim.ui.illuminate.enable = true;
            vim.ui.ui2.enable = true;
            vim.statusline.lualine.enable = true;
            vim.telescope = {
                enable = true;
                mappings = {
                        diagnostics = "<leader>td";
                        treesitter = "<leader>tf";
                        liveGrep = "<leader>tg";
                        helpTags = "<leader>th";
                        gitFiles = "<leader>ti";
                };   
            };
            vim.notes.todo-comments.enable = true;
            vim.snippets.luasnip.enable = true;
            vim.git.gitsigns.enable = true;
            vim.comments.comment-nvim.enable = true;
            vim.visuals.hlargs-nvim = {
                enable = true;
                setupOpts = {
                    color = "#95ffa4";
                    hl_priority = 10000;
                };
            };
            vim.visuals.fidget-nvim = {
                enable = true;
                setupOpts = {
                    progress.ignore_done_already = true;
                    progress.suppress_on_insert = true;
                };
            };

            vim.startPlugins = with pkgs.vimPlugins; [
                    glance-nvim
                    night-owl-nvim
                    # nvim-treesitter.withAllGrammars
                    quicker-nvim
                    vim-gutentags
                    # which-key-nvim
                    vim-startuptime
                    vim-fugitive
                    nvim-web-devicons
            ];
        };
    };
}
