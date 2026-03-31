# UX Design Crew

Sistema multi-agente para Claude Code que analisa fluxos, telas e problemas de UX em fintechs, produzindo um relatorio completo com diagnostico, benchmarks, recomendacoes praticas, propostas visuais e hipoteses de experimentacao.

## O que faz

Dado um fluxo, tela ou problema de UX, o sistema:

1. **Classifica** o input (tipo, artefato, escopo)
2. **Despacha 6 agentes especializados** em 2 ondas paralelas
3. **Sintetiza** e detecta contradicoes entre agentes
4. **Aplica quality gate** com scorecard de 8 dimensoes
5. **Compila** um relatorio HTML publicavel com 10 secoes
6. **Persiste** benchmarks e historico para reuso futuro

## Agentes

| Agente | Papel |
|--------|-------|
| **ux-pesquisador** | Benchmarks competitivos e tendencias de mercado |
| **ux-analista-heuristico** | Avaliacao heuristica, acessibilidade, UX writing |
| **ux-estrategista** | Oportunidades de negocio, hipoteses A/B, priorizacao RICE |
| **ux-designer-criativo** | Propostas visuais em HTML/CSS com tokens Andes X |
| **ux-critico** | Quality gate com scorecard de 8 dimensoes |
| **ux-compilador** | Relatorio HTML publicavel via GitHub Pages |

## Instalacao

```bash
git clone <repo-url> ux-design-crew
cd ux-design-crew
chmod +x install.sh
./install.sh
```

O instalador copia os arquivos para:
- `~/.claude/skills/ux-design-crew/` (skill + referencias + template)
- `~/.claude/agents/` (6 agentes)
- `~/Desktop/ux-crew-reports/` (diretorio de output local)

## Uso

No Claude Code:

```
/ux-design-crew
```

Ou simplesmente envie uma tela, link do Figma ou descricao de problema de UX — o skill e ativado automaticamente.

### Exemplos de input

- Screenshot de tela de onboarding
- Link do Figma: `https://www.figma.com/design/...`
- "A taxa de conversao do cadastro de Pix esta em 23%"
- "Revisa o fluxo de abertura de conta"
- "Reescreve o copy dessa tela de empty state"

## Dependencias

### Obrigatorias
- **Claude Code** com modelo Opus
- **Plugin Superpowers** (`claude plugin add superpowers@claude-plugins-official`)

### Opcionais
- **Plugin Figma MCP** — para analise direta de links Figma
- **GitHub CLI (gh)** — para publicar relatorios via GitHub Pages

### Publicar relatorios online

```bash
gh repo create ux-design-crew-reports --public
```

Relatorios serao publicados automaticamente em:
`https://<seu-usuario>.github.io/ux-design-crew-reports/`

## Customizacao

### Adaptar para outro produto/design system

Os arquivos de referencia sao modulares. Para adaptar:

1. **`references/fintech-context.md`** — Contexto do produto, marca, publico
2. **`references/ux-writing-mp.md`** — Biblioteca de copy e tom de voz
3. **`references/andes-tokens.md`** — Tokens do design system
4. **`references/andes-decision-tree.md`** — Arvore de decisao de componentes
5. **`references/ab-testing.md`** — Framework de hipoteses A/B
6. **`references/fintech-onboarding-analyzer-kb.md`** — Heuristicas e criterios de avaliacao

Substitua o conteudo desses arquivos pelo do seu produto mantendo a mesma estrutura.

### Trocar modelo dos agentes

Cada agente tem `model: opus` no frontmatter. Troque para `sonnet` se quiser reducao de custo (com trade-off em qualidade).

## Estrutura do repo

```
ux-design-crew/
├── README.md
├── install.sh
├── skills/
│   └── ux-design-crew/
│       ├── SKILL.md                              # Orquestrador (7 fases)
│       ├── references/
│       │   ├── fintech-context.md                # Contexto do produto
│       │   ├── benchmark-cache.md                # Cache acumulativo
│       │   ├── analysis-history.md               # Historico de analises
│       │   ├── ux-writing-mp.md                  # Biblioteca de copy
│       │   ├── andes-decision-tree.md            # Arvore de decisao
│       │   ├── andes-tokens.md                   # Design tokens
│       │   ├── ab-testing.md                     # Framework A/B
│       │   └── fintech-onboarding-analyzer-kb.md # Heuristicas fintech
│       └── template/
│           └── report-template.html              # Template do relatorio
└── agents/
    ├── ux-pesquisador.md
    ├── ux-analista-heuristico.md
    ├── ux-estrategista.md
    ├── ux-designer-criativo.md
    ├── ux-critico.md
    └── ux-compilador.md
```

## Relatorio de output

O relatorio HTML gerado contem 10 secoes:

1. Diagnostico de Usabilidade
2. Diagnostico de Conteudo
3. Score por Tela
4. Benchmarks
5. Recomendacoes Praticas
6. Propostas Visuais (HTML/CSS interativo)
7. Hipoteses de Experimentacao
8. Mapa de Rastreabilidade (friccao → hipotese → proposta → RICE)
9. Scorecard de Qualidade
10. Notas do Critico

## Licenca

MIT
