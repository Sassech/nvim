-- Options: defaults documentados como referencia
-- LazyVim ya carga estas opciones automáticamente.
-- Solo descomentar y modificar para overridear.
-- https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
--
-- Para sobrescribir: copiar la línea, descomentar y cambiar el valor.

-- ═══════════════════════════════════════════════════════════
-- LEADER KEYS
-- ═══════════════════════════════════════════════════════════
-- <leader> es la tecla "espacio" por defecto.
-- <localleader> es "\" (barra invertida).

-- Para cambiar:
--   vim.g.mapleader = " "
--   vim.g.maplocalleader = "\\"

-- ═══════════════════════════════════════════════════════════
-- FORMATO AUTOMÁTICO
-- ═══════════════════════════════════════════════════════════
-- autoformat = true  →  formatea automáticamente al guardar
--                        (usando conform.nvim)

-- Para deshabilitar:
--   vim.g.autoformat = false

-- ═══════════════════════════════════════════════════════════
-- ANIMACIONES
-- ═══════════════════════════════════════════════════════════
-- snacks_animate = true  →  animaciones suavizadas en snacks
--                            (scroll, indent, etc.)

-- Para deshabilitar globalmente:
--   vim.g.snacks_animate = false

-- ═══════════════════════════════════════════════════════════
-- PICKER (buscador)
-- ═══════════════════════════════════════════════════════════
-- lazyvim_picker = "auto"  →  detecta automáticamente entre
--                             telescope y fzf según el extra instalado.

-- Para forzar telescope:
--   vim.g.lazyvim_picker = "telescope"

-- ═══════════════════════════════════════════════════════════
-- COMPLETION ENGINE (autocompletado)
-- ═══════════════════════════════════════════════════════════
-- lazyvim_cmp = "auto"  →  detecta entre nvim-cmp y blink.cmp
-- ai_cmp = true         →  usa AI como fuente de completado
--                          en vez de sugerencias inline

-- Para cambiar:
--   vim.g.lazyvim_cmp = "nvim-cmp"
--   vim.g.ai_cmp = false

-- ═══════════════════════════════════════════════════════════
-- ROOT DIRECTORY (detección de raíz del proyecto)
-- ═══════════════════════════════════════════════════════════
-- root_spec = { "lsp", { ".git", "lua" }, "cwd" }
--   Detecta la raíz del proyecto en este orden:
--   1. LSP (pregunta al servidor LSP)
--   2. Presencia de .git o lua/
--   3. Directorio actual (cwd)

-- Para cambiar:
--   vim.g.root_spec = { "lsp", { ".git" }, "cwd" }

-- ═══════════════════════════════════════════════════════════
-- LSP ROOT IGNORE
-- ═══════════════════════════════════════════════════════════
-- Ignora servidores LSP específicos para detección de raíz.
-- Por defecto ignora copilot.

--   vim.g.root_lsp_ignore = { "copilot" }

-- ═══════════════════════════════════════════════════════════
-- ADVERTENCIAS DE DEPRECACIÓN
-- ═══════════════════════════════════════════════════════════
-- deprecation_warnings = false  →  oculta warnings de
--                                  funciones deprecadas

-- Para activarlas:
--   vim.g.deprecation_warnings = true

-- ═══════════════════════════════════════════════════════════
-- TROUBLE EN LUALINE
-- ═══════════════════════════════════════════════════════════
-- Muestra la ubicación de symbolos en la barra de estado.

--   vim.g.trouble_lualine = true

-- ═══════════════════════════════════════════════════════════
-- GUARDADO AUTOMÁTICO
-- ═══════════════════════════════════════════════════════════
-- autowrite = true  →  guarda automáticamente al cambiar
--                      de buffer, perder foco, etc.

--   opt.autowrite = true

-- ═══════════════════════════════════════════════════════════
-- CLIPBOARD (portapapeles del sistema)
-- ═══════════════════════════════════════════════════════════
-- clipboard = "unnamedplus"  →  sincroniza con el portapapeles
--                               del sistema. Si estás en SSH,
--                               usa OSC 52 en vez de xclip.
--   opt.clipboard = "unnamedplus"

