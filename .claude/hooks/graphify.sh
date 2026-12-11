#!/bin/bash
# Mapa do código (graphify) para o Claude Code na nuvem.
# Instala o graphify se faltar e gera graphify-out/ em segundo plano.
# O mapa não vai para o git: cada sessão gera o seu, então nunca dá conflito.
set -euo pipefail

if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

cd "${CLAUDE_PROJECT_DIR:-.}"

if ! command -v graphify >/dev/null 2>&1; then
  if [ ! -x "$HOME/.local/bin/graphify" ]; then
    command -v uv >/dev/null 2>&1 || python3 -m pip install -q uv >/dev/null
    uv tool install -q graphifyy >/dev/null
  fi
  ln -sf "$HOME/.local/bin/graphify" /usr/local/bin/graphify 2>/dev/null \
    || echo 'export PATH="$HOME/.local/bin:$PATH"' >> "${CLAUDE_ENV_FILE:-/dev/null}"
fi

mkdir -p graphify-out
printf '*\n' > graphify-out/.gitignore

atual=$(git rev-parse HEAD 2>/dev/null || echo sem-git)
if [ ! -f graphify-out/graph.json ] || [ "$(cat graphify-out/.commit 2>/dev/null)" != "$atual" ]; then
  nohup bash -c "graphify update . >graphify-out/.update.log 2>&1 && echo '$atual' > graphify-out/.commit" >/dev/null 2>&1 &
fi
