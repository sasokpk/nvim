return {
    {
        "saghen/blink.cmp",
        opts = function(_, opts)
            opts.signature = { enabled = false }
            opts.completion = vim.tbl_deep_extend("force", opts.completion or {}, {
                list = {
                    selection = {
                        preselect = false,
                        auto_insert = false,
                    },
                    cycle = { from_top = true, from_bottom = true },
                },
                menu = {
                    border = "rounded",
                    draw = {
                        columns = {
                            { "label", "label_description", gap = 1 },
                            { "kind_icon", "kind" },
                        },
                    },
                },
                documentation = {
                    auto_show = true,
                    auto_show_delay_ms = 100,
                    window = { border = "rounded" },
                },
            })

            opts.sources = opts.sources or {}
            opts.sources.default = opts.sources.default or { "lsp", "path", "snippets", "buffer" }
            if not vim.tbl_contains(opts.sources.default, "copilot") then
                table.insert(opts.sources.default, 1, "copilot")
            end
            opts.sources.providers = vim.tbl_deep_extend("force", opts.sources.providers or {}, {
                copilot = {
                    name = "copilot",
                    module = "blink-copilot",
                    score_offset = 100,
                    async = true,
                    enabled = function()
                        return vim.b.copilot_enabled == true
                    end,
                },
            })
            opts.keymap = {
                preset = "none",
                ["<Tab>"] = { "select_next", "snippet_forward", "fallback" },
                ["<S-Tab>"] = { "select_prev", "snippet_backward", "fallback" },
                ["<C-j>"] = { "select_next", "fallback" },
                ["<C-k>"] = { "select_prev", "fallback" },
                ["<Up>"] = false,
                ["<Down>"] = false,
                ["<CR>"] = { "accept", "fallback" },
            }

            return opts
        end,
    },
}
