-- Numérotation
vim.opt.nu = true
vim.opt.relativenumber = true

-- Tabulation
vim.opt.tabstop = 2
vim.opt.softtabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true
vim.opt.smartindent = true

-- Ligne longue
vim.opt.wrap = false

-- Fichiers temporaires / swap / backup
vim.opt.swapfile = false
vim.opt.backup = false

-- Configuration du undodir (compatible Windows)
local home = os.getenv("HOME") or os.getenv("USERPROFILE")
if home then
    local undodir = home .. "/.vim/undodir"
    vim.opt.undodir = undodir
    vim.opt.undofile = true
    -- Crée le dossier s'il n'existe pas
    vim.fn.mkdir(undodir, "p")
else
    vim.notify("Impossible de configurer undodir : $HOME ou $USERPROFILE non défini", vim.log.levels.WARN)
end

-- Recherche
vim.opt.hlsearch = false
vim.opt.incsearch = true

-- Couleurs
vim.opt.termguicolors = true

-- Scroll / UI
vim.opt.scrolloff = 8
vim.opt.signcolumn = "yes"
vim.opt.isfname:append("@-@")

-- Performance
vim.opt.updatetime = 50

-- Affichage vertical
vim.opt.colorcolumn = "120"

