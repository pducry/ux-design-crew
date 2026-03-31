# 🎨 UX Design Crew

> 🤖 Sistema multi-agente para Claude Code que analisa fluxos, telas e problemas de UX em fintechs, produzindo um relatório completo com diagnóstico, benchmarks, recomendações práticas, propostas visuais e hipóteses de experimentação.

## ✨ O que faz

Dado um fluxo, tela ou problema de UX, o sistema:

1. 🔍 **Classifica** o input (tipo, artefato, escopo)
2. 🚀 **Despacha 6 agentes especializados** em 2 ondas paralelas
3. 🔗 **Sintetiza** e detecta contradições entre agentes
4. ✅ **Aplica quality gate** com scorecard de 8 dimensões
5. 📄 **Compila** um relatório HTML publicável com 10 seções
6. 💾 **Persiste** benchmarks e histórico para reuso futuro

## 🧠 Agentes

| Agente | Papel |
|--------|-------|
| 🔬 **ux-pesquisador** | Benchmarks competitivos e tendências de mercado |
| 📋 **ux-analista-heuristico** | Avaliação heurística, acessibilidade, UX writing |
| 📊 **ux-estrategista** | Oportunidades de negócio, hipóteses A/B, priorização RICE |
| 🎨 **ux-designer-criativo** | Propostas visuais em HTML/CSS com tokens Andes X |
| 🧐 **ux-critico** | Quality gate com scorecard de 8 dimensões |
| 📦 **ux-compilador** | Relatório HTML publicável via GitHub Pages |

## 📥 Instalação

```bash
git clone <repo-url> ux-design-crew
cd ux-design-crew
chmod +x install.sh
./install.sh
```

O instalador copia os arquivos para:
- 🗂️ `~/.claude/skills/ux-design-crew/` (skill + referências + template)
- 🤖 `~/.claude/agents/` (6 agentes)
- 📁 `~/Desktop/ux-crew-reports/` (diretório de output local)

## 🚀 Uso

No Claude Code:

```
/ux-design-crew
```

Ou simplesmente envie uma tela, link do Figma ou descrição de problema de UX — o skill é ativado automaticamente.

### 💡 Exemplos de input

- 📸 Screenshot de tela de onboarding
- 🔗 Link do Figma: `https://www.figma.com/design/...`
- 📉 "A taxa de conversão do cadastro de Pix está em 23%"
- 🔄 "Revisa o fluxo de abertura de conta"
- ✏️ "Reescreve o copy dessa tela de empty state"

## 📦 Dependências

### ⚠️ Obrigatórias
- **Claude Code** com modelo Opus
- **Plugin Superpowers** (`claude plugin add superpowers@claude-plugins-official`)

### 🔌 Opcionais
- **Plugin Figma MCP** — para análise direta de links Figma
- **GitHub CLI (gh)** — para publicar relatórios via GitHub Pages

### 🌐 Publicar relatórios online

```bash
gh repo create ux-design-crew-reports --public
```

Relatórios serão publicados automaticamente em:
`https://<seu-usuario>.github.io/ux-design-crew-reports/`

## 🔧 Customização

### 🏗️ Adaptar para outro produto/design system

Os arquivos de referência são modulares. Para adaptar:

| # | Arquivo | Conteúdo |
|---|---------|----------|
| 1 | `references/fintech-context.md` | 🏢 Contexto do produto, marca, público |
| 2 | `references/ux-writing-mp.md` | ✍️ Biblioteca de copy e tom de voz |
| 3 | `references/andes-tokens.md` | 🎨 Tokens do design system |
| 4 | `references/andes-decision-tree.md` | 🌳 Árvore de decisão de componentes |
| 5 | `references/ab-testing.md` | 🧪 Framework de hipóteses A/B |
| 6 | `references/fintech-onboarding-analyzer-kb.md` | 📐 Heurísticas e critérios de avaliação |

Substitua o conteúdo desses arquivos pelo do seu produto mantendo a mesma estrutura.

### ⚡ Trocar modelo dos agentes

Cada agente tem `model: opus` no frontmatter. Troque para `sonnet` se quiser redução de custo (com trade-off em qualidade).

## 🗂️ Estrutura do repo

```
ux-design-crew/
├── 📄 README.md
├── ⚙️ install.sh
├── 🧩 skills/
│   └── ux-design-crew/
│       ├── SKILL.md                              # 🎯 Orquestrador (7 fases)
│       ├── references/
│       │   ├── fintech-context.md                # 🏢 Contexto do produto
│       │   ├── benchmark-cache.md                # 💾 Cache acumulativo
│       │   ├── analysis-history.md               # 📜 Histórico de análises
│       │   ├── ux-writing-mp.md                  # ✍️ Biblioteca de copy
│       │   ├── andes-decision-tree.md            # 🌳 Árvore de decisão
│       │   ├── andes-tokens.md                   # 🎨 Design tokens
│       │   ├── ab-testing.md                     # 🧪 Framework A/B
│       │   └── fintech-onboarding-analyzer-kb.md # 📐 Heurísticas fintech
│       └── template/
│           └── report-template.html              # 📄 Template do relatório
└── 🤖 agents/
    ├── ux-pesquisador.md
    ├── ux-analista-heuristico.md
    ├── ux-estrategista.md
    ├── ux-designer-criativo.md
    ├── ux-critico.md
    └── ux-compilador.md
```

## 📊 Relatório de output

O relatório HTML gerado contém 10 seções:

| # | Seção | Descrição |
|---|-------|-----------|
| 1 | 🩺 Diagnóstico de Usabilidade | Avaliação heurística completa |
| 2 | ✍️ Diagnóstico de Conteúdo | Análise de UX writing e tom de voz |
| 3 | 📈 Score por Tela | Pontuação numérica por dimensão |
| 4 | 🏆 Benchmarks | Comparação com fintechs de referência |
| 5 | 🎯 Recomendações Práticas | Ações priorizadas por RICE |
| 6 | 🎨 Propostas Visuais | HTML/CSS interativo com tokens do DS |
| 7 | 🧪 Hipóteses de Experimentação | A/B tests com mecanismo causal |
| 8 | 🔗 Mapa de Rastreabilidade | Fricção → hipótese → proposta → RICE |
| 9 | ✅ Scorecard de Qualidade | Avaliação cruzada de 8 dimensões |
| 10 | 🧐 Notas do Crítico | Contradições, riscos, perspectivas |

## 📄 Licença

MIT
