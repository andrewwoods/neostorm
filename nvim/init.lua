--[[

:::::::::::::::::::::::::::::
:::::::::::::::::::::::::::::    NeoStorm
:::: ##::: ##:::: ######:::::
:::: ###:: ##::: ##... ##::::    The Neovim distribution inspired by PhpStorm
:::: ####: ##::: ##:::..:::::
:::: ## ## ##:::. ######:::::
:::: ##. ####::::..... ##::::
:::: ##:. ###::: ##::: ##::::
:::: ##::. ##:::. ######:::::
::::..::::..::::::......:::::    Requires: NVIM v0.12.6
:::::::::::::::::::::::::::::
:::: ############::::::::::::    Powered by Neovim
::::.............::::::::::::    Developed by Andrew Woods, 2026
:::::::::::::::::::::::::::::

As a PhpStorm user, who loves Neovim and the terminal, it's natural to want to
blend the two. There are some great Neovim distributions available to use.
They're all opinionated in ways that are too far from what's common in PhpStorm.

This project makes the most of modern Neovim, Telescope, the plugin ecosystem,
while taking inspiration from PhpStorm.

--]]

local M = {}

M.version = "2026.11.01"

--[[
  =============================================================
  SECTION 0: Getting Help
  =============================================================
   NOTE: The docs provide a lot of information to configure
    Neovim as you like. The pages are great starting points.
    See `:help mapleader`
    See `:help key-codes`
    See `:help map-alt-keys`
    See `:help map-super-keys`
    See `:help map-cmd-key`
    See `:help vim.opt`
    See `:help vim.o`
    See `:help option-list`
    See `:help clipboard`
    See `:help list`
    See `:help listchars`
    See `:help lua-options`
    See `:help lua-guide-options`
    See `:help confirm`
    See `:help lazy.nvim.txt` or https://github.com/folke/lazy.nvim
    See `:help telescope` and `:help telescope.setup()`
    See `:help telescope.builtin`
    See `:help telescope.builtin.live_grep()`
    See `:help runtimepath`
    See `:help gitsigns` to understand what the configuration keys do
	See `:help K`
    See `:help ins-completion`
--]]

--[[
  =============================================================
  SECTION 1: Core Options
  =============================================================
--]]

do
    vim.loader.enable()
    vim.g.mapleader = " "
    vim.g.maplocalleader = " "
    vim.g.have_nerd_font = false
    vim.o.number = true
    vim.o.mouse = "a"
    vim.o.showmode = false
    vim.o.breakindent = true
    vim.o.undofile = true
    vim.o.ignorecase = true
    vim.o.smartcase = true
    vim.o.signcolumn = "yes"
    vim.o.updatetime = 250
    vim.o.timeoutlen = 300
    vim.o.splitright = true
    vim.o.splitbelow = true
    vim.o.list = true
    vim.opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }
    vim.o.inccommand = "split"
    vim.o.cursorline = true
    vim.o.scrolloff = 8
    vim.o.confirm = true
    -- TODO: May need to remove these tab settings in the future, they're useful for
    -- the time being.
    vim.o.textwidth = 80
    vim.o.tabstop = 4
    vim.o.shiftwidth = 4
    vim.o.expandtab = true
end

--[[
  =============================================================
  SECTION 2: Plugins
  =============================================================
  Pluins are managed by the lazy.nvim plugin manager
--]]

