# Árvore de Decisão — Componentes Andes X

Guia para escolher o componente correto por contexto. Quando revisar uma
proposta que usa um componente, verifique se a escolha está alinhada com
esta árvore. Se não estiver, questione com o trade-off explícito.

---

## Feedback e Comunicação

### Preciso comunicar algo ao usuário →

**É resultado de uma ação que o usuário acabou de fazer?**
- Sim, ação concluída com sucesso → **Snackbar** (auto-dismiss, 4-6s)
- Sim, ação falhou → **Message inline** (persistente, no contexto do erro)
- Sim, ação precisa de atenção → **Modal** (bloqueia interação, exige decisão)

**É uma informação contextual que o usuário precisa saber?**
- Importante mas não urgente → **Message** (inline, dismissível)
- Urgente, exige ação imediata → **Modal** (bloqueante)
- Informação complementar, "nice to know" → **Tooltip** (sob demanda)

**É uma notificação do sistema (não ação do usuário)?**
- Dentro do app, sessão ativa → **Snackbar** ou **Message**
- Fora do app → **Push notification** (não é Andes X, é nativo)

### Quando NÃO usar Modal
- Para confirmações triviais ("Dados salvos") → usar Snackbar
- Para erros de campo → usar Message inline no campo
- Para informações que não exigem decisão → usar Message ou Tooltip
- Regra: Modal = interrupção cara. Só usar quando a decisão é irreversível ou de alto impacto.

---

## Overlays e Superfícies

### Preciso mostrar conteúdo adicional sobre a tela atual →

**Quanto conteúdo?**

**Pouco (1-3 linhas, sem interação complexa):**
- Explicação de um termo/ícone → **Tooltip**
- Informação contextual com link → **Popover**
- Dica de primeiro uso → **Coach Mark**

**Médio (formulário curto, lista de opções, confirmação):**
- Ação secundária que não muda de contexto → **Bottom Sheet** (mobile)
- Confirmação de ação destrutiva → **Modal** (bloqueante)
- Seleção de opções → **Dropdown** ou **Bottom Sheet** dependendo da quantidade

**Muito (fluxo multi-step, conteúdo longo):**
- Fluxo que precisa de foco total → **Nova tela** (navegação)
- Conteúdo informativo longo → **Expandable Section** ou nova tela
- Nunca colocar fluxo multi-step dentro de Modal ou Bottom Sheet

### Bottom Sheet vs. Modal (mobile)

| Critério | Bottom Sheet | Modal |
|----------|-------------|-------|
| Dismiss por swipe | Sim | Não (exige ação explícita) |
| Conteúdo scrollável | Sim | Evitar |
| Bloqueia interação | Parcial (fundo escurecido) | Total |
| Ideal para | Ações opcionais, filtros, seleções | Confirmações críticas, alertas |
| Tom | Convite, exploração | Interrupção, decisão |

---

## Onboarding e Educação

### Preciso ensinar algo ao usuário →

**É a primeira vez que o usuário vê esta feature?**
- Sim, e é uma feature-chave → **Coach Mark** (highlight + tooltip no elemento)
- Sim, mas é feature secundária → **Tooltip** (aparece sob demanda)
- Não, mas o usuário está com dificuldade → **Helper text** inline

**É um fluxo de primeiro uso (onboarding)?**
- Tour guiado de features → **Coach Mark** sequencial (máx. 3-4 steps)
- Explicação de benefícios antes de pedir ação → **Onboarding screens** (carousel/stepper)
- Configuração inicial obrigatória → **Fluxo dedicado** com Progress Indicator

### Quando NÃO usar Coach Mark
- Para mais de 4 pontos de destaque (fadiga de tutorial)
- Se o elemento não está visível na viewport atual
- Se a feature é autoexplicativa
- Em visitas recorrentes (mostrar apenas na primeira vez)

---

## Formulários

### Que tipo de input usar →

