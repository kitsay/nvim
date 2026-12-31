return {
    "miikanissi/modus-themes.nvim",
    lazy = false,
    priority = 1000,
    config = function()
        require("modus-themes").setup({
            -- Theme comes in two styles `modus_operandi` and `modus_vivendi`
            -- `auto` will automatically set style based on background set with vim.o.background
            style = "auto",
            styles = {
                comments = { italic = false },
                keywords = { italic = false },
                functions = { italic = false },
                variables = { italic = false },
            },

            -- Theme comes in four variants `default`, `tinted`, `deuteranopia`, and `tritanopia`
            variants = {
                modus_operandi = "tinted", -- Set variant for `modus_operandi` style
                modus_vivendi = "tinted", -- Set variant for `modus_vivendi` style
            },
            transparent = false, -- Transparent background (as supported by the terminal)
            dim_inactive = false, -- "non-current" windows are dimmed
            hide_inactive_statusline = false, -- Hide statuslines on inactive windows. Works with the standard **StatusLine**, **LuaLine** and **mini.statusline**
            line_nr_column_background = true, -- Distinct background colors in line number column. `false` will disable background color and fallback to Normal background
            sign_column_background = true, -- Distinct background colors in sign column. `false` will disable background color and fallback to Normal background
            ---
            --- You can override specific color groups to use other groups or a hex color
            --- Function will be called with a ColorScheme table
            --- Refer to `extras/lua/modus_operandi.lua` or `extras/lua/modus_vivendi.lua` for the ColorScheme table
            ---@param colors ColorScheme
            on_colors = function(colors) end,

            --- You can override specific highlights to use other groups or a hex color
            --- Function will be called with a Highlights and ColorScheme table
            --- Refer to `extras/lua/modus_operandi.lua` or `extras/lua/modus_vivendi.lua` for the Highlights and ColorScheme table
            ---@param highlights Highlights
            ---@param colors ColorScheme
            -- 2. Specific highlight group overrides (can reference the updated `colors` table)
            on_highlights = function(hl, colors)
                -- Keep CursorLineNr background identical to the rest of the number column
                -- (Works automatically for both modus_operandi and modus_vivendi)
                hl.CursorLineNr = {
                    fg = colors.fg_main,
                    bg = colors.bg_dim, -- Use "NONE" or colors.bg_main if line_nr_column_background = false
                    bold = true,
                }

                -- Optional: if you also want the sign column on the cursor line to match
                hl.CursorLineSign = {
                    bg = colors.bg_dim, -- Use "NONE" if sign_column_background = false
                }
                local is_day = vim.o.background == "light"

                if is_day then
                    -- Clean, native modus_operandi (tinted) mapping for mini.tabline
                    hl.MiniTablineFill = { bg = "#fbf7f0" } -- bg_main (blends cleanly with editor)
                    hl.MiniTablineTabpagesection = { fg = "#000000", bg = "#c9d4e8", bold = true } -- crisp soft-blue pill
                    hl.MiniTablineTrunc = { link = "MiniTablineHidden" }
                    hl.MiniTablineHidden = { fg = "#595959", bg = "#efe9dd" } -- fg_dim on bg_dim (warm ivory)
                    hl.MiniTablineCurrent = { fg = "#000000", bg = "#c9d4e8", bold = true } -- pure black ink on cool-tinted blue pill
                    hl.MiniTablineVisible = { fg = "#193668", bg = "#e4ded2" } -- navy ink on subtle warm sand
                    hl.MiniTablineModifiedHidden = { fg = "#884900", bg = "#efe9dd" } -- warm ochre on bg_dim
                    hl.MiniTablineModifiedCurrent = { fg = "#884900", bg = "#c9d4e8", bold = true } -- bold ochre on active blue pill
                    hl.MiniTablineModifiedVisible = { fg = "#884900", bg = "#e4ded2" } -- warm ochre on subtle warm sand

                    hl.IblIndent = { fg = "#b5aca8", nocombine = true } -- border (step up from #dfd5cf; use #9f9690 for stronger)
                    hl.MiniIndentscopeSymbol = { fg = "#3548cf", nocombine = true } -- blue_warmer
                else
                    -- Native modus_vivendi (tinted) palette mapping for mini.tabline
                    hl.MiniTablineFill = { bg = "#0d0e1c" } -- bg_main
                    hl.MiniTablineTabpagesection = { fg = "#ffffff", bg = "#4a4f69", bold = true } -- fg_main on bg_active
                    hl.MiniTablineTrunc = { link = "MiniTablineHidden" }
                    hl.MiniTablineHidden = { fg = "#989898", bg = "#1d2235" } -- fg_dim on bg_dim
                    hl.MiniTablineCurrent = { fg = "#ffffff", bg = "#4a4f69", bold = true } -- fg_main on bg_active
                    hl.MiniTablineVisible = { fg = "#c6daff", bg = "#2b3045" } -- fg_alt on bg_inactive
                    hl.MiniTablineModifiedHidden = { fg = "#d0bc00", bg = "#1d2235" } -- yellow on bg_dim
                    hl.MiniTablineModifiedCurrent = { fg = "#fec43f", bg = "#4a4f69", bold = true } -- yellow_warmer on bg_active
                    hl.MiniTablineModifiedVisible = { fg = "#fec43f", bg = "#2b3045" } -- yellow_warmer on bg_inactive

                    -- Native modus_vivendi (tinted) palette mapping for mini.tabline
                    hl.IblIndent = { fg = "#4a4f69", nocombine = true } -- border (step up from #26293d; use #61647a for stronger)
                    hl.MiniIndentscopeSymbol = { fg = "#79a8ff", nocombine = true } -- blue_warmer

                    -- Comment fix
                    hl.Comment = { fg = "#a3b5cc" }
                    hl["@comment"] = { link = "Comment" }
                    hl["@comment.documentation"] = { link = "Comment" }
                    hl["@comment.todo"] = { link = "Comment" }
                    hl["@comment.note"] = { link = "Comment" }
                    hl["@comment.warning"] = { link = "Comment" }
                    hl["@comment.error"] = { link = "Comment" }
                    hl["@lsp.type.comment"] = { link = "Comment" }

                    hl.CursorLine = { bg = "#25294a" }
                end
            end,
        })
    end,
}
