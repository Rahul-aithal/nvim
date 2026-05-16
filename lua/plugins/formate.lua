return {
    "stevearc/conform.nvim",
    lazy = false,
    config = function()
        require("conform").setup({
            formatters_by_ft = {
                lua        = { "stylua" },
                python     = { "isort", "black" },
                go         = { "goimports", "gofmt" },
                javascript = { "prettier" },
                typescript = { "prettier" },
                css        = { "prettier" },
                html       = { "prettier" },
                json       = { "prettier" },
                yaml       = { "prettier" },
                markdown   = { "prettier" },
                cpp        = { "clang_format" },
                c          = { "clang_format" },
                templ      = { lsp_format = "only" },  -- use templ LSP directly
            },
            default_format_opts = {
                lsp_format = "fallback",
            },
            format_on_save = {
                timeout_ms = 500,
            },
            notify_on_error = true,
        })
    end,
}
