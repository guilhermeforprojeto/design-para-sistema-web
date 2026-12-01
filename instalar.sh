#!/usr/bin/env bash
# Instala a skill /design-sistema-web no Claude Code (para todos os projetos).
# Uso: bash instalar.sh            -> ~/.claude/skills/design-sistema-web
#      bash instalar.sh --projeto  -> ./.claude/skills/design-sistema-web (só este projeto)
set -euo pipefail

ORIGEM="$(cd "$(dirname "$0")" && pwd)/skills/design-sistema-web"
if [[ "${1:-}" == "--projeto" ]]; then
  DESTINO="./.claude/skills/design-sistema-web"
else
  DESTINO="$HOME/.claude/skills/design-sistema-web"
fi

[[ -f "$ORIGEM/SKILL.md" ]] || { echo "❌ Não achei skills/design-sistema-web/SKILL.md. Rode a partir do repositório clonado."; exit 1; }

mkdir -p "$DESTINO"
cp "$ORIGEM/SKILL.md" "$DESTINO/SKILL.md"
echo "✅ Skill instalada em $DESTINO"
echo "   Abra o Claude Code no seu projeto e digite: /design-sistema-web"
