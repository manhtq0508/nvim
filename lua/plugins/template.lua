return {
  "nvimdev/template.nvim",
  cmd = { "Template", "TemProject" },
  config = function()
    local template = require("template")
    template.setup({
      temp_dir = "~/.config/nvim/templates",
      author = "Manh Tran Quang",
      email = "manhtq0508@gmail.com",
    })
    template.register("{{_namespace_cs_}}", function()
      local dir = vim.fn.expand("%:p:h")

      local csproj = vim.fs.find(function(name)
        return name:match("%.csproj$") ~= nil
      end, { path = dir, upward = true, type = "file" })[1]

      if not csproj then
        return vim.fn.fnamemodify(dir, ":t")
      end

      local root = vim.fs.dirname(csproj)
      local project = vim.fn.fnamemodify(csproj, ":t:r")

      local rel = dir:sub(#root + 2)
      if rel == "" then
        return project
      end

      return project .. "." .. rel:gsub("[/\\]", ".")
    end)
  end,
}
