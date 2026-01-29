return {
  "mfussenegger/nvim-jdtls",
  dependencies = {
    "williamboman/mason.nvim",
    "neovim/nvim-lspconfig",
    "mfussenegger/nvim-dap",
  },
  ft = "java",
  config = function()
    local jdtls = require("jdtls")
    local root_markers = { "gradlew", "mvnw", ".git" }
    local root_dir = jdtls.setup.find_root(root_markers)
    if root_dir == "" then
      return
    end

    local project_name = vim.fn.fnamemodify(root_dir, ":p:h:t")
    local workspace_dir = vim.fn.stdpath("data") .. "/site/java/workspace-root/" .. project_name

    local jdtls_config = {
      cmd = { "jdtls" },
      root_dir = root_dir,
      workspace_dir = workspace_dir,
      on_attach = function(client, bufnr)
        jdtls.setup_dap({ hotcodereplace = "auto" })
        jdtls.setup.add_commands()
      end,
    }

    jdtls.start_or_attach(jdtls_config)
  end,
}