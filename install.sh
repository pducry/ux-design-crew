#!/bin/bash
#
# UX Design Crew — Installer
#
# Instala a skill e os agentes no Claude Code.
# Uso: ./install.sh
#

set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
CLAUDE_DIR="$HOME/.claude"
SKILLS_DIR="$CLAUDE_DIR/skills"
AGENTS_DIR="$CLAUDE_DIR/agents"

echo "=== UX Design Crew — Instalador ==="
echo ""

# 1. Verificar se ~/.claude existe
if [ ! -d "$CLAUDE_DIR" ]; then
  echo "Criando diretório $CLAUDE_DIR..."
  mkdir -p "$CLAUDE_DIR"
fi

# 2. Criar diretórios se necessário
mkdir -p "$SKILLS_DIR"
mkdir -p "$AGENTS_DIR"

# 3. Instalar skill (com referências e template)
SKILL_TARGET="$SKILLS_DIR/ux-design-crew"

if [ -d "$SKILL_TARGET" ]; then
  echo "Skill ux-design-crew já existe. Fazendo backup..."
  mv "$SKILL_TARGET" "${SKILL_TARGET}.backup.$(date +%Y%m%d%H%M%S)"
fi

echo "Instalando skill ux-design-crew..."
cp -r "$SCRIPT_DIR/skills/ux-design-crew" "$SKILL_TARGET"

# 4. Instalar agentes
AGENTS=(
  "ux-pesquisador"
  "ux-analista-heuristico"
  "ux-estrategista"
  "ux-designer-criativo"
  "ux-critico"
  "ux-compilador"
)

echo "Instalando agentes..."
for agent in "${AGENTS[@]}"; do
  AGENT_FILE="$AGENTS_DIR/$agent.md"
  if [ -f "$AGENT_FILE" ]; then
    echo "  Backup: $agent.md → $agent.md.backup"
    cp "$AGENT_FILE" "${AGENT_FILE}.backup"
  fi
  cp "$SCRIPT_DIR/agents/$agent.md" "$AGENT_FILE"
  echo "  Instalado: $agent"
done

# 5. Criar diretório de reports (fallback local)
REPORTS_DIR="$HOME/Desktop/ux-crew-reports"
if [ ! -d "$REPORTS_DIR" ]; then
  mkdir -p "$REPORTS_DIR"
  echo "Criado diretório de relatórios: $REPORTS_DIR"
fi

echo ""
echo "=== Instalação concluída ==="
echo ""
echo "Arquivos instalados:"
echo "  Skill:    $SKILL_TARGET/"
echo "  Agentes:  $AGENTS_DIR/ux-*.md"
echo "  Reports:  $REPORTS_DIR/"
echo ""
echo "Para usar, abra o Claude Code e digite:"
echo "  /ux-design-crew"
echo ""
echo "Ou envie uma tela/fluxo para análise e o skill será"
echo "ativado automaticamente quando detectar contexto de UX fintech."
echo ""
echo "Dependências opcionais:"
echo "  - Plugin Figma MCP (para análise direta de links Figma)"
echo "  - Plugin Superpowers (para orquestração avançada de agentes)"
echo ""
echo "Para publicar relatórios via GitHub Pages:"
echo "  gh repo create ux-design-crew-reports --public"