do
    local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
    if not vim.loop.fs_stat(lazypath) then
        local lazyrepo = "https://github.com/folke/lazy.nvim.git"
        vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
    end ---@diagnostic disable-next-line: undefined-field

    local rtp = vim.opt.rtp
    rtp:prepend(lazypath)

    require("lazy").setup({
        --[[
          Load default colorscheme AKA themes for the user to choose from.
        --]]
        { "Mofiqul/dracula.nvim" },
        { "projekt0n/github-nvim-theme" },
        { "morhetz/gruvbox" },
        { "catppuccin/nvim" },
        {
            "rootools/darcula.nvim",
            config = function()
                require("lualine").setup({
                    options = { theme = "auto" },
                })
            end,
        },

        { "neovim/nvim-lspconfig" },
        { "mason-org/mason.nvim" },
        { "mason-org/mason-lspconfig.nvim" },
        { "WhoIsSethDaniel/mason-tool-installer.nvim" },
        {
            "nvim-lualine/lualine.nvim",
            dependencies = { "nvim-tree/nvim-web-devicons" },
            opts = {},
        },
        {
            "folke/todo-comments.nvim",
            dependencies = { "nvim-lua/plenary.nvim" },
            opts = {
                signs = true,
                search = {
                    command = "rg",
                    pattern = [[(@?(KEYWORDS):)]],
                },
                keywords = {
                    TODO = { icon = " ", color = "hint", alt = { "INFO" } },
                },
                highlight = {
                    pattern = [[.*<(\@?(KEYWORDS):?)]],
                },
            },
        },
        {
            "lewis6991/gitsigns.nvim",
            -- Adds git related signs to the gutter, as well as utilities for managing changes
            opts = {
                signs = {
                    add = { text = "+" },
                    change = { text = "~" },
                    delete = { text = "_" },
                    topdelete = { text = "‾" },
                    changedelete = { text = "~" },
                },
                word_diff = false,
                on_attach = function(bufnr)
                    local gs = package.loaded.gitsigns

                    local function map(mode, l, r, desc)
                        vim.keymap.set(mode, l, r, { buffer = bufnr, desc = desc })
                    end
                    --[[
                      The majority of Git management should not be done in the
                      current buffer. Instead, use LazyGit <leader>9 for the
                      significant operations. The mappings below are for viewing
                      and navigation.
                    --]]

                    -- Navigation
                    map("n", "h]", gs.next_hunk, "Next Hunk")
                    map("n", "h[", gs.prev_hunk, "Prev Hunk")

                    -- Actions
                    map("n", "<leader>gb", function()
                        gs.blame_line({ full = true })
                    end, "Blame line")
                    map("n", "<leader>gB", gs.toggle_current_line_blame, "Toggle line blame")

                    map("n", "<leader>gd", gs.diffthis, "Diff this")
                    map("n", "<leader>gD", function()
                        gs.diffthis("~")
                    end, "Diff this ~")

                    map("n", "<leader>gS", gs.stage_buffer, "Stage Buffer")
                    map("n", "<leader>gR", gs.reset_buffer, "Reset Buffer")

                    map("n", "<leader>gw", gs.toggle_word_diff, "Toggle word diff")
                end,
            },
        },
        {
            "akinsho/toggleterm.nvim", -- Toggle Terminal
            event = "VeryLazy",
            version = "*",
            hide_numbers = true,
            opts = {
                size = 12,
            },
            float_opts = {
                title_pos = "left",
            },
            config = function()
                local Terminal = require("toggleterm.terminal").Terminal
                local floater = Terminal:new({ direction = "float" })
                local main = Terminal:new({})

                function floater_toggle()
                    floater:toggle()
                end

                function main_toggle()
                    main:toggle()
                end

                vim.api.nvim_set_keymap(
                    "n",
                    "<leader><F12>",
                    "<cmd>lua main_toggle()<cr>",
                    { noremap = true, silent = true, desc = "Toggle Terminal" }
                )

                vim.api.nvim_set_keymap(
                    "n",
                    "<leader>F",
                    "<cmd>lua floater_toggle()<CR>",
                    { noremap = true, silent = true, desc = "Floating Terminal" }
                )
            end,
        },
        {
            "stevearc/conform.nvim",
            event = { "BufWritePre" },
            cmd = { "ConformInfo" },
            opts = {
                formatters_by_ft = {
                    -- :help conform-formatters
                    lua = { "stylua" },
                    php = { "php_cs_fixer" },
                    python = { "black" },
                    sh = { "shfmt" },
                    bash = { "shfmt" },
                    javascript = { "prettier" },
                },
                format_on_save = {
                    timeout_ms = 1000,
                    lsp_format = "fallback",
                    enabled_filetypes = {
                        lua = true,
                        python = true,
                        php = true,
                        javascript = true,
                    },
                },
            },
        },
        {
            "kdheepak/lazygit.nvim",
            cmd = {
                "LazyGit",
                "LazyGitConfig",
                "LazyGitCurrentFile",
                "LazyGitFilter",
                "LazyGitFilterCurrentFile",
            },
            -- optional for floating window border decoration
            dependencies = {
                "nvim-lua/plenary.nvim",
            },
            -- setting the keybinding for LazyGit with 'keys' is recommended in
            -- order to load the plugin when the command is run for the first time
            keys = {
                { "<leader>0", "<cmd>LazyGit<cr>", desc = "Commit" },
                { "<leader>9", "<cmd>LazyGitFilter<cr>", desc = "Git" },
            },
        },
        {
            "MeanderingProgrammer/render-markdown.nvim",
            -- NOTE: this plugin requires a newer version of Telescope. I'll
            -- have to upgrade for this to work correctly
            dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-mini/mini.nvim" }, -- if you use the mini.nvim suite
            ---@module 'render-markdown'
            ---@type render.md.UserConfig
            opts = {},
            vim.keymap.set("n", "<leader>um", function()
                require("render-markdown").toggle()
            end, { desc = "UI: Toggle Rendered Markdown" }),
        },
        {
            "nvim-telescope/telescope.nvim",
            event = "VimEnter",
            branch = "master",
            dependencies = {
                "debugloop/telescope-undo.nvim",
                "nvim-lua/plenary.nvim",
                {
                    "nvim-telescope/telescope-fzf-native.nvim",
                    build = "make",
                    cond = function()
                        return vim.fn.executable("make") == 1
                    end,
                },
                { "nvim-telescope/telescope-ui-select.nvim" },
                { "nvim-tree/nvim-web-devicons", enabled = vim.g.have_nerd_font },
            },
            config = function()
                require("telescope").setup({
                    extensions = {
                        ["ui-select"] = {
                            require("telescope.themes").get_dropdown(),
                        },
                        undo = {},
                    },
                    require("telescope").load_extension("undo"),
                })

                -- Enable Telescope extensions if they are installed
                pcall(require("telescope").load_extension, "fzf")
                pcall(require("telescope").load_extension, "ui-select")

                local builtin = require("telescope.builtin")

                vim.keymap.set("n", "<leader>E", function()
                    builtin.oldfiles({ only_cwd = true })
                end, { desc = "Open Recent Files" })

                vim.keymap.set("n", "<leader>O", builtin.find_files, { desc = "Open Files" })

                vim.keymap.set("n", "<leader>pf", builtin.find_files, { desc = "[P]roject [F]iles" })
                vim.keymap.set("n", "<leader>pg", builtin.git_files, { desc = "[P]roject Files Tracked by [G]it" })

                vim.keymap.set("n", "<leader>sM", builtin.marks, { desc = "[S]earch [M]arks" })

                vim.keymap.set("n", "<leader>sd", builtin.diagnostics, { desc = "[S]earch [D]iagnostics" })

                vim.keymap.set("n", "<leader>se", builtin.live_grep, { desc = "[S]earch [E]verywhere " })
                vim.keymap.set("n", "<leader>sv", function()
                    builtin.live_grep({
                        prompt_title = "Search Vendor",
                        prompt_prefix = "Search: ",
                        search_dirs = { "vendor" },
                        additional_args = { "--no-ignore" },
                    })
                end, { desc = "[S]earch [V]endor" })
                vim.keymap.set("n", "<leader>sw", function()
                    builtin.grep_string({
                        prompt_title = "Word Search", -- optional: title shown on the prompt window
                        prompt_prefix = "Search: ", -- the prompt string
                        sorting_strategy = "ascending",
                        layout_config = {
                            prompt_position = "top", -- prompt above the results
                        },
                    })
                end, { desc = "[S]earch current [w]ord" })
                vim.keymap.set("n", "<leader>sh", builtin.help_tags, { desc = "[S]earch [H]elp" })

                vim.keymap.set("n", "<leader>3", function()
                    local items = {
                        {
                            label = "Search Everywhere",
                            action = builtin.live_grep,
                        },
                        {
                            label = "Search in Open Files",
                            action = function()
                                builtin.live_grep({
                                    grep_open_files = true,
                                    prompt_title = "Live Grep in Open Files",
                                })
                            end,
                        },
                    }

                    vim.ui.select(items, {
                        prompt = "Find",
                        format_item = function(item)
                            return item.label
                        end,
                    }, function(choice)
                        if choice then
                            choice.action()
                        end
                    end)
                end, { desc = "Find" })

                vim.keymap.set("n", "<leader>s.", function()
                    builtin.current_buffer_fuzzy_find(require("telescope.themes").get_dropdown({
                        winblend = 10,
                        sorting_strategy = "ascending",
                        previewer = false,
                    }))
                end, { desc = "Fuzzily [S]earch [c]urrent File" })

                vim.keymap.set("n", "<leader>s/", function()
                    builtin.live_grep({
                        grep_open_files = true,
                        prompt_title = "Live  in Open Files",
                    })
                end, { desc = "[S]earch [/] in Open Files" })

                vim.keymap.set("n", "<leader>ut", builtin.colorscheme, {
                    desc = "UI: List Themes",
                })
                vim.keymap.set("n", "<leader>ul", "<cmd>Telescope undo<CR>", {
                    desc = "UI: Local History",
                })
                vim.keymap.set("n", "<leader>uo", builtin.vim_options, {
                    desc = "UI: Vim Options",
                })

                vim.keymap.set("n", "<leader>uf", function()
                    vim.diagnostic.open_float()
                end, { desc = "UI: Toggle Diagnostics Float" })

                vim.keymap.set("n", "<leader>ud", function()
                    if vim.diagnostic.is_enabled() then
                        vim.diagnostic.enable(false)
                    else
                        vim.diagnostic.enable(true)
                    end
                end, { desc = "UI: Toggle Diagnostics" })

                vim.keymap.set("n", "<leader>ue", function()
                    vim.cmd("new | put =execute('messages') | setlocal buftype=nofile")
                end, { desc = "UI: Display messages in buffer" })

                vim.keymap.set("n", "<leader><leader>", builtin.buffers, { desc = "List Open Files" })

                vim.api.nvim_create_autocmd("LspAttach", {
                    group = vim.api.nvim_create_augroup("telescope-lsp-attach", { clear = true }),
                    callback = function(event)
                        local buf = event.buf

                        vim.keymap.set("n", "<leader>7", builtin.lsp_document_symbols, { desc = "Structure" })

                        vim.keymap.set(
                            "n",
                            "<M-F7>",
                            builtin.lsp_references,
                            { buffer = buf, desc = "Find Usages for current word" }
                        )

                        vim.keymap.set(
                            "n",
                            "<leader>b",
                            builtin.lsp_implementations,
                            { buffer = buf, desc = "Goto Implementation" }
                        )

                        vim.keymap.set(
                            "n",
                            "<leader>B",
                            builtin.lsp_definitions,
                            { buffer = buf, desc = "Goto Definition for current word" }
                        )

                        vim.keymap.set(
                            "n",
                            "<leader>W",
                            builtin.lsp_dynamic_workspace_symbols,
                            { buffer = buf, desc = "Open Workspace Symbols" }
                        )

                        vim.keymap.set(
                            "n",
                            "<leader>X",
                            builtin.lsp_type_definitions,
                            { buffer = buf, desc = "Open Type Definitions" }
                        )
                        -- Opens a popup that displays documentation about the word under your cursor
                        vim.keymap.set("n", "K", vim.lsp.buf.hover, { buffer = buf, desc = "Hover Documentation" })
                    end,
                })
            end,
        },

        {
            "nvim-tree/nvim-tree.lua",
            dependencies = "nvim-tree/nvim-web-devicons",
            config = function()
                local nvimtree = require("nvim-tree")

                -- recommended settings from nvim-tree documentation
                vim.g.loaded_netrw = 1
                vim.g.loaded_netrwPlugin = 1

                nvimtree.setup({
                    view = {
                        width = 35,
                    },
                    sort = {
                        sorter = "case_sensitive",
                    },
                    -- change folder arrow icons
                    renderer = {
                        indent_markers = {
                            enable = true,
                        },
                        icons = {
                            glyphs = {
                                folder = {
                                    arrow_closed = "", -- arrow when folder is closed
                                    arrow_open = "", -- arrow when folder is open
                                },
                            },
                        },
                    },
                    filters = {
                        custom = { ".DS_Store" },
                    },
                    git = {
                        ignore = false,
                    },
                })

                local api = require("nvim-tree.api")
                local scratch_dir = vim.fn.stdpath("data") .. "/Scratches"
                vim.fn.mkdir(scratch_dir, "p")

                -- Project files: reopen at the current working directory
                vim.keymap.set("n", "<leader>1", function()
                    api.tree.toggle({ find_file = true, path = vim.fn.getcwd() })
                end, { desc = "Project files" })

                -- Scratches: same behavior, but rooted in the XDG_DATA_HOME
                vim.keymap.set("n", "<leader>S", function()
                    api.tree.toggle({ find_file = true, path = scratch_dir })
                end, { desc = "Scratches" })
            end,
        },
        {
            "andrewwoods/vim-copy-path-reference",
            config = function()
                local keymap = vim.keymap

                keymap.set(
                    "n",
                    "<leader>cb",
                    "<cmd>CopyBaseFilenameAndLineNumber<CR>",
                    { desc = "[C]opy [B]ase Filename" }
                )
                keymap.set("n", "<leader>cd", "<cmd>CopyFullDirectory<CR>", { desc = "[C]opy Full [D]irectory" })
                keymap.set("n", "<leader>cf", "<cmd>CopyFullPathAndLineNumber<CR>", { desc = "[C]opy [F]ull Path" })
                keymap.set(
                    "n",
                    "<leader>cp",
                    "<cmd>CopyRelativePathAndLineNumber<CR>",
                    { desc = "[C]opy Relative [P]ath" }
                )
                keymap.set(
                    "n",
                    "<leader>cr",
                    "<cmd>CopyRelativeDirectory<CR>",
                    { desc = "[C]opy [R]elative Directory" }
                )
            end,
        },
        {
            "folke/which-key.nvim",
            config = function()
                require("which-key").setup({
                    -- @TODO: Replace the keymap.set() calls with whichkey.add()
                    --  to enable use of group attributes
                    --  See https://github.com/folke/which-key.nvim#%EF%B8%8F-mappings
                    --
                    -- See https://github.com/folke/which-key.nvim/blob/3aab2147e74890957785941f0c1ad87d0a44c15a/README.md?plain=1#L160
                    -- Delay between pressing a key and opening which-key (milliseconds)
                    delay = 0,
                    icons = { mappings = vim.g.have_nerd_font },
                    -- Document existing key chains
                    spec = {},
                    sort = { "group", "case", "alnum" },
                })
            end,
        },
        {
            "saghen/blink.cmp",
            -- Autocompletion Engine
            version = "1.*",
            opts = {
                keymap = { preset = "default" },

                appearance = {
                    -- 'mono' (default) for 'Nerd Font Mono' or 'normal' for 'Nerd Font'
                    -- Adjusts spacing to ensure icons are aligned
                    nerd_font_variant = "mono",
                },

                -- (Default) Only show the documentation popup when manually triggered
                completion = { documentation = { auto_show = false } },
                signature = { enabled = true },

                -- Default list of enabled providers defined so that you can extend it
                -- elsewhere in your config, without redefining it, due to `opts_extend`
                sources = {
                    default = { "lsp", "path", "snippets", "buffer" },
                },
                fuzzy = { implementation = "prefer_rust_with_warning" },
            },
            opts_extend = { "sources.default" },
        },
        {
            "kylechui/nvim-surround",
            version = "*", -- Use for stability; omit to use `main` branch for the latest features
            event = "VeryLazy",
            config = function()
                require("nvim-surround").setup({
                    -- Configuration here, or leave empty to use defaults
                })
            end,
        },
        {
            "L3MON4D3/LuaSnip",
            dependencies = { "rafamadriz/friendly-snippets" },
            -- Snippet Engine
            opts = {
                version = vim.version.range("2.*"),
            },
        },
        {
            "mfussenegger/nvim-lint",
            opts = {
                linters_by_ft = {
                    sh = { "shellcheck" },
                    bash = { "shellcheck" },
                    python = { "pylint" },
                    php = { "psalm" },
                },
            },
            config = function(_, opts)
                local lint = require("lint")
                lint.linters_by_ft = opts.linters_by_ft

                -- Find the project root (the nearest directory containing composer.json)
                local function php_root(bufnr)
                    return vim.fs.root(bufnr or 0, { "composer.json" })
                end
                local psalm_cmd = "psalm"
                local project_root = vim.fs.root(0, { "vendor/bin/psalm" })
                local syspsalm = vim.fn.exepath("psalm")

                if project_root then
                    psalm_cmd = project_root .. "/psalm"
                else
                    if syspsalm then
                        psalm_cmd = syspsalm
                    end
                end

                -- Prefer the project-local Psalm, fall back to the global one
                lint.linters.psalm.cmd = psalm_cmd

                -- Run linting, using the project root as the working directory
                vim.api.nvim_create_autocmd({ "BufReadPost", "BufWritePost", "InsertLeave" }, {
                    group = vim.api.nvim_create_augroup("nvim-lint", { clear = true }),
                    callback = function(args)
                        local root = php_root(args.buf)
                        lint.try_lint(nil, { cwd = root })
                    end,
                })
            end,
        },
    }, {
        ui = {
            -- If you are using a Nerd Font: set icons to an empty table which will use the
            -- default lazy.nvim defined Nerd Font icons, otherwise define a unicode icons table
            icons = vim.g.have_nerd_font and {} or {
                cmd = "⌘",
                config = "🛠",
                event = "📅",
                ft = "📂",
                init = "⚙",
                keys = "🗝",
                plugin = "🔌",
                runtime = "💻",
                require = "🌙",
                source = "📄",
                start = "🚀",
                task = "📌",
                lazy = "💤 ",
            },
        },
    })
    require("darcula").setup({
        styles = {
            comments = { italic = true },
            diagnostics = { italic = false },
        },
        plugins = {
            gitsigns = true,
            telescope = true,
            ["nvim-tree"] = true,
        },
    })

    require("blink.cmp").setup({
        keymap = {
            -- 'default' (recommended) for mappings similar to built-in completions
            --   <c-y> to accept ([y]es) the completion.
            --    This will auto-import if your LSP supports it.
            --    This will expand snippets if the LSP sent a snippet.
            -- 'super-tab' for tab to accept
            -- 'enter' for enter to accept
            -- 'none' for no mappings
            --
            -- For an understanding of why the 'default' preset is recommended,
            -- you will need to read `:help ins-completion`
            --
            -- No, but seriously. Please read `:help ins-completion`, it is really good!
            --
            -- All presets have the following mappings:
            -- <tab>/<s-tab>: move to right/left of your snippet expansion
            -- <c-space>: Open menu or open docs if already open
            -- <c-n>/<c-p> or <up>/<down>: Select next/previous item
            -- <c-e>: Hide menu
            -- <c-k>: Toggle signature help
            --
            -- See `:help blink-cmp-config-keymap` for defining your own keymap
            preset = "default",

            -- For more advanced Luasnip keymaps (e.g. selecting choice nodes, expansion) see:
            --    https://github.com/L3MON4D3/LuaSnip?tab=readme-ov-file#keymaps
        },

        appearance = {
            -- 'mono' (default) for 'Nerd Font Mono' or 'normal' for 'Nerd Font'
            -- Adjusts spacing to ensure icons are aligned
            nerd_font_variant = "mono",
        },

        completion = {
            -- By default, you may press `<c-space>` to show the documentation.
            -- Optionally, set `auto_show = true` to show the documentation after a delay.
            documentation = { auto_show = false, auto_show_delay_ms = 500 },
        },

        sources = {
            default = { "lsp", "path", "snippets" },
        },

        snippets = { preset = "luasnip" },

        -- Blink.cmp includes an optional, recommended rust fuzzy matcher,
        -- which automatically downloads a prebuilt binary when enabled.
        --
        -- By default, we use the Lua implementation instead, but you may enable
        -- the rust implementation via `'prefer_rust_with_warning'`
        --
        -- See `:help blink-cmp-config-fuzzy` for more information
        fuzzy = { implementation = "lua" },

        -- Shows a signature help window while you type arguments for a function
        signature = { enabled = true },
    })

    require("luasnip").setup({})

    vim.api.nvim_create_autocmd("ColorScheme", {
        group = vim.api.nvim_create_augroup("darcula-comment-color", { clear = true }),
        pattern = "darcula",
        callback = function()
            local green = "#6A8759"
            vim.api.nvim_set_hl(0, "Comment", { fg = green, italic = true })
            -- Treesitter's group, in case the theme sets it explicitly
            vim.api.nvim_set_hl(0, "@comment", { fg = green, italic = true })
        end,
    })

    -- Persist the colorscheme across sessions
    local state_file = vim.fn.stdpath("data") .. "/colorscheme.txt"
    local default_scheme = "darcula"

    local scheme = default_scheme
    local f = io.open(state_file, "r")
    if f then
        local saved = f:read("*l")
        f:close()
        if saved and saved ~= "" then
            scheme = saved
        end
    end
    if not pcall(vim.cmd.colorscheme, scheme) then
        pcall(vim.cmd.colorscheme, default_scheme)
    end

    -- Save whenever the colorscheme changes (registered after the initial load)
    vim.api.nvim_create_autocmd("ColorScheme", {
        group = vim.api.nvim_create_augroup("persist-colorscheme", { clear = true }),
        callback = function(args)
            local out = io.open(state_file, "w")
            if out then
                out:write(args.match)
                out:close()
            end
        end,
    })
