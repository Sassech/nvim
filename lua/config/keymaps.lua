-- Keymaps: defaults documentados como referencia
-- LazyVim ya carga estos keymaps automáticamente.
-- Solo descomentar y modificar para overridear.
-- https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
--
-- Para sobrescribir: copiar el bloque, descomentar y cambiar.
-- Para agregar uno nuevo: solo escribir el vim.keymap.set().

-- ═══════════════════════════════════════════════════════════
-- MOVIMIENTO MEJORADO (gj/gk respetan wrap visual)
-- ═══════════════════════════════════════════════════════════
-- j / k  →  bajan/suben línea a línea. Si la línea está
--           wrapped (ocupa varias visuales), usa gj/gk para
--           moverse por líneas visuales en vez de saltar.
-- <Down> / <Up>  →  igual que j/k, versión con flechas.

-- Para sobrescribir:
--   vim.keymap.set({ "n", "x" }, "j", "j", { desc = "Down" })
--   vim.keymap.set({ "n", "x" }, "k", "k", { desc = "Up" })

-- ═══════════════════════════════════════════════════════════
-- NAVEGACIÓN ENTRE VENTANAS (Ctrl + hjkl)
-- ═══════════════════════════════════════════════════════════
-- <C-h>  →  moverse a la ventana de la izquierda
-- <C-j>  →  moverse a la ventana de abajo
-- <C-k>  →  moverse a la ventana de arriba
-- <C-l>  →  moverse a la ventana de la derecha

-- Para sobrescribir:
--   vim.keymap.set("n", "<C-h>", "<C-w>h", { desc = "Go to Left Window" })
--   vim.keymap.set("n", "<C-j>", "<C-w>j", { desc = "Go to Lower Window" })
--   vim.keymap.set("n", "<C-k>", "<C-w>k", { desc = "Go to Upper Window" })
--   vim.keymap.set("n", "<C-l>", "<C-w>l", { desc = "Go to Right Window" })

-- ═══════════════════════════════════════════════════════════
-- REDIMENSIONAR VENTANAS (Ctrl + flechas)
-- ═══════════════════════════════════════════════════════════
-- <C-Up>     →  aumentar altura de la ventana actual (+2)
-- <C-Down>   →  disminuir altura (-2)
-- <C-Right>   →  disminuir ancho (-2)
-- <C-Left>  →  aumentar ancho (+2)

-- Para sobrescribir:
--   vim.keymap.set("n", "<C-Up>", "<cmd>resize +2<cr>", { desc = "Increase Window Height" })
--   vim.keymap.set("n", "<C-Down>", "<cmd>resize -2<cr>", { desc = "Decrease Window Height" })
vim.keymap.set("n", "<C-Right>", "<cmd>vertical resize -2<cr>", { desc = "Decrease Window Width" })
vim.keymap.set("n", "<C-Left>", "<cmd>vertical resize +2<cr>", { desc = "Increase Window Width" })

-- ═══════════════════════════════════════════════════════════
-- MOVER LÍNEAS (Alt + j/k)
-- ════════════════════════════════════════════════════
-- <A-j>  →  mueve la línea actual (o selección) hacia abajo
-- <A-k>  →  mueve la línea actual (o selección) hacia arriba
-- Funciona en: normal, insert (con gi al final), visual

-- Para sobrescribir en modo normal:
--   vim.keymap.set("n", "<A-j>", "<cmd>move .+1<cr>==", { desc = "Move Down" })
--   vim.keymap.set("n", "<A-k>", "<cmd>move .-2<cr>==", { desc = "Move Up" })
--
-- Para agregar en modo visual:
--   vim.keymap.set("v", "<A-j>", ":<C-u>move '>+1<cr>gv=gv", { desc = "Move Down" })
--   vim.keymap.set("v", "<A-k>", ":<C-u>move '<-2<cr>gv=gv", { desc = "Move Up" })

