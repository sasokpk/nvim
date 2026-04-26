return {
    {
        "mistricky/codesnap.nvim",
        build = "make",
        cmd = { "CodeSnap", "CodeSnapSave" },
        opts = {
            save_path = "~/Downloads/codesnap.png",
            mac_window_bar = true,
            title = "CodeSnap.nvim",
            code_font_family = "CaskaydiaCove Nerd Font",
            watermark_font_family = "Pacifico",
            -- watermark = "CodeSnap.nvim",
            watermark = "",
            bg_theme = "default",
            has_breadcrumbs = true,
            breadcrumbs_separator = "/",
            bg_x_padding = 30,
            bg_y_padding = 20,
            bg_padding = 0, -- Remove padding and make transparent
        },
        -- stylua: ignore
        keys = {
            {"<leader>cpc", "<cmd>CodeSnap<cr>",     desc = "Save code snapshot into clipboard", mode = "v", silent = true, noremap = true},
            {"<leader>cps", "<cmd>CodeSnapSave<cr>", desc = "Save code snapshot in ~/Downloads",  mode = "v", silent = true, noremap = true},
        },
    },
}