end

--[[
  ============================================================
  SECTION 3: UI / CORE UX Settings
  ============================================================
--]]
do
    vim.keymap.set("n", "<leader>R", "<cmd>restart<cr>", { desc = "Restart NeoStorm" })

    vim.keymap.set("t", "<leader>T", "<C-\\><C-N><leader>T", { desc = "Close Terminal" })

    vim.keymap.set("t", "<Esc><Esc>", "<C-\\><C-N>", { desc = "Terminal to normal mode" })

    vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<cr>", { desc = "Remove search highlights" })
    -- Keep the search result centered
    vim.keymap.set("n", "n", "nzzzv", { desc = "Go to next search result" })
    vim.keymap.set("n", "N", "Nzzzv", { desc = "Go to prev search result" })

    -- Emulate GUI Select All
    -- Increment/decrement
    vim.keymap.set("n", "+", "<C-a>", { desc = "Increment numbers", noremap = true })
    vim.keymap.set("n", "-", "<C-x>", { desc = "Decrement numbers", noremap = true })
    vim.keymap.set("v", "+", "<C-a>gv", { desc = "Increment numbers", noremap = true })
    vim.keymap.set("v", "-", "<C-x>gv", { desc = "Decrement numbers", noremap = true })

    -- Emulate GUI Select All
    vim.keymap.set("n", "<C-a>", "gg<S-v>G", { desc = "Select All" })

    -- Move visually selected lines up and down
    vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv")
    vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")

    -- yanks text into the System Clipboard
    vim.keymap.set({ "n", "v" }, "<leader>y", [["+y]], {
        desc = "Copy to System Clipboard",
    })
    vim.keymap.set({ "n", "v" }, "<leader>Y", [["+Y]], {
        desc = "Append to System Clipboard",
    })

    -- Delete the text for good by using the Black Hole register
    vim.keymap.set({ "n", "v" }, "<leader>d", [["_d]], {
        desc = "Delete text forever",
    })
    -- Quit normally
    vim.keymap.set("n", "Q", "<cmd>q<cr>", { desc = "[Q]uit" })

    -- Quick Fix List
    vim.keymap.set("n", "<leader>qo", "<cmd>copen<cr>", {
        desc = "[Q]uickfix List [O]pen",
    })

    vim.keymap.set("n", "<leader>qq", "<cmd>cclose<cr>", {
        desc = "[Q]uickfix List Close/[Q]uit",
    })

    vim.keymap.set("n", "<leader>qt", "<cmd>Telescope quickfix<cr>", {
        desc = "[Q]uickfix List via [T]elescope",
    })

    vim.keymap.set("n", "<leader>qs", function()
        vim.fn.setqflist(vim.diagnostic.toqflist(vim.diagnostic.get(0)))
        vim.cmd("copen")
    end, { desc = "Send Diagnostics to Quickfix" })

    vim.keymap.set("n", "<leader>qC", function()
        vim.fn.setqflist({}, "r")
        vim.cmd("cclose")
    end, { desc = "Clear the Quickfix list" })

    vim.keymap.set("n", "q[", "<cmd>cnext<cr>", {
        desc = "[Q]uickfix List [N]ext",
    })

    vim.keymap.set("n", "q]", "<cmd>cprev<cr>", {
        desc = "[Q]uickfix List [P]rev",
    })

    vim.keymap.set("n", "<leader>T", "<CMD>TodoQuickFix keywords=TODO,FIX,FIXME<CR>", { desc = "TODO" })

    -- Highlight when yanking (copying) text
    vim.api.nvim_create_autocmd("TextYankPost", {
        desc = "Highlight when yanking (copying) text",
        group = vim.api.nvim_create_augroup("kickstart-highlight-yank", { clear = true }),
        callback = function()
            --  See `:help vim.highlight.on_yank()`
            vim.highlight.on_yank()
        end,
    })

    vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("lsp-refactor-keymaps", { clear = true }),
        callback = function(event)
            vim.keymap.set(
                { "n", "v" },
                "<leader>r.",
                vim.lsp.buf.code_action,
                { buffer = event.buf, desc = "Refactor: Code Actions" }
            )
            vim.keymap.set(
                "n",
                "<leader>rn",
                vim.lsp.buf.rename,
                { buffer = event.buf, desc = "Refactor: Rename symbol" }
            )
        end,
    })
end

--[[
  ============================================================
  SECTION 4: LSP Servers
  ============================================================
--]]

do
    -- Enable the following language servers
    --  Feel free to add/remove any LSPs that you want here. They will automatically be installed.
    --  See `:help lsp-config` for information about keys and how to configure
    ---@type table<string, vim.lsp.Config>
    local servers = {
        pyright = {},
        shellcheck = {},
        markdownlint = {},
        intelephense = {
            {
                environment = {
                    phpVersion = "8.4",
                },
            },
        },
        stylua = {}, -- Used to format Lua code

        -- Special Lua Config, as recommended by neovim help docs
        lua_ls = {
            on_init = function(client)
                client.server_capabilities.documentFormattingProvider = false -- Disable formatting (formatting is done by stylua)

                if client.workspace_folders then
                    local path = client.workspace_folders[1].name
                    if
                        path ~= vim.fn.stdpath("config")
                        and (vim.uv.fs_stat(path .. "/.luarc.json") or vim.uv.fs_stat(path .. "/.luarc.jsonc"))
                    then
                        return
                    end
                end

                local current_settings = client.config.settings --[[@as lspconfig.settings.lua_ls]]
                client.config.settings.Lua = vim.tbl_deep_extend("force", current_settings.Lua, {
                    runtime = {
                        version = "LuaJIT",
                        path = { "lua/?.lua", "lua/?/init.lua" },
                    },
                    workspace = {
                        checkThirdParty = false,
                        -- NOTE: this is a lot slower and will cause issues when working on your own configuration.
                        --  See https://github.com/neovim/nvim-lspconfig/issues/3189
                        library = vim.api.nvim_get_runtime_file("", true),
                    },
                })
            end,
            ---@type lspconfig.settings.lua_ls
            settings = {
                Lua = {
                    format = { enable = false }, -- Disable formatting (formatting is done by stylua)
                },
            },
        },
    }

    -- Automatically install LSPs and related tools to stdpath for Neovim
    require("mason").setup({})

    -- Translates between nvim-lspconfig server names and mason.nvim package names (e.g. lua_ls <-> lua-language-server)
    require("mason-lspconfig").setup({
        automatic_enable = false, -- Change this to true if you want to automatically enable servers that are installed manually (e.g. via :Mason / :MasonInstall)
    })

    -- Ensure the servers and tools above are installed
    --
    -- To check the current status of installed tools and/or manually install
    -- other tools, you can run
    --    :Mason
    --
    -- You can press `g?` for help in this menu.
    local ensure_installed = vim.tbl_keys(servers or {})
    vim.list_extend(ensure_installed, {
        -- You can add other tools here that you want Mason to install
    })

    require("mason-tool-installer").setup({ ensure_installed = ensure_installed })

    for name, server in pairs(servers) do
        vim.lsp.config(name, server)
        vim.lsp.enable(name)
    end
end

--[[
  ============================================================
  SECTION 5: Functions
  ============================================================
--]]

do
    -- Subcommand table: name -> handler(args)
    local subcommands = {
        about = function(_)
            vim.notify("The Neovim distribution inspired by PhpStorm. Requires: NVIM v0.12.6.", vim.log.levels.INFO)
        end,
        version = function(_)
            vim.notify("NeoStorm version: " .. M.version, vim.log.levels.INFO)
        end,
    }

    vim.api.nvim_create_user_command("NeoStorm", function(opts)
        local name = opts.fargs[1]
        local handler = subcommands[name]

        if not handler then
            vim.notify("NeoStorm: unknown subcommand '" .. tostring(name) .. "'", vim.log.levels.ERROR)
            return
        end

        -- Pass any remaining args to the handler
        handler(vim.list_slice(opts.fargs, 2))
    end, {
        nargs = "+",
        desc = "NeoStorm commands",
        complete = function(arg_lead, cmd_line, _)
            -- Only complete the first argument (the subcommand)
            local parts = vim.split(cmd_line, "%s+")
            if #parts > 2 then
                return {}
            end

            local matches = {}
            for name, _ in pairs(subcommands) do
                if name:find("^" .. vim.pesc(arg_lead)) then
                    table.insert(matches, name)
                end
            end
            table.sort(matches)
            return matches
        end,
    })
end
