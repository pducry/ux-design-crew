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

## 📥 Pré-requisitos

Antes de instalar, certifique-se de ter:

| Requisito | Como verificar | Como instalar |
|-----------|---------------|---------------|
| 🖥️ **Claude Code** | `claude --version` | [claude.ai/code](https://claude.ai/code) |
| 🔑 **Conta Anthropic** com acesso a Opus | Verificar no dashboard | [console.anthropic.com](https://console.anthropic.com) |
| 🐙 **Git** | `git --version` | `brew install git` (macOS) ou [git-scm.com](https://git-scm.com) |

### 🔌 Plugins Claude Code (instalar antes do primeiro uso)

```bash
# Obrigatório — orquestração de agentes
claude plugin add superpowers@claude-plugins-official

# Opcional — análise direta de links Figma
claude plugin add figma@claude-plugins-official
```

## 📥 Instalação

### 1️⃣ Clonar o repositório

```bash
git clone https://github.com/pducry/ux-design-crew.git
cd ux-design-crew
```

> 💡 **Usando GitHub Enterprise?** Se seu repo está num GitHub Enterprise (ex: `github.meli.com`), ajuste a URL:
> ```bash
> git clone https://github.meli.com/<org>/ux-design-crew.git
> ```

### 2️⃣ Rodar o instalador

```bash
chmod +x install.sh
./install.sh
```

O instalador copia os arquivos para:
- 🗂️ `~/.claude/skills/ux-design-crew/` — skill + referências + template
- 🤖 `~/.claude/agents/` — 6 definições de agentes
- 📁 `~/Desktop/ux-crew-reports/` — diretório de output local

> ⚠️ Se já existirem arquivos com o mesmo nome, o instalador cria **backups automáticos** (`.backup`) antes de sobrescrever.

### 3️⃣ Verificar instalação

Abra o Claude Code e teste:
```
/ux-design-crew
```

Se o skill for reconhecido, você verá a classificação de input. Pronto! ✅

## 🔐 Configuração de contas e autenticação

### 🐙 GitHub CLI (para publicar relatórios)

O sistema publica relatórios via GitHub Pages. Para isso, configure o `gh`:

```bash
# Instalar GitHub CLI (se não tem)
brew install gh          # macOS
# ou: sudo apt install gh  # Linux

# Autenticar
gh auth login
```

Durante o login, escolha:
- **GitHub.com** (conta pessoal) ou **GitHub Enterprise Server** (conta corporativa)
- **HTTPS** como protocolo
- **Login with a web browser** é o mais simples

#### 🏢 Conta corporativa / GitHub Enterprise

Se você usa GitHub Enterprise (ex: MercadoLibre):

```bash
# Autenticar no GitHub Enterprise
gh auth login --hostname github.meli.com

# Verificar contas autenticadas
gh auth status
```

#### 👥 Múltiplas contas GitHub

Se você tem conta pessoal E corporativa:

```bash
# Ver todas as contas logadas
gh auth status

# Trocar conta ativa
gh auth switch

# Autenticar conta adicional
gh auth login
```

> 💡 O `gh` suporta múltiplas contas simultaneamente. Use `gh auth switch` para alternar antes de publicar.

### 🎨 Figma MCP (para análise de links Figma)

Se instalou o plugin Figma, ele pedirá autenticação na primeira vez que você enviar um link do Figma. Siga as instruções no terminal — normalmente é um login via browser.

> ⚠️ **Figma é opcional.** Sem ele, você ainda pode analisar screenshots e descrições textuais normalmente.

## 🌐 Publicar relatórios online

### Setup inicial (uma vez)

```bash
# Criar repo de relatórios
gh repo create ux-design-crew-reports --public

# Se usa GitHub Enterprise:
gh repo create ux-design-crew-reports --public --hostname github.meli.com
```

Após isso, relatórios serão publicados automaticamente em:
`https://<seu-usuario>.github.io/ux-design-crew-reports/`

> 📁 **Sem GitHub?** Sem problema — relatórios são salvos localmente em `~/Desktop/ux-crew-reports/` e abertos no browser automaticamente.

### Publicar num repo existente

Se quiser usar um repo que já existe:

```bash
# Clonar o repo de destino
git clone https://github.com/<usuario>/ux-design-crew-reports.git ~/ux-design-crew-reports
```

O compilador detecta automaticamente e publica lá.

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

## 🐛 Troubleshooting

<details>
<summary><strong>❌ "/ux-design-crew" não é reconhecido</strong></summary>

1. Verifique se o instalador rodou sem erros
2. Confirme que `~/.claude/skills/ux-design-crew/SKILL.md` existe
3. Reinicie o Claude Code (feche e abra novamente)
4. Verifique se o plugin Superpowers está instalado: `claude plugin list`
</details>

<details>
<summary><strong>❌ Agentes não são despachados / timeout</strong></summary>

1. Verifique se os arquivos de agente existem em `~/.claude/agents/`:
   ```bash
   ls ~/.claude/agents/ux-*.md
   ```
2. Confirme que o modelo Opus está disponível na sua conta
3. Se usar Sonnet, edite o `model:` no frontmatter de cada agente
</details>

<details>
<summary><strong>❌ "gh: not logged in" ao publicar relatório</strong></summary>

```bash
gh auth login
# Escolha GitHub.com ou Enterprise conforme sua conta
```
</details>

<details>
<summary><strong>❌ Push falha / permissão negada</strong></summary>

1. Verifique a conta ativa: `gh auth status`
2. Se precisa trocar: `gh auth switch`
3. Verifique permissões do token: precisa de `repo` scope
4. Para re-autenticar: `gh auth refresh --scopes repo`
</details>

<details>
<summary><strong>❌ Figma MCP não funciona</strong></summary>

1. Verifique se o plugin está instalado: `claude plugin list`
2. Re-instale: `claude plugin add figma@claude-plugins-official`
3. Sem Figma? Use screenshots — cole a imagem direto no chat
</details>

<details>
<summary><strong>🔄 Atualizar para nova versão</strong></summary>

```bash
cd ux-design-crew
git pull origin main
./install.sh
```

O instalador faz backup dos arquivos antigos antes de sobrescrever.
</details>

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
