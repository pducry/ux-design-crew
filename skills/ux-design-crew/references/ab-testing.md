# Gerador de Hipóteses A/B — Framework

Framework para gerar hipóteses testáveis a partir de decisões de design.
Use este arquivo como referência quando o modo HIPÓTESE A/B for ativado.

---

## Estrutura de uma Hipótese A/B

```
SE [mudança proposta]
ENTÃO [métrica principal] vai [direção esperada]
PORQUE [mecanismo psicológico / dado que sustenta]

Métrica primária: [KPI principal]
Métrica secundária: [KPI de guardrail — garantir que não piora outra coisa]
Segmento: [público-alvo do teste]
Duração mínima: [tempo para significância estatística]
```

---

## Catálogo de Variáveis Testáveis

### Copy / UX Writing

| Variável | Exemplo de teste | Mecanismo |
|----------|-----------------|-----------|
| Headline: benefício vs. tarefa | "Receba na hora" vs. "Cadastre sua chave Pix" | Motivação intrínseca > extrínseca |
| Copy personalizado vs. genérico | "Seus R$ 400 rendem R$ 4,60/mês" vs. "Rende até 115% do CDI" | Efeito de dotação + concretude |
| Urgência leve vs. neutro | "Ative hoje e ganhe cashback" vs. "Ative quando quiser" | Escassez temporal |
| Prova social vs. sem | "5 milhões já usam" vs. sem menção | Prova social |
| Tempo estimado vs. sem | "Leva 30 segundos" vs. sem menção | Redução de barreira percebida |

### Layout / Estrutura

| Variável | Exemplo de teste | Mecanismo |
|----------|-----------------|-----------|
| Banner fixo vs. checklist | Card individual vs. lista com progresso | Efeito Zeigarnik (tarefas incompletas) |
| Posição do CTA | Acima do fold vs. após scroll | Visibilidade vs. contexto informado |
| Quantidade de opções | 1 ação por vez vs. 3 ações visíveis | Paradoxo da escolha |
| Ilustração vs. sem | Empty state com ilustração vs. só texto | Processamento visual + emocional |
| Skeleton vs. spinner | Loading com skeleton vs. spinner + mensagem | Percepção de velocidade |

### Componente / Interação

| Variável | Exemplo de teste | Mecanismo |
|----------|-----------------|-----------|
| Coach mark vs. banner | Tooltip no elemento vs. card no topo | Contexto in-situ vs. visibilidade |
| Bottom sheet vs. nova tela | Ação inline vs. navegação | Fricção de contexto |
| Modal de confirmação vs. undo | "Tem certeza?" vs. "Desfeito" (snackbar) | Fricção preventiva vs. corretiva |
| Auto-dismiss vs. persistente | Snackbar 4s vs. message dismissível | Interrupção vs. permanência |

### Timing / Sequência

| Variável | Exemplo de teste | Mecanismo |
|----------|-----------------|-----------|
| Nudge no primeiro acesso vs. segundo | Banner imediato vs. após primeira sessão | Familiaridade antes de pedir ação |
| Frequência de nudge | 1x/sessão vs. toda sessão vs. progressivo | Fadiga de notificação |
| Ordem das ações pendentes | Pix primeiro vs. Cofrinho primeiro | Quick win (fácil primeiro) vs. valor (impacto primeiro) |
| Delay do coach mark | Imediato vs. após 3s na tela | Atenção orientada vs. exploração livre |

---

## Templates de Hipótese por Tipo

### Template: Mudança de Copy

```
HIPÓTESE: Trocar [copy atual] por [copy proposto] no [local]

SE substituirmos "[copy A]" por "[copy B]" no banner de [ação]
ENTÃO o CTR do banner vai aumentar em [X]%
PORQUE [copy B] comunica o benefício concreto/pessoal em vez de [problema do copy A]

Métrica primária: CTR do banner (cliques / impressões)
Métrica secundária: Taxa de conclusão da ação (garantir que cliques convertem)
Guardrail: Taxa de dismiss do banner (se subir muito, o copy está gerando clique curioso, não motivado)
Segmento: Novos usuários (< 30 dias)
Duração: 2 semanas ou 1.000 exposições por variante (o que vier primeiro)
```

### Template: Mudança de Componente

```
HIPÓTESE: Substituir [componente A] por [componente B] para [ação]

SE trocarmos o [banner fixo] por [checklist de progresso] na home
ENTÃO a taxa de ativação (≥3 ações completas) vai aumentar em [X]%
PORQUE o progresso visível ativa o efeito Zeigarnik e custo afundado

Métrica primária: Taxa de ativação (% de usuários que completam ≥3 ações em 7 dias)
Métrica secundária: Tempo até ativação (dias)
Guardrail: Satisfação (NPS/CSAT pós-onboarding) — garantir que não se sente coercivo
Segmento: Novos usuários, primeiro acesso
Duração: 4 semanas (efeito de ativação leva tempo para maturar)
```

### Template: Mudança de Timing/Sequência

```
HIPÓTESE: Mudar [quando/ordem] da [comunicação]

SE mostrarmos o nudge de Cofrinho apenas após o primeiro depósito (não antes)
ENTÃO a conversão de Cofrinho vai aumentar em [X]%
PORQUE o usuário com saldo positivo tem motivação concreta para aplicar

Métrica primária: Taxa de criação de Cofrinho (7 dias pós-nudge)
Métrica secundária: Valor médio aplicado no primeiro Cofrinho
Guardrail: Taxa de depósito (garantir que não caiu por não ter o nudge antes)
Segmento: Usuários que fizeram primeiro depósito nos últimos 7 dias
Duração: 3 semanas
```

---

## Mecanismos Psicológicos — Referência Rápida

| Mecanismo | Descrição | Quando usar |
|-----------|-----------|-------------|
| **Efeito Zeigarnik** | Tarefas incompletas ficam na mente | Checklist de progresso, "Faltam X passos" |
| **Custo afundado** | Investimento feito motiva a continuar | "Você já completou 3 de 5 passos" |
| **Efeito de dotação** | Valorizamos mais o que já "possuímos" | "Sua conta", "Seu Cofrinho" — linguagem de posse |
| **Aversão à perda** | Perder dói 2x mais que ganhar | "Você está perdendo R$ X/mês de rendimento" |
| **Prova social** | Seguimos o comportamento de outros | "5 milhões já cadastraram Pix" |
| **Ancoragem** | Primeira informação ancora expectativa | "Leva 30 segundos" antes do CTA |
| **Paradoxo da escolha** | Muitas opções = paralisia | 1 ação destacada por vez |
| **Reciprocidade** | Dar antes de pedir gera obrigação social | Mostrar valor/benefício antes de pedir dado |
| **Escassez** | Recursos limitados parecem mais valiosos | "Oferta por tempo limitado" (usar com ética) |
| **Enquadramento** | Mesma info, frames diferentes = decisões diferentes | "Rende 115% CDI" vs. "R$ 4,60/mês" |

---

## Checklist Pré-Teste

Antes de propor um A/B, verifique:

- [ ] A hipótese tem mecanismo causal claro (não é "vamos ver o que acontece")
- [ ] A métrica primária é diretamente afetada pela mudança
- [ ] Há métrica guardrail para detectar efeitos colaterais
- [ ] O segmento está definido (não testar com todos ao mesmo tempo)
- [ ] A mudança é isolada (apenas 1 variável por teste)
- [ ] Há volume suficiente para significância estatística
- [ ] O teste não compromete a experiência do grupo controle (ética)
- [ ] O resultado é acionável — se ganhar, implementamos; se perder, aprendemos o quê?
