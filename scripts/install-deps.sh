#!/usr/bin/env bash
# Instala los paquetes del sistema que esta configuración necesita fuera de Mason (Fedora / dnf).
#
# Mason instala por sí mismo los LSP, formateadores, linters y adaptadores DAP, pero
# los descarga y compila con herramientas del sistema (git, curl, npm, pip, un
# compilador de C, un JDK...). Plugins como vimtex también llaman a programas
# externos (latexmk, un visor de PDF). Este script instala todo eso de una vez.
#
# Uso:
#   scripts/install-deps.sh             # todo
#   scripts/install-deps.sh --no-latex  # sin la cadena de LaTeX
#
# Se puede ejecutar varias veces: dnf omite los paquetes ya instalados.

set -euo pipefail

with_latex=1

for arg in "$@"; do
  case "$arg" in
    --no-latex) with_latex=0 ;;
    -h | --help)
      sed -n '2,13p' "$0" | sed 's/^# \{0,1\}//'
      exit 0
      ;;
    *)
      echo "Opción desconocida: $arg (ver --help)" >&2
      exit 2
      ;;
  esac
done

if ! command -v dnf >/dev/null 2>&1; then
  echo "Este script está pensado para Fedora (dnf). Consulta la lista de paquetes en README.md." >&2
  exit 1
fi

# Neovim.
core=(neovim)

# Mason los usa para descargar, descomprimir y compilar paquetes.
mason=(git curl wget unzip tar gzip gcc make nodejs npm python3 python3-pip)

# nvim-treesitter (rama main) compila los parsers con el CLI de tree-sitter.
treesitter=(tree-sitter-cli)

# JDK completo 21+ (con javac): runtime de jdtls y compilación con Gradle de groovy-language-server.
java=(java-25-openjdk-devel)

# Buscadores (Snacks) e interfaz de git.
tools=(ripgrep fd-find lazygit)

# vimtex (extra lang.tex): latexmk compila y zathura muestra el PDF con SyncTeX.
latex=(texlive-scheme-medium latexmk zathura zathura-pdf-mupdf)

packages=("${core[@]}" "${mason[@]}" "${treesitter[@]}" "${java[@]}" "${tools[@]}")
if [[ $with_latex -eq 1 ]]; then
  packages+=("${latex[@]}")
fi

echo "Instalando: ${packages[*]}"
sudo dnf install -y "${packages[@]}"

# kotlin-language-server 1.3.x falla con Java 22+ y necesita un JDK 11-21.
# Fedora ya no incluye ninguno, así que solo se avisa (por ejemplo, Temurin 17 de Adoptium).
has_jdk_11_21=0
for home in /usr/lib/jvm/*/; do
  java_bin="${home}bin/java"
  [[ -x "$java_bin" ]] || continue
  major=$("$java_bin" -XshowSettings:properties -version 2>&1 |
    awk -F'= ' '/java.specification.version/ {print $2}')
  if [[ -n "$major" && "$major" -ge 11 && "$major" -le 21 ]]; then
    has_jdk_11_21=1
    break
  fi
done
if [[ $has_jdk_11_21 -eq 0 ]]; then
  echo
  echo "Aviso: no se encontró un JDK 11-21 en /usr/lib/jvm. kotlin-language-server lo necesita;"
  echo "       instala Temurin 17 (https://adoptium.net/installation/linux/) si usas Kotlin."
fi

echo
echo "Listo. Abre nvim y deja que lazy.nvim y Mason terminen de instalar (:Mason, :checkhealth)."
