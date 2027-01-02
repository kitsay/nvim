local file = vim.fn.stdpath("state") .. "/colorscheme"
local dark = "github_dark_default"
local light = "github_light_default"
local current = dark

local function apply(name)
  vim.g.colors_name = nil -- avoid reloading the old theme
  if name == light then
    vim.o.background = "light"
  elseif name == dark then
    vim.o.background = "dark"
  end

  if pcall(vim.cmd.colorscheme, name) then
    current = name
    vim.fn.writefile({ name }, file)
  end
end

-- Also save themes picked with :colorscheme
vim.api.nvim_create_autocmd("ColorScheme", {
  group = vim.api.nvim_create_augroup("SaveTheme", { clear = true }),
  callback = function(args)
    current = args.match
    vim.fn.writefile({ current }, file)
  end,
})

apply(vim.fn.filereadable(file) == 1 and vim.fn.readfile(file)[1] or dark)

vim.keymap.set("n", "<leader>tt", function()
  apply(current == light and dark or light)
end, { desc = "Toggle GitHub theme" })
