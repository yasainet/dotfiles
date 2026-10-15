return {
  "mfussenegger/nvim-lint",
  event = { "BufReadPre", "BufNewFile" },
  config = function()
    local lint = require("lint")

    lint.linters_by_ft = {
      zsh = { "zsh" },
      dockerfile = { "hadolint" },
      ["yaml.ghaction"] = { "actionlint" },
    }

    -- FileChangedShellPost
    vim.api.nvim_create_autocmd({ "BufReadPost", "BufWritePost", "FileChangedShellPost" }, {
      group = vim.api.nvim_create_augroup("lint", { clear = true }),
      callback = function(args)
        if vim.api.nvim_buf_is_valid(args.buf) then
          vim.api.nvim_buf_call(args.buf, function()
            lint.try_lint()
          end)
        end
      end,
    })
  end,
}
