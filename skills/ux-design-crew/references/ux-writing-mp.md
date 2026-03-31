# Biblioteca de UX Writing — Mercado Pago

Exemplos de copy por tipo de tela, alinhados ao tom de voz MP:
direto, acessível, empoderador, sem jargão.

---

## Princípios de Copy MP

1. **Benefício primeiro, tarefa depois** — "Receba na hora" > "Cadastre sua chave Pix"
2. **Concreto > abstrato** — "Seus R$ 400 rendem R$ 4,60/mês" > "Seu dinheiro rende mais"
3. **Curto > longo** — Se dá pra dizer em 5 palavras, não use 12
4. **Ativo > passivo** — "Crie seu Cofrinho" > "Seu Cofrinho pode ser criado"
5. **Empoderador > imperativo** — "Você decide" > "Você deve"
6. **Uma ideia por tela** — Se tem dois parágrafos, provavelmente são duas telas

---

## Banners / Nudges (Home)

### Estrutura
```
[Headline: benefício em ≤6 palavras]
[Body: como + contexto em ≤15 palavras]
[CTA: verbo + objeto]
```

### Exemplos aprovados

| Ação | Headline | Body | CTA |
|------|----------|------|-----|
| Cadastrar Pix | Receba dinheiro na hora | Cadastre sua chave Pix — leva menos de 1 minuto | Cadastrar |
| Criar Cofrinho | Faça seu dinheiro render | Seus R$ [saldo] podem render [valor]/mês a [taxa] do CDI | Criar Cofrinho |
| Boletos | Nunca mais perca um vencimento | Cadastre seus boletos e receba lembretes automáticos | Ativar |
| Open Finance | Veja todo seu dinheiro aqui | Conecte seus outros bancos — protegido pelo Banco Central | Conectar |
| Primeiro depósito | Comece a usar sua conta | Deposite via Pix ou boleto e aproveite 100% do CDI | Depositar |
| Cartão de crédito | Desbloqueie seu cartão | Ative e comece a usar — sem anuidade | Ativar cartão |

### Anti-padrões de copy em banners
- "Comece a explorar sua conta" — vago, sem benefício concreto
- "O dinheiro rende até 115% do CDI" — "até" é hedge, gera desconfiança
- "Primeiro, cadastre uma chave Pix para receber e depositar dinheiro" — longo, imperativo, dois benefícios competindo

---

## Empty States

### Estrutura
```
[Ilustração ou ícone contextual]
[Título: o que poderia estar aqui — tom positivo]
[Descrição: como resolver o vazio — 1-2 linhas]
[CTA: ação que preenche o estado]
```

### Exemplos

**Saldo zerado:**
> Sua conta está pronta para receber
> Deposite via Pix, boleto ou transferência e comece a aproveitar.
> [Depositar agora]

**Sem Cofrinhos:**
> Guarde dinheiro com rendimento
> Crie seu primeiro Cofrinho e veja seu dinheiro render todo dia.
> [Criar Cofrinho]

**Sem transações:**
> Quando você movimentar sua conta, o extrato aparece aqui.
> [Fazer meu primeiro Pix]

**Sem cartão:**
> Seu cartão de crédito sem anuidade está esperando
> Peça o seu e comece a usar na hora com o cartão virtual.
> [Pedir cartão]

**Sem boletos cadastrados:**
> Organize seus boletos num lugar só
> Cadastre e receba lembretes antes do vencimento.
> [Cadastrar boleto]

### Anti-padrões de empty state
- "Nenhum dado encontrado" — técnico, frio
- "Você não tem nenhum Cofrinho" — foco na ausência, não na oportunidade
- Empty state sem CTA — beco sem saída
- Ilustração genérica sem relação com o contexto

---

## Mensagens de Erro

### Estrutura
```
[O que aconteceu — 1 frase]
[Como resolver — 1 frase com ação clara]
```

### Exemplos por contexto

**Erros de formulário:**

| Situação | Copy |
|----------|------|
| CPF inválido | CPF inválido. Verifique os números e tente de novo. |
| Campo obrigatório | Esse campo é obrigatório. |
| Email já cadastrado | Esse e-mail já está em uso. Tente fazer login ou use outro e-mail. |
| Senha fraca | Sua senha precisa ter pelo menos 8 caracteres com letras e números. |
| Valor acima do limite | O valor máximo para esta operação é R$ [valor]. |
| Saldo insuficiente | Saldo insuficiente. Deposite ou use outro meio de pagamento. |