-- ═══════════════════════════════════════════════════════════
-- COMPLETADO (menú)
-- ═══════════════════════════════════════════════════════════
-- completeopt = "menu,menuone,noselect"
--   menu      →  muestra menú de opciones
--   menuone   →  muestra menú aunque haya una sola opción
--   noselect  →  no selecciona automáticamente la primera

--   opt.completeopt = "menu,menuone,noselect"

-- ═══════════════════════════════════════════════════════════
-- CONCEAL LEVEL (ocultar marcadores)
-- ═══════════════════════════════════════════════════════════
-- conceallevel = 2  →  oculta markup como *bold* y _italic_
--                      pero muestra los caracteres de sustitución

--   opt.conceallevel = 2

-- ═══════════════════════════════════════════════════════════
-- CONFIRMAR ANTES DE SALIR
-- ═══════════════════════════════════════════════════════════
-- confirm = true  →  pide confirmación si hay cambios sin guardar

--   opt.confirm = true

-- ═══════════════════════════════════════════════════════════
-- CURSORLINE
-- ═══════════════════════════════════════════════════════════
-- cursorline = true  →  resalta la línea del cursor

--   opt.cursorline = true

-- ═══════════════════════════════════════════════════════════
-- TABS VS ESPACIOS
-- ═══════════════════════════════════════════════════════════
-- expandtab = true   →  espacios en vez de tabs
-- tabstop = 2        →  un tab = 2 espacios
-- shiftwidth = 2     →  indentación = 2 espacios
-- shiftround = true  →  redondea indentación al múltiplo

-- Para cambiar a tabs de 4 espacios:
--   opt.expandtab = true
--   opt.tabstop = 4
--   opt.shiftwidth = 4

-- ═══════════════════════════════════════════════════════════
-- NÚMEROS DE LÍNEA
-- ═══════════════════════════════════════════════════════════
-- number = true          →  muestra número de línea
-- relativenumber = true  →  números relativos (distancia
--                           desde la línea actual)

-- Para números absolutos solamente:
--   opt.number = true
--   opt.relativenumber = false

-- ═══════════════════════════════════════════════════════════
-- BÚSQUEDA
-- ═══════════════════════════════════════════════════════════
-- ignorecase = true   →  ignora mayúsculas/minúsculas
-- smartcase = true    →  si escribís mayúscula, respeta
--                        mayúsculas (overridea ignorecase)
-- inccommand = "nosplit"  →  preview en vivo de :s

--   opt.ignorecase = true
--   opt.smartcase = true

-- ═══════════════════════════════════════════════════════════
-- MOUSE
-- ═══════════════════════════════════════════════════════════
-- mouse = "a"  →  mouse habilitado en todos los modos

--   opt.mouse = "a"

-- ═══════════════════════════════════════════════════════════
-- SCROLL / CONTEXTO VISUAL
-- ═══════════════════════════════════════════════════════════
-- scrolloff = 4      →  mínimo 4 líneas de contexto arriba/abajo
-- sidescrolloff = 8  →  mínimo 8 columnas de contexto izquierda/derecha
-- smoothscroll = true  →  scroll suavizado

--   opt.scrolloff = 4
--   opt.sidescrolloff = 8

-- ═══════════════════════════════════════════════════════════
-- SIGNCOLUMN (columna de signos)
-- ═══════════════════════════════════════════════════════════
-- signcolumn = "yes"  →  siempre muestra la columna de signos
--                        (git, diagnósticos, etc.)

--   opt.signcolumn = "yes"

-- ═══════════════════════════════════════════════════════════
-- LINE WRAP (ajuste de línea)
-- ═══════════════════════════════════════════════════════════
-- wrap = false       →  no corta líneas largas
-- linebreak = true   →  si wrap está activo, corta en palabras
--                        (no en medio de una palabra)
-- list = true        →  muestra caracteres invisibles (tabs, etc.)

