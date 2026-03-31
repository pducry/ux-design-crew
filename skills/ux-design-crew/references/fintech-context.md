# Contexto Fintech — Mercado Pago

Referência consolidada para agentes do UX Design Crew. Cada seção indica qual agente deve consumir aquele bloco.

---

## Dados de Pesquisa de Usuários
**Agentes:** todos

Os dados abaixo são injetados pelo orquestrador via coleta manual estruturada (Fase 1.5). O designer cola dados de analytics, pesquisa de usuários e insights durante o dry run. Se nenhum dado for fornecido, os agentes trabalham com benchmarks e heurísticas.

> **[Este bloco é substituído pelo orquestrador com os dados estruturados fornecidos pelo designer na Fase 1.5]**

---

## Produto e Público-alvo
**Agentes:** todos

Produto financeiro mobile-first (Android + iOS + web responsivo) focado em democratização financeira.

**Público prioritário:**
- Pessoas em primeiros passos com produtos financeiros digitais
- Baixa familiaridade com jargão financeiro
- Desconfiança natural com apps que mexem com dinheiro
- Público diverso em literacia digital e financeira

**Objetivos recorrentes de produto:**
- Ativação de novos usuários
- Redução de pendings (ações pendentes)
- Conversão em features financeiras (Pix, Cofrinho, cartão, Open Finance)
- Onboarding eficiente (meta: <8 min para KYC completo)
- Integração cross-product no ecossistema Mercado Libre

---

## Identidade de Marca
**Agentes:** ux-analista-heuristico, ux-designer-criativo

**Essência:** "Everyday winning" — pequenas vitórias financeiras do dia a dia.

**Tom de voz:**
- Direto e acessível: frases curtas, benefício explícito
- Próximo: de igual para igual
- Empoderador: usuário como protagonista
- Sem jargões financeiros ou linguagem técnica

**Evitar:** linguagem bancária, superlativos sem fundamento, tom condescendente, mais de uma ideia por tela.

**Tipografia de marca:** MELI Proxima Nova A (Bold, Semibold, Medium).
**Tipografia de produto (UI):** Inter (300-700), escala 10-56.

**Cores:**
- Marca: #FFE600 (amarelo), #00BCFF (cyan)
- Produto UI: #009EE3 (accent), #0D0D1B (texto)
- Feedback: #00A650 (positivo)

---

## Benchmarks Fintech Brasil
**Agentes:** ux-pesquisador, ux-estrategista

| Fintech | Padrões-chave |
|---------|--------------|
| **Nubank** | One-question-per-screen, checklist de ativação, micro-animações, linguagem coloquial |
| **Inter** | Checklist pré-onboarding, progresso persistente, edição inline, super-app |
| **C6 Bank** | Personalização no onboarding, loading com conteúdo útil, múltiplos produtos |
| **PicPay** | Login social, gamificação, tutorial contextual, cashback como driver |

**Métricas de referência do mercado:**

| Métrica | Média | Top performers |
|---------|-------|---------------|
| Engajamento inicial | 70-80% | >85% |
| Conclusão onboarding | 40-60% | >70% |
| Ativação | 30-50% | >60% |
| Tempo KYC | 5-8 min ideal | >12 min = risco alto abandono |

---

## Heurísticas Fintech
**Agentes:** ux-analista-heuristico

Além das heurísticas clássicas de usabilidade, avaliar:

### 1. Confiança e Segurança Percebida
- O usuário entende que seu dinheiro está seguro?
- Há sinais de segurança nos momentos certos (cadeado, BACEN, criptografia)?
- Informações sensíveis (saldo, CPF) estão protegidas visualmente?
- Ações financeiras irreversíveis pedem confirmação proporcional?

### 2. Literacia Financeira
- A interface funciona para quem nunca usou produto financeiro digital?
- Termos financeiros são explicados ou substituídos por linguagem acessível?
- Valores monetários estão sempre concretos (R$ X) e nunca abstratos ("rende mais")?
- Consequências financeiras estão explícitas antes da ação?