**Erros de sistema:**

| Situação | Copy |
|----------|------|
| Sem conexão | Sem internet. Verifique sua conexão e tente de novo. |
| Erro genérico | Algo deu errado do nosso lado. Tente de novo em alguns minutos. |
| Serviço fora | Estamos em manutenção. Suas informações estão salvas — tente mais tarde. |
| Sessão expirada | Sua sessão expirou. Faça login de novo para continuar. |
| Timeout | A operação demorou mais que o esperado. Tente de novo. |

### Regras de erro
- Nunca códigos técnicos (ERR_422, HTTP 500)
- Nunca culpar o usuário ("Você errou", "Você esqueceu")
- Sempre indicar próximo passo
- Tom: neutro-empático, nunca alarmista

---

## Mensagens de Sucesso

### Estrutura
```
[Confirmação — o que foi feito]
[Próximo passo — o que fazer agora]
```

### Exemplos

| Ação concluída | Copy |
|----------------|------|
| Cofrinho criado | Cofrinho criado! Seu dinheiro já está rendendo. → [Ver Cofrinho] |
| Pix enviado | Pix de R$ [valor] enviado para [nome]. → [Ver comprovante] |
| Chave Pix cadastrada | Chave Pix cadastrada! Agora você pode receber transferências na hora. → [Compartilhar chave] |
| Cartão ativado | Cartão ativado! Seu cartão virtual já está pronto para usar. → [Ver cartão] |
| Boleto cadastrado | Boleto cadastrado. Vamos te avisar antes do vencimento. → [Ver boletos] |
| Conta conectada (Open Finance) | Banco conectado! Seus dados serão atualizados automaticamente. → [Ver visão geral] |

---

## CTAs por Contexto

### Hierarquia de CTAs
- **Primário** (Button loud): ação principal da tela — 1 por tela
- **Secundário** (Button quiet): ação alternativa — menos destaque
- **Terciário** (Textlink): ação de escape ou informação adicional

### Verbos por contexto

| Contexto | CTA recomendado | Evitar |
|----------|----------------|--------|
| Início de fluxo | Começar · Criar conta | Prosseguir · Continuar |
| Avançar etapa | Continuar | Próximo · OK · Avançar |
| Enviar formulário | Enviar · Confirmar | OK · Submeter |
| Cadastro de feature | Ativar · Cadastrar · Criar | Registrar · Habilitar |
| Ação financeira | Depositar · Transferir · Pagar | Efetuar · Realizar |
| Retorno de erro | Tentar de novo | Retry · Reenviar |
| Conclusão | Ver [objeto] · Explorar | Concluir · Fechar · OK |
| Dismissal | Agora não · Fazer depois | Cancelar (ambíguo) |

### Anti-padrões de CTA
- "OK" — sem contexto da ação
- "Sim" / "Não" — sem contexto da consequência
- "Prosseguir" — formal, bancário
- Dois CTAs primários na mesma tela
- CTA abaixo do fold sem indicação de scroll

---

## Textos de Loading

### Regra: contextualizar a espera

| Duração | Abordagem |
|---------|-----------|
| < 2s | Skeleton ou spinner sem texto |
| 2-5s | Spinner + mensagem contextual ("Verificando seu CPF...") |
| 5-15s | Mensagens rotativas ("Consultando seus dados..." → "Quase pronto...") |
| > 15s | Tela de espera com benefício do produto + estimativa de tempo |

### Exemplos de mensagens rotativas
1. "Verificando suas informações..."
2. "Consultando junto ao Banco Central..."
3. "Preparando sua conta..."
4. "Quase pronto..."

Nunca usar apenas "Carregando..." ou "Aguarde" — são genéricos e frios.

---

## Tom por Momento Emocional

| Momento | Emoção do usuário | Tom do copy |
|---------|-------------------|-------------|
| Primeiro acesso | Curiosidade + desconfiança | Acolhedor, benefício claro, sem pressão |
| Cadastro de dados | Hesitação | Empático, explica o porquê, sinal de segurança |
| Ação pendente (nudge) | Neutro/desinteresse | Benefício concreto, tempo estimado, sem obrigação |
| Erro/falha | Frustração | Calmo, sem culpa, próximo passo claro |
| Sucesso | Satisfação | Celebratório (proporcionalmente), direção clara |
| Espera de aprovação | Ansiedade | Transparente, prazo realista, o que esperar |
| Dinheiro envolvido | Medo/atenção | Preciso, sem ambiguidade, valores explícitos |