-- Para activar wrap:
--   opt.wrap = true
--   opt.linebreak = true

-- ═══════════════════════════════════════════════════════════
-- SPLITS (división de ventanas)
-- ═══════════════════════════════════════════════════════════
-- splitbelow = true  →  split horizontal abre abajo
-- splitright = true  →  split vertical abre a la derecha
-- splitkeep = "screen"  →  mantiene el contenido visible

--   opt.splitbelow = true
--   opt.splitright = true

-- ═══════════════════════════════════════════════════════════
-- STATUSBAR (barra de estado)
-- ═══════════════════════════════════════════════════════════
-- laststatus = 3  →  barra global (una sola para todas las
--                     ventanas)
-- showmode = false  →  no muestra -- INSERT -- porque ya
--                       está en la statusline
-- ruler = false     →  oculta el ruler por defecto

--   opt.laststatus = 3
--   opt.showmode = false

-- ═══════════════════════════════════════════════════════════
-- COLORES / TEMA
-- ═══════════════════════════════════════════════════════════
-- termguicolors = true  →  colores true color (24-bit)

--   opt.termguicolors = true

-- ═══════════════════════════════════════════════════════════
-- TIMEOUT (which-key)
-- ═══════════════════════════════════════════════════════════
-- timeoutlen = 300  →  tiempo en ms para que aparezca
--                      which-key después de presionar <leader>

-- Para más tiempo:
--   opt.timeoutlen = 500

-- ═══════════════════════════════════════════════════════════
-- UNDO (deshacer)
-- ═══════════════════════════════════════════════════════════
-- undofile = true    →  persiste el historial de undo entre
--                       sesiones (archivo .un~)
-- undolevels = 10000 →  máximo de cambios para deshacer

--   opt.undofile = true
--   opt.undolevels = 10000

-- ═══════════════════════════════════════════════════════════
-- UPDATETIME
-- ═══════════════════════════════════════════════════════════
-- updatetime = 200  →  cada 200ms dispara CursorHold y
--                      guarda swap file. Más bajo = más
--                      responsivo pero más escrituras a disco.

--   opt.updatetime = 200

-- ═══════════════════════════════════════════════════════════
-- FOLDING (plegado de código)
-- ═══════════════════════════════════════════════════════════
-- foldmethod = "indent"  →  pliega por indentación
-- foldlevel = 99         →  todo abierto por defecto
-- foldtext = ""          →  sin texto personalizado en fold

--   opt.foldmethod = "indent"
--   opt.foldlevel = 99

-- ═══════════════════════════════════════════════════════════
-- SPELL (ortografía)
-- ═══════════════════════════════════════════════════════════
-- spelllang = { "en" }  →  diccionario en inglés

-- Para español:
--   opt.spelllang = { "es" }

-- ═══════════════════════════════════════════════════════════
-- SESSION (guardar/restaurar sesión)
-- ═══════════════════════════════════════════════════════════
-- Qué guarda al hacer :mksession:
--   buffers, curdir, tabpages, winsize, help,
--   globals, skiprtp, folds

--   opt.sessionoptions = { "buffers", "curdir", "tabpages", "winsize", "help", "globals", "skiprtp", "folds" }

-- ═══════════════════════════════════════════════════════════
-- GREP (búsqueda en archivos)
-- ═══════════════════════════════════════════════════════════
-- grepprg = "rg --vimgrep"  →  usa ripgrep para :grep
-- grepformat = "%f:%l:%c:%m"  →  formato archivo:línea:columna:mensaje

--   opt.grepprg = "rg --vimgrep"

-- ═══════════════════════════════════════════════════════════
-- POPUP MENU (menú de autocompletado)
-- ═══════════════════════════════════════════════════════════
-- pumblend = 10   →  transparencia del popup
-- pumheight = 10  →  máximo 10 items visibles

--   opt.pumblend = 10
--   opt.pumheight = 10

