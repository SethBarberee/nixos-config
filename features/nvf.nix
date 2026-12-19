{pkgs, lib, ...}: {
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

            vim.clipboard.enable = true;

            vim.augroups = [
                {
                    name = "init.lua";
                    clear = true;
                }
            ];

            vim.autocmds = [
                {
                    event = [ "BufReadPost" ];
                    pattern = [ "*" ];
                    group = "init.lua";
                    callback = lib.mkLuaInline ''
                        function(args)
                            if vim.fn.line("'\"") >= 1 and vim.fn.line("'\"") <= vim.fn.line("$") then
                                vim.cmd.normal { "g`\"", bang = true }
                            end
                        end
                    '';
                }
            ];

            vim.autocomplete.blink-cmp = {
                enable = true;
                setupOpts.keymap = {
                    preset = "super-tab";
                };
                friendly-snippets.enable = true;
            };
            vim.binds.whichKey = {
                enable = true;
                setupOpts = {
                    plugins.spelling.enabled = true;
                    icons.mappings = false;
                };
            };
            vim.comments.comment-nvim.enable = true;
            vim.git.vim-fugitive.enable = true;
            vim.git.gitsigns.enable = true;
            vim.languages = {
                nix = {
                    enable = true;
                    lsp.servers = ["nixd"];
                };
                clang.enable = true;
                lua = {
                    enable = true;
                    extensions.lazydev.enable = true;
                };
                python = {
                    enable = true;
                    lsp.servers = ["python-lsp-server"];
                };
                rust.enable = true;
                enableTreesitter = true;
                enableFormat = true;
            };
            vim.lsp = {
                enable = true;
                lspconfig.enable = true;
                inlayHints.enable = true;
                lspkind.enable = true;
                mappings = {
                    codeAction = "<leader>lc";
                    renameSymbol = "<leader>lR";
                };
                servers = {
                    clangd = {
                        cmd = lib.mkForce [
                            (lib.meta.getExe' pkgs.clang-tools "clangd")
                            "--background-index"
                            "--header-insertion=iwyu"
                            "-j=8"
                            "--malloc-trim"
                            "--completion-style=detailed"
                            "--function-arg-placeholders"
                            "--limit-results=0"
                            "--enable-config"
                        ];
                        init_options = { clangdFileStatus = true; };
                    };
                };
            };
            vim.mini = {
                starter.enable = true;
                bracketed.enable = true;
                indentscope.enable = true;
            };
            vim.notes.todo-comments.enable = true;
            vim.statusline.lualine = {
                enable = true;
                setupOpts = {
                    options.globalstatus = true;
                    options.always_divide_middle = true;
                    tabline = {
                        lualine_a = [ 
                            { 
                                "@1" = "buffers"; 
                                mode = 2;
                                use_mode_colors = true;
                            }
                        ];
                        lualine_y = [ "tabs" ];
                        lualine_z = [ "os.date('%H:%M')" ];
                    };
                };
            };
            vim.snippets.luasnip.enable = true;
            vim.telescope = {
                enable = true;
                mappings = {
                    buffers = "<leader>tb";
                    diagnostics = "<leader>td";
                    treesitter = "<leader>tf";
                    liveGrep = "<leader>tg";
                    helpTags = "<leader>th";
                    gitFiles = "<leader>ti";
                };   
            };
            vim.treesitter.context.enable = true;
            vim.ui = {
                nvim-ufo.enable = true;
                colorizer.enable = true;
                illuminate.enable = true;
                ui2.enable = true;
                borders = {
                    enable = true;
                    globalStyle = "rounded";
                    plugins = {
                        nvim-cmp.enable = true;
                    };
                };
            };
            vim.visuals = {
                hlargs-nvim = {
                    enable = true;
                    setupOpts = {
                        color = "#95ffa4";
                        hl_priority = 10000;
                    };
                };
                fidget-nvim = {
                    enable = true;
                    setupOpts = {
                        progress.ignore_done_already = true;
                        progress.suppress_on_insert = true;
                    };
                };
                nvim-web-devicons.enable = true;
            };

            vim.keymaps = [
                # NOTE: autocenter the next match on the screen. From @ThePrimeagen
                {
                    key = "n";
                    mode = "n";
                    silent = true;
                    action = "nzzzv";
                }
                {
                    key = "N";
                    mode = "n";
                    silent = true;
                    action = "Nzzzv";
                }
                {
                    key = "<Right>";
                    mode = "n";
                    silent = true;
                    action = ":bnext<CR>";
                    desc = "move to next buffer";
                }
                {
                    key = "<Left>";
                    mode = "n";
                    silent = true;
                    action = ":bprev<CR>";
                    desc = "move to the previous buffer";
                }
                {
                    key = "<leader>T";
                    mode = "n";
                    silent = true;
                    action = ":enew<CR>";
                    desc = "open a new buffer";
                }
                {
                    key = "<leader>lI";
                    mode = "n";
                    silent = true;
                    action = "<cmd>LspCapabilities<cr>";
                }
                {
                    key = "1";
                    mode = "n";
                    silent = true;
                    noremap = true;
                    action = "<cmd>LualineBuffersJump! 1<CR>";
                }
                {
                    key = "2";
                    mode = "n";
                    silent = true;
                    noremap = true;
                    action = "<cmd>LualineBuffersJump! 2<CR>";
                }
                {
                    key = "3";
                    mode = "n";
                    silent = true;
                    noremap = true;
                    action = "<cmd>LualineBuffersJump! 3<CR>";
                }
                {
                    key = "4";
                    mode = "n";
                    silent = true;
                    noremap = true;
                    action = "<cmd>LualineBuffersJump! 5<CR>";
                }
                {
                    key = "6";
                    mode = "n";
                    silent = true;
                    noremap = true;
                    action = "<cmd>LualineBuffersJump! 6<CR>";
                }
                {
                    key = "7";
                    mode = "n";
                    silent = true;
                    noremap = true;
                    action = "<cmd>LualineBuffersJump! 7<CR>";
                }
                {
                    key = "8";
                    mode = "n";
                    silent = true;
                    noremap = true;
                    action = "<cmd>LualineBuffersJump! 8<CR>";
                }
                {
                    key = "9";
                    mode = "n";
                    silent = true;
                    noremap = true;
                    action = "<cmd>LualineBuffersJump! 9<CR>";
                }
                {
                    key = "0";
                    mode = "n";
                    silent = true;
                    noremap = true;
                    action = "<cmd>LualineBuffersJump! 10<CR>";
                }
                {
                    key = "<leader>ld";
                    mode = "n";
                    action = "<cmd>Glance definition <CR>";
                }
                {
                    key = "<leader>li";
                    mode = "n";
                    action = "<cmd>Glance implementation<CR>";
                }
                {
                    key = "<leader>lr";
                    mode = "n";
                    action = "<cmd>Glance references<CR>";
                }
                {
                    key = "<Leader>hg";
                    mode = "n";
                    silent = true;
                    action = ":Inspect<CR>";
                }
            ];

            vim.extraPlugins = {
                gutentags = {
                    package = pkgs.vimPlugins.vim-gutentags;
                    setup = ''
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


                                --
                                --" a -> acccess or export of class members
                                --" i -> inheritance information
                                --" l -> language of input file containing tag
                                --" m -> implementation information
                                --" n -> line number of tag definition
                                --" S -> Signature of routine (prototype or parameter list)
                                --
                                -- vim.g.gutentags_ctags_extra_args = {
                                --     '--tags-relative=yes',
                                --     '--fields=+ailmnS'
                                -- }
                    '';
                };
                quicker-nvim = {
                    package = pkgs.vimPlugins.quicker-nvim;
                    setup = "require('quicker').setup {}";
                };
            };

            # TODO: figure out why ctags_extra_args errors out when set

            vim.startPlugins = with pkgs.vimPlugins; [
                    glance-nvim
                    night-owl-nvim
                    vim-startuptime
            ];


            # NOTE: Taken from @gpanders
            vim.filetype = {
                extension = {
                    h = lib.mkLuaInline ''
                            function(path, bufnr)
                                -- Use a lazy heuristic that #including a C++ header means it's a
                                -- C++ header
                                if vim.fn.search("\\C^#include <[^>.]\\+>$", "nw") ~= 0 then
                                    return "cpp"
                                end
                                return "c"
                            end
                        '';
                    "pory" = "poryscript";
                };
                pattern = {
                    "ld_script.txt" = "ld";
                    "sym_ewram.txt" = "ld";
                    "sym_ewram2.txt" = "ld";
                    "sym_iwram.txt" = "ld";
                };
            };
            # NOTE: User commands aren't in nvf so stick to lua
            mnw.luaFiles = [./user_commands.lua];
        };
    };
}
