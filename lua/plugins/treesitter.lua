return {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    lazy = false,
    config = function()
        local ensure_installed = {
            "lua", "python", "javascript", "typescript",
            "vimdoc", "vim", "regex", "terraform", "sql",
            "dockerfile", "toml", "json", "java", "templ",
            "go", "gotmpl", "gitignore", "graphql", "yaml",
            "make", "cmake", "markdown", "markdown_inline",
            "bash", "c", "cpp", "tsx", "css", "html",
        }

        -- Install missing parsers
        local already_installed = require("nvim-treesitter.config").get_installed()
        local to_install = vim.tbl_filter(function(parser)
            return not vim.tbl_contains(already_installed, parser)
        end, ensure_installed)

        if #to_install > 0 then
            require("nvim-treesitter").install(to_install)
        end

        -- Enable highlighting
        vim.api.nvim_create_autocmd("FileType", {
            group = vim.api.nvim_create_augroup("TreeSitterConfig", { clear = true }),
            callback = function(args)
                local lang = vim.treesitter.language.get_lang(args.match)
                if lang and vim.tbl_contains(require("nvim-treesitter.config").get_installed(), lang) then
                    vim.treesitter.start(args.buf)
                end
            end,
        })
    end,
  }
