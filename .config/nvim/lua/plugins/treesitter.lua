-- nvim-treesitter `main` branch: setup() only takes install_dir; highlighting
-- and indent must be started per-buffer. Installing parsers needs the
-- `tree-sitter` CLI on PATH.
local parsers = {
  "html", "css", "typescript", "tsx", "javascript", "json",
  "lua", "vim", "vimdoc", "rust", "c", "cpp", "python", "bash", "nix",
  "markdown", "markdown_inline",
}

return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  lazy = false,
  build = ":TSUpdate",
  config = function()
    if vim.fn.executable("tree-sitter") == 1 then
      require("nvim-treesitter").install(parsers)
    end
    vim.api.nvim_create_autocmd("FileType", {
      callback = function(ev)
        if pcall(vim.treesitter.start, ev.buf) then
          vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end
      end,
    })
  end,
}