**Texto livre:**
- Texto curto (nome, email) → **Textfield default**
- Senha → **Textfield password** (com toggle de visibilidade)
- Código (OTP, verificação) → **Textfield code** (cells separados)
- Valor monetário → **Amount Field** (com máscara e símbolo)

**Seleção de opção:**
- 2-4 opções exclusivas, todas visíveis → **Radio Button Group**
- 2-4 opções exclusivas, visual destacado → **Box Selector**
- 5+ opções → **Dropdown**
- 10+ opções com busca → **Dropdown com Searchbox**
- Opções não exclusivas → **Checkbox Group**
- Toggle liga/desliga → **Switch**
- Valor numérico em range → **Slider** ou **Input Stepper**

**Data e Hora:**
- Data específica → **Date Picker**
- Horário → **Time Picker**
- Range de datas → **Date Picker** com modo range

**Arquivo:**
- Upload de documento/foto → **File Uploader**

### Regras de validação visual
- Erro: borda vermelha + ícone de erro + texto de erro abaixo do campo
- Sucesso: borda verde + ícone check (apenas quando validação ativa é relevante, ex: CPF)
- Helper: texto cinza abaixo do campo (formato esperado, não instrução redundante)
- Nunca mostrar erro antes da primeira interação do usuário com o campo

---

## Navegação

### Como o usuário se move entre conteúdos →

**Navegação principal (troca de contexto/seção):**
- App mobile → **Navbar** (bottom navigation, máx. 5 itens)
- Web desktop → **Header** + **Sidebar**
- Dentro de uma seção, sub-categorias → **Tabs**

**Navegação secundária:**
- Hierarquia profunda (web) → **Breadcrumb**
- Lista de ações/opções contextuais → **Bottom Sheet** (mobile)
- Paginação de listas longas → **Pagination** (web) ou infinite scroll (mobile)

### Tabs vs. Segmented Control
| Critério | Tabs | Segmented Control |
|----------|------|-------------------|
| Conteúdo | Seções de conteúdo diferentes | Views do mesmo conteúdo |
| Exemplo | "Saldo / Cofrinhos / Investimentos" | "Dia / Semana / Mês" |
| Quantidade | 2-5 | 2-4 |
| Scrollável | Sim (mobile) | Não |

---

## Exibição de Informação

### Como mostrar dados →

**Listas:**
- Itens com ação (navegar, selecionar) → **List Row**
- Dados tabulares com múltiplas colunas (web) → **Table**
- Cards com conteúdo rico (imagem + texto + ação) → **Card**

**Indicadores:**
- Status de processo em andamento → **Progress Indicator** (linear ou circular)
- Posição em fluxo multi-step → **Progress Indicator segments**
- Posição em carousel → **View Indicator** (dots)
- Quantidade/notificação → **Badge**
- Categorização → **Tag**

**Valores monetários:**
- Sempre usar **Money Amount** component — garante formatação BR consistente (R$ X.XXX,XX)

### Skeleton vs. Spinner
- Tela com layout conhecido → **Skeleton** (mantém percepção de estrutura)
- Ação pontual sem layout previsível → **Spinner** com mensagem contextual
- Regra: Skeleton > Spinner em quase todos os casos mobile

---

## Estados Vazios e de Erro

### Empty State
- Sempre inclui: ilustração OU ícone + título + descrição + CTA
- O CTA deve resolver o vazio ("Criar primeiro Cofrinho", não "Entendi")
- Tom: encorajador, nunca culpabilizante
- Variantes Andes X: com ilustração (mais destaque) ou com ícone (mais compacto)

### Feedback Screen (tela cheia)
- **Positive**: ação concluída com sucesso → celebração + próximo passo
- **Negative**: erro grave ou bloqueio → explicação clara + como resolver
- **Caution**: atenção necessária → informar o que está em risco
- **Info**: informação importante → contexto + ação opcional

Usar Feedback Screen quando o resultado merece tela dedicada (ex: conta criada,
empréstimo aprovado, erro de KYC). Não usar para ações triviais — snackbar basta.
