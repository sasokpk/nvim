return {
    {
        "yetone/avante.nvim",
        -- ⚠️ must add this setting! ! !
        build = vim.fn.has("win32") ~= 0
                and "powershell -ExecutionPolicy Bypass -File Build.ps1 -BuildFromSource false"
            or "make",
        event = "VeryLazy",
        version = false, -- Never set this value to "*"! Never!

        -- stylua: ignore
        keys = {
            {"<leader>aa", "<cmd>AvanteAsk<cr>", desc = "avante: ask", mode = {"n","v"}, silent = true, noremap = true},
            {"<leader>ae", "<cmd>AvanteEdit<cr>", desc = "avante: edit", mode = {"n","v"}, silent = true, noremap = true},
            {"<leader>ar", "<cmd>AvanteRefresh<cr>", desc = "avante: refresh", mode = "n", silent = true, noremap = true},
        },

        ---@module 'avante'
        ---@type avante.Config
        opts = {
            instructions_file = "avante.md",
            provider = "grok",
            mode = "agentic",
            providers = {
                grok = {
                    __inherited_from = "openai",
                    endpoint = "https://api.x.ai/v1",
                    api_key_name = "XAI_API_KEY",
                    model = "grok-code-fast-1",
                    timeout = 30000,
                    extra_request_body = {
                        temperature = 0.2,
                        max_tokens = 32768,
                    },
                },
            },
            selector = {
                provider = "snacks",
                provider_opts = {
                    title = "Grok Picker",
                },
            },
            input = {
                provider = "snacks",
                provider_opts = {
                    title = "Grok Input",
                    icon = "󱐋",
                },
            },
        },

        dependencies = {
            "nvim-lua/plenary.nvim",
            "MunifTanjim/nui.nvim",
            "folke/snacks.nvim",
            "nvim-tree/nvim-web-devicons",
            {
                "HakonHarnes/img-clip.nvim",
                event = "VeryLazy",
                opts = {
                    default = {
                        embed_image_as_base64 = false,
                        prompt_for_file_name = false,
                        drag_and_drop = {
                            insert_mode = true,
                        },
                        use_absolute_path = true,
                    },
                },
            },
        },
    },
}
