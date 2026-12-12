# LazyVim — configuración para Fedora (todo con Mason)

Starter de LazyVim donde **Mason gestiona todos los LSP, formateadores, linters y DAP**.
En una máquina nueva basta con clonar esta configuración y abrir `nvim`: todo se
instala solo (plugins, parsers de treesitter y todas las herramientas de Mason).

## Requisitos

Mason descarga y compila herramientas, por lo que necesita estos binarios del sistema:

- Neovim 0.11+ (`nvim --version`)
- `git`, `curl`, `wget`, `unzip`, `tar`, `gzip`
- Un compilador de C (`gcc` o `clang`) para los parsers de treesitter
- Node 22+ con `npm` (muchos paquetes de Mason se instalan con npm)
- Python 3 con `venv` / `pip` (`debugpy`, `sqlfmt`, `gitlint`, ...)
- Java, detectado automáticamente por `lua/config/java.lua` en `/usr/lib/jvm`
  (o en JavaVirtualMachines en macOS); el `java` por defecto del sistema puede ser más antiguo:
  - JDK 21+ (JDK completo con `javac`, por ejemplo `java-25-openjdk-devel`): runtime
    de `jdtls`. Se asigna como `JAVA_HOME` dentro de Neovim cuando `JAVA_HOME` no está definido.
  - **Groovy necesita un JDK completo 21+ (con `javac`).** Mason compila
    `groovy-language-server` desde el código fuente con Gradle 9.1 (JDK 17–25); esta
    configuración solo selecciona JDK 21+ como `JAVA_HOME`, así que 21+ es el mínimo
    práctico. Una instalación solo con JRE (por ejemplo `java-25-openjdk` sin `-devel`)
    hace fallar la compilación. Probado con `java-25-openjdk-devel`. Después ejecutar
    `:MasonInstall groovy-language-server`.
  - JDK 11–21 (por ejemplo Temurin 17): `kotlin-language-server` 1.3.x falla con
    Java 22+, por lo que se ejecuta con el JDK más reciente dentro de ese rango.
- `tree-sitter-cli`: `nvim-treesitter` (rama `main`) compila los parsers con el CLI `tree-sitter`
- LaTeX (extra `lang.tex`): vimtex no compila por sí mismo, llama a programas externos:
  - `latexmk` + una distribución TeX (`texlive-scheme-medium`) para compilar (`\ll`)
  - `zathura` + `zathura-pdf-mupdf` como visor de PDF con SyncTeX (`\lv` y Ctrl+clic para volver al código)
- Recomendado: `ripgrep`, `fd`, `lazygit`

### Script de instalación (Fedora)

`scripts/install-deps.sh` instala con `dnf` **todo lo que Mason no gestiona**: los
binarios que Mason usa para descargar y compilar herramientas, el CLI de tree-sitter,
el JDK, las utilidades recomendadas y la cadena de LaTeX que usa vimtex. Ejecutarlo
una vez en una máquina nueva antes de abrir `nvim` (se puede repetir sin problema):

```bash
scripts/install-deps.sh             # todo
scripts/install-deps.sh --no-latex  # sin LaTeX (texlive ocupa bastante espacio)
```

Si no hay un JDK 11–21 en `/usr/lib/jvm`, el script avisa: Fedora ya no lo incluye y
`kotlin-language-server` lo necesita (por ejemplo, Temurin 17 de Adoptium).

## Configuración desde cero

```bash
nvim          # lazy.nvim instala los plugins y luego Mason instala todas las herramientas
:Mason        # ver el progreso / reintentar paquetes fallidos
:checkhealth
```

## Qué hay en cada lugar

- `lazyvim.json` — extras de LazyVim activos (lenguajes, DAP, test, formateo, UI).
  Cada extra instala sus propias herramientas con Mason.
- `lua/plugins/custom.lua`:
  - `mason.nvim.ensure_installed` — herramientas que usa esta configuración y que
    ningún extra instala (formateadores de conform, shellcheck, XML/GraphQL/nginx/Groovy, herramientas de git).
  - `nvim-lspconfig.servers` — servidores LSP adicionales (bashls, sqlls, helm_ls, taplo,
    lemminx, biome); Mason los instala automáticamente.
  - `conform.nvim` — formateador por tipo de archivo. Biome formatea
    JS/TS/JSON/CSS solo si el proyecto tiene `biome.json(c)`; si no, se usa prettier.
  - `nvim-jdtls` — evita pasar el `lombok.jar` de Mason cuando no existe.
  - `kotlin_language_server.cmd_env` — lo ejecuta con un JDK 11–21.
- `lua/config/` — opciones, atajos, autocmds, arranque de lazy y detección de Java.
- `KEYMAPS.md` — referencia de atajos.

## Uso diario

- `:Lazy update` para plugins, `:MasonUpdate` + `:Mason` (`U`) para herramientas, `:TSUpdate` para parsers.
- Si un LSP no arranca: `:LspInfo` y luego `:Mason` para comprobar que el paquete está instalado.
- Si `conform` indica que falta un formateador: `:checkhealth conform` y `:Mason`.

## Problemas conocidos

- La última versión de `jdtls` en el registro de Mason puede apuntar a un snapshot de
  Eclipse que ya fue eliminado (`wget` exit 8 / HTTP 404). Instalar una versión fija:
  `:MasonInstall jdtls@v1.63.0`, y volver a intentar la última después de `:MasonUpdate`.