### 3. Fricção Justificada vs. Desnecessária
- Fricção existe apenas onde segurança ou regulação exige?
- KYC e verificações usam progressive disclosure (pedir só o necessário, quando necessário)?
- Onboarding não pede dados antes de explicar o benefício?
- Etapas de segurança (biometria, 2FA) são contextualizadas ("para proteger seu dinheiro")?

### 4. Compliance e Regulatório
- Fluxos de KYC atendem requisitos BACEN?
- Coleta de dados respeita LGPD (consentimento, finalidade explícita)?
- Pix segue padrões do ecossistema BACEN (nomenclatura, prazos)?
- Termos e condições são acessíveis mas não bloqueiam o fluxo?

### 5. Momento Emocional e Dinheiro
- Copy adequado ao estado emocional do usuário naquele ponto?
- Momentos com dinheiro envolvido usam tom preciso, sem ambiguidade?
- Erros financeiros (falha em transferência, saldo insuficiente) são tratados com empatia?
- Sucesso financeiro é celebrado proporcionalmente?

**Tabela de referência — tom por momento:**

| Momento | Emoção do usuário | Tom correto |
|---------|-------------------|-------------|
| Primeiro acesso | Curiosidade + desconfiança | Acolhedor, benefício claro, sem pressão |
| Cadastro de dados | Hesitação | Empático, explica o porquê, sinal de segurança |
| Ação pendente | Neutro/desinteresse | Benefício concreto, tempo estimado, sem obrigação |
| Erro/falha | Frustração | Calmo, sem culpa, próximo passo claro |
| Sucesso | Satisfação | Celebratório proporcional, direção clara |
| Espera de aprovação | Ansiedade | Transparente, prazo realista |
| Dinheiro envolvido | Medo/atenção | Preciso, sem ambiguidade, valores explícitos |

---

## Checklist de Estados
**Agentes:** ux-analista-heuristico, ux-designer-criativo

Toda tela fintech deve contemplar:

- [ ] **Idle** — estado padrão
- [ ] **Loading** — skeleton (preferível) ou spinner contextual
- [ ] **Empty** — ilustração + texto positivo + CTA que resolve o vazio
- [ ] **Error** — mensagem específica + próximo passo, sem culpar o usuário
- [ ] **Success** — celebração proporcional + direção
- [ ] **Partial** — dados parcialmente carregados
- [ ] **Offline** — degradação graciosa (saldo cacheado, ações queued, feedback claro de reconexão)

---

## Contexto de Experimentação
**Agentes:** ux-estrategista

Variáveis mais impactantes para testar em fintech:

- **Copy:** benefício vs. tarefa, personalizado vs. genérico, prova social, tempo estimado
- **Layout:** banner fixo vs. checklist, posição do CTA, quantidade de opções
- **Timing:** nudge no 1o vs. 2o acesso, frequência, ordem de pendings
- **Componente:** coach mark vs. banner, bottom sheet vs. nova tela, modal vs. undo

Framework de hipótese: `SE [mudança] ENTÃO [métrica] vai [direção] PORQUE [mecanismo]`

---

## Design System: Andes X (Resumo)
**Agentes:** ux-designer-criativo, ux-analista-heuristico

**Princípio:** esgotar componentes Andes X antes de criar novos. Desvio exige justificativa.

**Componentes-chave para fintech:**
- **Money Amount** — formatação monetária consistente (R$ X.XXX,XX)
- **Amount Field** — input monetário com máscara
- **Feedback Screen** — positive/negative/caution/info para resultados de ações financeiras
- **Progress Indicator** — fluxos multi-step (onboarding, KYC)
- **Coach Mark** — educação contextual (máx. 3-4 steps)
- **Empty States** — com ilustração + CTA que resolve o vazio
- **Bottom Sheet** — ações secundárias mobile sem troca de contexto
- **Skeleton** — loading que mantém percepção de estrutura

**Acessibilidade mínima:**
- Contraste: texto ≥ 4.5:1, componentes ≥ 3:1 (atenção: texto sobre #FFE600)
- Touch targets: 44x44pt (iOS), 48x48dp (Android), CTAs críticos 56dp
- Cor nunca como único indicador, funcional com zoom 200%
