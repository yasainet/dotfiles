return {
  "WhoIsSethDaniel/mason-tool-installer.nvim",
  dependencies = { "mason-org/mason.nvim" },
  opts = {
    ensure_installed = {
      "stylua",
      "prettierd",
      "shellcheck",
      "taplo",
      "shfmt",
      "hadolint",
      "actionlint",
    },
  },
}