-- ═══════════════════════════════════════════════════════════
-- FORMATEXPR (formateo inteligente)
-- ═══════════════════════════════════════════════════════════
-- formatexpr = "v:lua.LazyVim.format.formatexpr()"
-- formatoptions = "jcroqlnt"
--   j  →  elimina comentario al unir líneas
--   c  →  auto-wrap comentarios
--   r  →  inserta líder de comentario con Enter
--   o  →  inserta líder con o/O
--   q  →  formateo con gq
--   l  →  no wrap en líneas largas ya existentes
--   n  →  reconoce listas numeradas
--   t  →  auto-wrap text

--   opt.formatexpr = "v:lua.LazyVim.format.formatexpr()"
--   opt.formatoptions = "jcroqlnt"

-- ═══════════════════════════════════════════════════════════
-- FILLCHARS (caracteres para plegado/diff/eob)
-- ═══════════════════════════════════════════════════════════
--   opt.fillchars = {
--     foldopen = "",
--     foldclose = "",
--     fold = " ",
--     foldsep = " ",
--     diff = "╱",
--     eob = " ",
--   }

-- ═══════════════════════════════════════════════════════════
-- VIRTUAL EDIT
-- ═══════════════════════════════════════════════════════════
-- virtualedit = "block"  →  permite mover el cursor a zonas
--                           sin texto en modo visual block

--   opt.virtualedit = "block"

-- ═══════════════════════════════════════════════════════════
-- WILDMODE (completado en comandos)
-- ═══════════════════════════════════════════════════════════
-- wildmode = "longest:full,full"
--   longest:full  →  completa hasta el máximo común
--   full          →  muestra el menú completo

--   opt.wildmode = "longest:full,full"

-- ═══════════════════════════════════════════════════════════
-- WINMINWIDTH (ancho mínimo de ventana)
-- ═══════════════════════════════════════════════════════════
-- winminwidth = 5  →  evita que las ventanas se achiquen
--                     demasiado

--   opt.winminwidth = 5

-- ═══════════════════════════════════════════════════════════
-- JUMPOPTIONS
-- ═══════════════════════════════════════════════════════════
-- jumpoptions = "view"  →  al saltar con Ctrl+o/Ctrl+i,
--                          restaura la posición en la ventana

--   opt.jumpoptions = "view"

-- ═══════════════════════════════════════════════════════════
-- MARKDOWN
-- ═══════════════════════════════════════════════════════════
-- markdown_recommended_style = 0  →  evita que los plugins
--                                     de markdown cambien
--                                     la indentación

--   vim.g.markdown_recommended_style = 0

-- ═══════════════════════════════════════════════════════════
-- SHORTMESS (mensajes cortos)
-- ═══════════════════════════════════════════════════════════
-- Agrega flags para acortar mensajes:
--   W  →  no "written" al guardar
--   I  →  no intro message
--   c  →  no "match N of N" al completar
--   C  →  no mensaje de completado

--   opt.shortmess:append({ W = true, I = true, c = true, C = true })

-- ═══════════════════════════════════════════════════════════
-- STATUSDCOLUMN (columna de estado)
-- ═══════════════════════════════════════════════════════════
-- statuscolumn = [[%!v:lua.LazyVim.statuscolumn()]]
--   Columna personalizada que muestra: número de línea,
--   signos git, signos de diagnóstico, fold, etc.

--   opt.statuscolumn = [[%!v:lua.LazyVim.statuscolumn()]]

-- ═══════════════════════════════════════════════════════════
-- JAVA_HOME (jdtls / kotlin-language-server / Mason builds)
-- ═══════════════════════════════════════════════════════════
-- jdtls needs Java 21+, and Mason builds groovy-language-server with
-- Gradle (needs a full JDK). If JAVA_HOME is unset, point it (only inside
-- Neovim) to the newest installed Java 21+, preferring a full JDK (javac).
-- The system default `java` is left untouched.
if (vim.env.JAVA_HOME or "") == "" then
  local home = require("config.java").find_home(21)
  if home then
    vim.env.JAVA_HOME = home
    vim.env.PATH = home .. "/bin:" .. vim.env.PATH
  end
end