-- ═══════════════════════════════════════════════════════════
-- NAVEGACIÓN ENTRE BUFFERS
-- ═══════════════════════════════════════════════════════════
-- <S-h> / [b  →  buffer anterior
-- <S-l> / ]b  →  buffer siguiente
-- <leader>bb / <leader>`  →  alternar al último buffer
-- <leader>bd  →  cerrar buffer actual (sin cerrar ventana)
-- <leader>bo  →  cerrar todos los otros buffers
-- <leader>bD  →  cerrar buffer Y la ventana (":bd")

-- Para sobrescribir:
--   vim.keymap.set("n", "<S-h>", "<cmd>bprevious<cr>", { desc = "Prev Buffer" })
--   vim.keymap.set("n", "<S-l>", "<cmd>bnext<cr>", { desc = "Next Buffer" })
--   vim.keymap.set("n", "[b", "<cmd>bprevious<cr>", { desc = "Prev Buffer" })
--   vim.keymap.set("n", "]b", "<cmd>bnext<cr>", { desc = "Next Buffer" })
--   vim.keymap.set("n", "<leader>bb", "<cmd>e #<cr>", { desc = "Switch to Other Buffer" })
--   vim.keymap.set("n", "<leader>bd", "<cmd>bd<cr>", { desc = "Delete Buffer" })

-- ═══════════════════════════════════════════════════════════
-- ESCAPE / LIMPIAR BÚSQUEDA
-- ═══════════════════════════════════════════════════════════
-- <esc>  →  limpia el resaltado de búsqueda (nohlsearch)
--           y detiene snippets en expansión

-- Para sobrescribir:
--   vim.keymap.set({ "i", "n", "s" }, "<esc>", "<cmd>noh<cr><esc>", { desc = "Escape and Clear hlsearch" })

-- ═══════════════════════════════════════════════════════════
-- BÚSQUEDA: n / N
-- ═══════════════════════════════════════════════════════════
-- n  →  siguiente resultado de búsqueda
-- N  →  anterior resultado

-- Para sobrescribir:
--   vim.keymap.set("n", "n", "'Nn'[v:searchforward].'zv'", { desc = "Next Search Result", expr = true })
--   vim.keymap.set("n", "N", "'nN'[v:searchforward].'zv'", { desc = "Prev Search Result", expr = true })

-- ═══════════════════════════════════════════════════════════
-- GUARDAR (Ctrl + s)
-- ═══════════════════════════════════════════════════════════
-- <C-s>  →  guarda el archivo actual

-- Para sobrescribir:
--   vim.keymap.set({ "i", "x", "n", "s" }, "<C-s>", "<cmd>w<cr><esc>", { desc = "Save File" })

-- ═══════════════════════════════════════════════════════════
-- COMENTARIOS RÁPIDOS
-- ═══════════════════════════════════════════════════════════
-- gco  →  crea línea vacía debajo con comentario
-- gcO  →  crea línea vacía arriba con comentario

-- Para sobrescribir:
--   vim.keymap.set("n", "gco", "o<esc>Vcx<esc><cmd>normal gcc<cr>fxa<bs>", { desc = "Add Comment Below" })
--   vim.keymap.set("n", "gcO", "O<esc>Vcx<esc><cmd>normal gcc<cr>fxa<bs>", { desc = "Add Comment Above" })

-- ═══════════════════════════════════════════════════════════
-- LAZY (gestor de plugins)
-- ═══════════════════════════════════════════════════════════
-- <leader>l  →  abre la UI de lazy.nvim

--   vim.keymap.set("n", "<leader>l", "<cmd>Lazy<cr>", { desc = "Lazy" })

-- ═══════════════════════════════════════════════════════════
-- DIAGNÓSTICOS LSP
-- ═══════════════════════════════════════════════════════════
-- <leader>cd  →  muestra diagnóstico de la línea en float
-- ]d / [d     →  siguiente/anterior diagnóstico
-- ]e / [e     →  siguiente/anterior ERROR
-- ]w / [w     →  siguiente/anterior WARNING

-- Para sobrescribir:
--   vim.keymap.set("n", "<leader>cd", vim.diagnostic.open_float, { desc = "Line Diagnostics" })
--   vim.keymap.set("n", "]d", vim.diagnostic.goto_next, { desc = "Next Diagnostic" })
--   vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, { desc = "Prev Diagnostic" })

-- ═══════════════════════════════════════════════════════════
-- TOGGLES (prefijo <leader>u)
-- ═══════════════════════════════════════════════════════════
-- <leader>uf  →  toggle auto-format
-- <leader>us  →  toggle spell check
-- <leader>uw  →  toggle word wrap
-- <leader>uL  →  toggle números relativos
-- <leader>ud  →  toggle diagnósticos
-- <leader>ul  →  toggle números de línea
-- <leader>ub  →  toggle dark/light background
-- <leader>uD  →  toggle dim (atenuar)
-- <leader>ua  →  toggle animaciones
-- <leader>ug  →  toggle indent guides
-- <leader>uS  →  toggle scroll suavizado
-- <leader>uh  →  toggle inlay hints
-- <leader>uz  →  toggle zen mode
-- <leader>uZ  →  toggle zoom window

-- ═══════════════════════════════════════════════════════════
-- LAZYGIT
-- ═══════════════════════════════════════════════════════════
-- <leader>gg  →  abre lazygit en root del repo
-- <leader>gG  →  abre lazygit en directorio actual
-- <leader>gl  →  git log del repo
-- <leader>gb  →  blame de la línea actual
-- <leader>gf  →  historial del archivo actual
-- <leader>gB  →  abrir en GitHub
-- <leader>gY  →  copiar URL de GitHub

-- Para sobrescribir:
--   vim.keymap.set("n", "<leader>gg", "<cmd>LazyGit<cr>", { desc = "Lazygit (Root Dir)" })

-- ═══════════════════════════════════════════════════════════
-- SALIR
-- ═══════════════════════════════════════════════════════════
-- <leader>qq  →  cierra Neovim

--   vim.keymap.set("n", "<leader>qq", "<cmd>qa<cr>", { desc = "Quit All" })

-- ═══════════════════════════════════════════════════════════
-- TERMINAL
-- ═══════════════════════════════════════════════════════════
-- <leader>ft  →  terminal flotante en root del proyecto
-- <leader>fT  →  terminal flotante en cwd

--   vim.keymap.set("n", "<leader>ft", "<cmd>terminal<cr>", { desc = "Terminal (Root Dir)" })

-- ═══════════════════════════════════════════════════════════
-- SPLITS / VENTANAS
-- ═══════════════════════════════════════════════════════════
-- <leader>-   →  split horizontal (abajo)
-- <leader>|   →  split vertical (derecha)
-- <leader>wd  →  cerrar ventana actual

-- Para sobrescribir:
--   vim.keymap.set("n", "<leader>-", "<C-W>s", { desc = "Split Window Below" })
--   vim.keymap.set("n", "<leader>|", "<C-W>v", { desc = "Split Window Right" })
--   vim.keymap.set("n", "<leader>wd", "<C-W>c", { desc = "Delete Window" })

-- ═══════════════════════════════════════════════════════════
-- TABS
-- ═══════════════════════════════════════════════════════════
-- <leader><tab><tab>  →  nueva tab
-- <leader><tab>d      →  cerrar tab
-- <leader><tab>l      →  última tab
-- <leader><tab>f      →  primera tab
-- <leader><tab>]      →  siguiente tab
-- <leader><tab>[      →  tab anterior

-- Para sobrescribir:
--   vim.keymap.set("n", "<leader><tab><tab>", "<cmd>tabnew<cr>", { desc = "New Tab" })
--   vim.keymap.set("n", "<leader><tab>d", "<cmd>tabclose<cr>", { desc = "Close Tab" })
--   vim.keymap.set("n", "<leader><tab>]", "<cmd>tabnext<cr>", { desc = "Next Tab" })
--   vim.keymap.set("n", "<leader><tab>[", "<cmd>tabprevious<cr>", { desc = "Previous Tab" })
