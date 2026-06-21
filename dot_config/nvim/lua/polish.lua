-- This will run last in the setup process and is a good place to configure
-- things like custom filetypes. This is just pure lua so anything that doesn't
-- fit in the normal config locations above can go here

-- Set up custom filetypes
--vim.lsp.set_log_level "debug"
--vim.api.nvim_set_hl(0, "Normal", { bg = "NONE" })

-- Set filetype for Terraform files
vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
  pattern = "*.tf",
  command = "set filetype=terraform",
})
