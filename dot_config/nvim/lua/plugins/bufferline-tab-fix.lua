-- bufferline derives tab_selected's fg from TabLineSel.bg and its bg from
-- Normal.bg. In gruvbox and rose-pine those are near-identical, so the selected
-- tab's label vanishes. A fixed colour would suit one theme only, so borrow an
-- accent from the active theme when the contrast is too low.
-- bufferline calls opts.highlights again on every ColorScheme event.

local MIN_CONTRAST = 3.0 -- WCAG ratio for large/bold UI text

---@return number?, number?, number?
local function to_rgb(hex)
  if type(hex) ~= "string" then return nil end
  local r, g, b = hex:match("^#(%x%x)(%x%x)(%x%x)$")
  if not r then return nil end
  return tonumber(r, 16), tonumber(g, 16), tonumber(b, 16)
end

---Relative luminance per WCAG 2.x
---@return number?
local function luminance(hex)
  local r, g, b = to_rgb(hex)
  if not r then return nil end
  local function channel(c)
    c = c / 255
    return c <= 0.03928 and c / 12.92 or ((c + 0.055) / 1.055) ^ 2.4
  end
  return 0.2126 * channel(r) + 0.7152 * channel(g) + 0.0722 * channel(b)
end

---@return number? ratio between 1 and 21, or nil if either colour is unresolvable
local function contrast(a, b)
  local la, lb = luminance(a), luminance(b)
  if not la or not lb then return nil end
  if la < lb then
    la, lb = lb, la
  end
  return (la + 0.05) / (lb + 0.05)
end

---@return string? hex foreground of a highlight group, following links
local function group_fg(name)
  local ok, hl = pcall(vim.api.nvim_get_hl, 0, { name = name, link = false })
  if not ok or not hl or not hl.fg then return nil end
  return ("#%06x"):format(hl.fg)
end

-- Normal goes last, since its fg is legible against Normal.bg by definition.
local CANDIDATES = { "Function", "String", "Identifier", "Special", "Directory", "Normal" }

return {
  "akinsho/bufferline.nvim",
  opts = {
    highlights = function(defaults)
      local default_tab = defaults.highlights.tab_selected
      local bg, fg = default_tab.bg, default_tab.fg

      local current = contrast(fg, bg)
      if current and current >= MIN_CONTRAST then
        return {}
      end

      local best, best_ratio = nil, current or 0
      for _, group in ipairs(CANDIDATES) do
        local candidate = group_fg(group)
        local ratio = candidate and contrast(candidate, bg)
        if ratio and ratio > best_ratio then
          best, best_ratio = candidate, ratio
          if ratio >= MIN_CONTRAST then break end
        end
      end

      if not best then return {} end
      return { tab_selected = { fg = best } }
    end,
  },
}
