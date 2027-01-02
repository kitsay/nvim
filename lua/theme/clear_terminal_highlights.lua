-- This makes the :terminal colors get your exact terminal colors not the theme defined colors.
local function clear_term_colors()
  for i = 0, 15 do
    vim.g["terminal_color_" .. i] = nil
  end
end

-- Run immediately after your colorscheme loads
clear_term_colors()

-- Re-run automatically if you switch colorschemes later
vim.api.nvim_create_autocmd("ColorScheme", {
  callback = clear_term_colors,
})

