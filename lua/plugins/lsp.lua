return {
	"neovim/nvim-lspconfig",
	event = "BufReadPre", -- 👈 add this
	dependencies = {
		{ "mason-org/mason.nvim", config = true },
		"mason-org/mason-lspconfig.nvim",
		"WhoIsSethDaniel/mason-tool-installer.nvim",
		{
			"j-hui/fidget.nvim",
			event = "LspAttach", -- 👈 only load when LSP connects
			opts = {
				notification = {
					window = { winblend = 0 },
				},
			},
		},
		-- "saghen/blink.cmp",
	},
	config = function()
		-- ── Diagnostics ─────────────────────────────────────────────────
		local diagnostic_signs = {
			Error = " ",
			Warn = " ",
			Hint = "",
			Info = "",
		}

		vim.diagnostic.config({
			virtual_text = { prefix = "●", spacing = 4 },
			signs = {
				text = {
					[vim.diagnostic.severity.ERROR] = diagnostic_signs.Error,
					[vim.diagnostic.severity.WARN] = diagnostic_signs.Warn,
					[vim.diagnostic.severity.INFO] = diagnostic_signs.Info,
					[vim.diagnostic.severity.HINT] = diagnostic_signs.Hint,
				},
			},
			underline = true,
			update_in_insert = false,
			severity_sort = true,
			float = {
				border = "rounded",
				source = "always",
				header = "",
				prefix = "",
				focusable = false,
				style = "minimal",
			},
		})

		-- rounded borders on all floating windows
		do
			local orig = vim.lsp.util.open_floating_preview
			function vim.lsp.util.open_floating_preview(contents, syntax, opts, ...)
				opts = opts or {}
				opts.border = opts.border or "rounded"
				return orig(contents, syntax, opts, ...)
			end
		end

		-- ── On Attach ────────────────────────────────────────────────────
		local function lsp_on_attach(ev)
			local client = vim.lsp.get_client_by_id(ev.data.client_id)
			if not client then
				return
			end

			local bufnr = ev.buf
			local opts = { noremap = true, silent = true, buffer = bufnr }

			-- Navigation
			vim.keymap.set(
				"n",
				"gd",
				require("telescope.builtin").lsp_definitions,
				vim.tbl_extend("force", opts, { desc = "LSP: Goto Definition" })
			)
			vim.keymap.set(
				"n",
				"gr",
				require("telescope.builtin").lsp_references,
				vim.tbl_extend("force", opts, { desc = "LSP: Goto References" })
			)
			vim.keymap.set(
				"n",
				"gI",
				require("telescope.builtin").lsp_implementations,
				vim.tbl_extend("force", opts, { desc = "LSP: Goto Implementation" })
			)
			vim.keymap.set(
				"n",
				"gD",
				vim.lsp.buf.declaration,
				vim.tbl_extend("force", opts, { desc = "LSP: Goto Declaration" })
			)
			vim.keymap.set(
				"n",
				"<leader>D",
				require("telescope.builtin").lsp_type_definitions,
				vim.tbl_extend("force", opts, { desc = "LSP: Type Definition" })
			)
			vim.keymap.set(
				"n",
				"<leader>ds",
				require("telescope.builtin").lsp_document_symbols,
				vim.tbl_extend("force", opts, { desc = "LSP: Document Symbols" })
			)
			vim.keymap.set(
				"n",
				"<leader>ws",
				require("telescope.builtin").lsp_dynamic_workspace_symbols,
				vim.tbl_extend("force", opts, { desc = "LSP: Workspace Symbols" })
			)

			-- Actions
			vim.keymap.set(
				"n",
				"<leader>rn",
				vim.lsp.buf.rename,
				vim.tbl_extend("force", opts, { desc = "LSP: Rename" })
			)
			vim.keymap.set(
				{ "n", "x" },
				"<leader>ca",
				vim.lsp.buf.code_action,
				vim.tbl_extend("force", opts, { desc = "LSP: Code Action" })
			)
			vim.keymap.set("n", "K", vim.lsp.buf.hover, vim.tbl_extend("force", opts, { desc = "LSP: Hover" }))

			-- Diagnostics
			vim.keymap.set("n", "<leader>d", function()
				vim.diagnostic.open_float({ scope = "cursor" })
			end, vim.tbl_extend("force", opts, { desc = "LSP: Cursor Diagnostic" }))
			vim.keymap.set("n", "<leader>D", function()
				vim.diagnostic.open_float({ scope = "line" })
			end, vim.tbl_extend("force", opts, { desc = "LSP: Line Diagnostic" }))
			vim.keymap.set("n", "<leader>nd", function()
				vim.diagnostic.jump({ count = 1 })
			end, vim.tbl_extend("force", opts, { desc = "LSP: Next Diagnostic" }))
			vim.keymap.set("n", "<leader>pd", function()
				vim.diagnostic.jump({ count = -1 })
			end, vim.tbl_extend("force", opts, { desc = "LSP: Prev Diagnostic" }))
			vim.keymap.set("n", "<leader>q", function()
				vim.diagnostic.setloclist({ open = true })
			end, vim.tbl_extend("force", opts, { desc = "LSP: Diagnostic List" }))

			-- Inlay hints toggle
			if client:supports_method(vim.lsp.protocol.Methods.textDocument_inlayHint) then
				vim.keymap.set("n", "<leader>th", function()
					vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = bufnr }))
				end, vim.tbl_extend("force", opts, { desc = "LSP: Toggle Inlay Hints" }))
			end

			-- Organize imports
			if client:supports_method("textDocument/codeAction", bufnr) then
				vim.keymap.set("n", "<leader>oi", function()
					vim.lsp.buf.code_action({
						context = { only = { "source.organizeImports" }, diagnostics = {} },
						apply = true,
						bufnr = bufnr,
					})
					vim.defer_fn(function()
						vim.lsp.buf.format({ bufnr = bufnr })
					end, 50)
				end, vim.tbl_extend("force", opts, { desc = "LSP: Organize Imports" }))
			end

			-- Document highlight on cursor hold
			if client:supports_method(vim.lsp.protocol.Methods.textDocument_documentHighlight) then
				local augroup = vim.api.nvim_create_augroup("lsp-highlight", { clear = false })
				vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
					buffer = bufnr,
					group = augroup,
					callback = vim.lsp.buf.document_highlight,
				})
				vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI" }, {
					buffer = bufnr,
					group = augroup,
					callback = vim.lsp.buf.clear_references,
				})
				vim.api.nvim_create_autocmd("LspDetach", {
					group = vim.api.nvim_create_augroup("lsp-detach", { clear = true }),
					callback = function(ev2)
						vim.lsp.buf.clear_references()
						vim.api.nvim_clear_autocmds({ group = "lsp-highlight", buffer = ev2.buf })
					end,
				})
			end
		end

		vim.api.nvim_create_autocmd("LspAttach", {
			group = vim.api.nvim_create_augroup("lsp-attach", { clear = true }),
			callback = lsp_on_attach,
		})

		-- ── Capabilities (blink.cmp) ─────────────────────────────────────
		vim.lsp.config["*"] = {
			capabilities = vim.tbl_deep_extend(
				"force",
				vim.lsp.protocol.make_client_capabilities(),
				require("blink.cmp").get_lsp_capabilities()
			),
		}

		-- ── Servers ──────────────────────────────────────────────────────
		local servers = {
			clangd = {},
			ts_ls = {},
			html = { filetypes = { "html", "twig", "hbs" } },
			templ = { filetypes = { "templ" } },
			cssls = {},
			tailwindcss = {
				settings = {
					tailwindCSS = {
						includeLanguages = { templ = "html" },
					},
				},
			},
			dockerls = {},
			sqls = {},
			terraformls = {},
			jsonls = {},
			yamlls = {},
			pyright = {},
			bashls = {},
			gopls = {},
			lua_ls = {
				settings = {
					Lua = {
						diagnostics = { globals = { "vim" } },
						telemetry = { enable = false },
						completion = { callSnippet = "Replace" },
						runtime = { version = "LuaJIT" },
						workspace = {
							checkThirdParty = false,
							library = vim.api.nvim_get_runtime_file("", true),
						},
						format = { enable = false },
					},
				},
			},
		}

		-- Install all servers + stylua via mason
		local ensure_installed = vim.tbl_keys(servers)
		vim.list_extend(ensure_installed, {
			-- formatters
			"stylua",
			"prettier",
			"black",
			"isort",
			"goimports",
			"clang-format",
			-- linters
			"luacheck",
			"ruff",
			"eslint_d",
			"golangci-lint",
			"jsonlint",
			"taplo",
			"hadolint",
			"clangd",
		})
		require("mason-tool-installer").setup({ ensure_installed = ensure_installed })

		-- Register and enable each server using the new API
		for server, cfg in pairs(servers) do
			vim.lsp.config(server, cfg)
			vim.lsp.enable(server)
		end
	end,
}
