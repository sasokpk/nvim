local function is_large_file(bufnr)
    if vim.api.nvim_buf_line_count(bufnr) > 5000 then
        return true
    end

    local name = vim.api.nvim_buf_get_name(bufnr)
    if name == "" then
        return false
    end

    local stat = vim.uv.fs_stat(name)
    return stat and stat.size > 256 * 1024 or false
end

return {
    {
        "nvim-treesitter/nvim-treesitter",
        opts = function(_, opts)
            opts.ensure_installed = {
                "bash",
                "c",
                "cmake",
                "cpp",
                "diff",
                "json",
                "lua",
                "luadoc",
                "markdown",
                "markdown_inline",
                "python",
                "query",
                "regex",
                "toml",
                "vim",
                "vimdoc",
                "yaml",
            }
            opts.highlight = vim.tbl_deep_extend("force", opts.highlight or {}, {
                disable = function(_, buf)
                    return is_large_file(buf)
                end,
            })
            opts.indent = vim.tbl_deep_extend("force", opts.indent or {}, {
                disable = { "cpp", "markdown", "python" },
            })
            opts.folds = { enable = false }
        end,
    },
    { "windwp/nvim-ts-autotag", enabled = false },
    { "nvim-treesitter/nvim-treesitter-context", enabled = false },
    { "MeanderingProgrammer/render-markdown.nvim", enabled = false },
}
