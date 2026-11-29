local opt = vim.opt

opt.number = true          
opt.relativenumber = false 
opt.cursorline = true      
opt.termguicolors = true   
opt.signcolumn = "yes"     
opt.scrolloff = 8          
opt.tabstop = 2
opt.shiftwidth = 2
opt.expandtab = true
vim.g.mapleader = " "
vim.g.maplocalleader = " "
opt.wrap = false  
opt.scrolloff = 4
opt.sidescrolloff = 8
opt.cmdheight = 1
opt.laststatus = 2 

vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(ev)
    local opts = { buffer = ev.buf }
    vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
    vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
    vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
    vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
    vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
  end,
})

vim.diagnostic.config({
  virtual_text = false
  signs = true,
  underline = true,
  update_in_insert = false,
  severity_sort = true,
})

vim.api.nvim_create_autocmd("CursorHold", {
  callback = function()
    vim.diagnostic.open_float(nil, { focus = false, scope = "cursor" })
  end,
})

local function git_statusline()
  local head = vim.b.gitsigns_head
  local dict = vim.b.gitsigns_status_dict

  if not head or head == "" then
    return ""
  end

  local parts = { " " .. head }

  if dict then
    if dict.added and dict.added > 0 then
      table.insert(parts, "+" .. dict.added)
    end
    if dict.changed and dict.changed > 0 then
      table.insert(parts, "~" .. dict.changed)
    end
    if dict.removed and dict.removed > 0 then
      table.insert(parts, "-" .. dict.removed)
    end
  end

  return table.concat(parts, " ") .. "  "
end

_G.GitStatusline = git_statusline

vim.opt.laststatus = 2
vim.opt.statusline = table.concat({
  "  %f %m%r",
  "%=",
  "%{v:lua.GitStatusline()}",
  "%l:%c  %p%%  ",
})

vim.api.nvim_create_autocmd("User", {
  pattern = "GitSignsUpdate",
  callback = function()
    vim.cmd("redrawstatus")
  end,
})

vim.opt.updatetime = 400
