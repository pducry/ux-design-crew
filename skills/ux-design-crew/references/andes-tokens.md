# Andes X — Design Tokens & Specs

Tokens extraídos do Figma: `01 Main library [Andes X]`
Fonte: https://www.figma.com/design/ksPpKcDXCSni1iK9azu7GX/

Carregue este arquivo quando precisar construir interfaces ou verificar specs de implementação.

---

## Breakpoints & Layout

### Breakpoints

| Nome | Largura | Contexto |
|------|---------|----------|
| Mobile small | 360px | Android compacto |
| Mobile | 412px | Android padrão |
| Tablet | 768px | iPad portrait / tablet |
| Desktop small | 1024px | Laptop / primeiro breakpoint com sidebar |
| Desktop | 1366px | Desktop padrão |
| Desktop large | 1440px | Desktop grande / largura do grid fixo |
| Desktop XL | 1920px | Tela grande |

### Grid

**Fluid Grid**: preenche 100% do container, colunas proporcionais
**Fixed Grid**: largura fixa de 1440px, centralizado

### Layout com Sidebar (≥1024px)

- Sidebar: `hug` width, border-right `#D0D4E6` 1px
- Sidebar header: padding `24px 32px 24px 24px`, gap `118px`
- Sidebar menu: padding `16px 24px`
- Main content: `fill` horizontal

### Layout sem Sidebar (<1024px)

- Navbar: full width, padding `24px 24px 24px 32px`, gap `24px`
- Navbar glass effect: `backdrop-filter: blur(16px)`, bg `rgba(255, 255, 255, 0.8)`

---

## Tipografia

### Font Family
- **Produto (interface)**: Inter
- **Marca (comunicação)**: MELI Próxima Nova A

### Text Styles (padrão de nomes: `[categoria]/[tamanho]/[variante]`)

| Style | Font | Weight | Size | Line Height | Letter Spacing |
|-------|------|--------|------|-------------|---------------|
| display/xsmall/narrow | Inter | 600 (Semibold) | 40px | 1.2em (48px) | -2.5% |
| body/medium/emphasis | Inter | 600 (Semibold) | 14px | 1.286em (~18px) | — |
| body/small/default | Inter | 400 (Regular) | 12px | 1.333em (16px) | — |

### Categorias tipográficas

Três categorias principais, cada uma com escalas de tamanho e variantes:

**Display** — títulos grandes, hero, números destacados
- Variantes: narrow, default
- Sizes: xsmall (40px) → escalas maiores

**Heading** — títulos de seção, cards, modais
- Variantes: default, emphasis
- Sizes: a confirmar no Figma

**Body** — texto corrido, labels, descrições
- Variantes: default, emphasis
- Sizes: small (12px), medium (14px), large (16px)

### Escala tipográfica completa (font sizes)
10 · 11 · 12 · 13 · 14 · 16 · 18 · 20 · 24 · 28 · 32 · 40 · 48 · 56

### Pesos disponíveis
300 (Light) · 400 (Regular) · 500 (Medium) · 600 (Semibold) · 700 (Bold)

---

## Cores

### Cores de Marca (Brand)
| Token | Hex | Uso |
|-------|-----|-----|
| Amarelo MP | #FFE600 | Cor principal da marca |
| Cyan | #00BCFF | Cor secundária, contraste vibrante |
| Azul institucional | #0A0080 | Apoio |
| Gris Oscuro | #333333 | Texto sobre amarelo/branco |
| Gris Claro | #ACB1C3 | Elementos secundários |

### Cores de Produto (Semantic Tokens)

**Accent (Andes X)**
| Token | Hex | Uso |
|-------|-----|-----|
| Accent UI | #009EE3 | Azul principal no produto |
| Accent secundário | #00BCFF | Links, highlights secundários |
| Accent fill (Loud idle) | #434CE4 | Background de botões/CTAs primários |
| Accent fill (Loud hover) | #353AC5 | Hover de CTAs primários |
| Accent fill (Loud active) | #272C96 | Active/pressed de CTAs primários |
| Accent fill (Quiet idle) | #1B2755 | Background de botões secundários |
| Accent fill (Quiet hover) | #293979 | Hover de botões secundários |
| Accent fill (Quiet active) | #384C9D | Active de botões secundários |
| Accent fill (Mute idle) | transparent | Background de botões terciários |
| Accent fill (Mute hover) | #1B2755 | Hover de botões terciários |
| Accent fill (Mute active) | #293979 | Active de botões terciários |
| Disabled fill | #282A43 | Background de elementos desabilitados |

**Feedback**
| Token | Hex | Uso |
|-------|-----|-----|
| Positive | #00A650 | Sucesso, confirmação |
| Positive alt | #008744 | Variante de sucesso |
| Error/Negative | — | Consultar Figma: Semantic values > Color |
| Warning/Caution | — | Consultar Figma: Semantic values > Color |

**Neutros (Gray scale)**
| Token | Valor estimado | Uso |
|-------|---------------|-----|
| Gray 40 | ~#F4F5F9 | Backgrounds de seção |
| Gray 70 | — | Dividers leves |
| Gray 100 | — | Borders |
| Gray 150 | — | Placeholder text |
| Gray 250 | — | Icons desabilitados |
| Gray 450 | — | Text secundário |
| Gray 550 | — | Text terciário |
| Gray 800 | — | Text primário alternativo |
| Gray 900 | — | Text primário |

**Background & Surface**
| Token | Hex | Uso |
|-------|-----|-----|
| Background | #FFFFFF | Fundo principal |
| Surface | #F4F5F9 | Cards, seções elevadas |
| Sidebar border | #D0D4E6 | Divider de sidebar |

**Text**
| Token | Hex | Uso |
|-------|-----|-----|
| Text primário | #0D0D1B | Texto principal |
| Text primário alt | #09090C | Texto principal (variante) |
| Text on fill (accent) | #FFFFFF | Texto sobre botão accent |
| Text on fill inverse | rgba(255,255,255,0.4) | Texto sobre superfície escura (opacidade reduzida) |

### Naming convention dos tokens semânticos
```
color-[propriedade]-[role]-[variante]-[contexto]

Exemplos:
color-text-accent-loud-on-fill
color-icon-accent-loud-on-fill
color-text-accent-quiet-on-fill
color-icon-accent-quiet-on-fill
```

---

## Componentes — Specs Extraídas

### Button

| Propriedade | Large | Medium | Small |
|-------------|-------|--------|-------|
| Height | 48px | 40px* | 32px* |
| Border radius | 12px | 12px* | 8px* |
| Padding horizontal | 24px | 20px* | 16px* |
| Padding vertical | 2px | 2px* | 2px* |
| Gap (icon ↔ label) | 8px | 8px | 8px |
| Font style | body/medium/emphasis | body/small/emphasis* | body/xsmall/emphasis* |

*Valores marcados com asterisco (*) são estimativas baseadas na escala — confirmar no Figma.*

**Hierarquias:**
- **Loud**: fundo sólido accent (#434CE4), texto branco — ação principal
- **Quiet**: fundo accent-quiet (#1B2755), texto branco — ação secundária
- **Mute**: fundo transparente, texto accent — ação terciária

**Estados:** Idle → Hover → Active → Loading (determinate/indeterminate) → Disabled

**Full width**: variante que preenche 100% do container

### Navbar (glassmorphism)

```css
background: rgba(255, 255, 255, 0.8);
backdrop-filter: blur(16px);
padding: 24px 24px 24px 32px;
gap: 24px;
```

---

## Sombras (Shadows)

Dados parciais extraídos:
```css
/* glass/default */
backdrop-filter: blur(16px);

/* Sombra genérica (observada em Logo component) */
box-shadow: 0px 1.29px 0.65px 0px rgba(0, 0, 0, 0.08);
```

Para sombras completas, consultar: Figma > Semantic values > Shadow

---

## Spacing

O Andes X usa tokens semânticos de spacing para padding e gap. Seções observadas no Figma:

- **Spacing** — "Establecen el espaciado interno (padding) y entre elementos (gap)"
- **Size** — "Valores que definen las alturas y anchos de los componentes"

### Valores de spacing observados em componentes:
| Contexto | Valor |
|----------|-------|
| Button padding H | 24px (large), 20px* (medium), 16px* (small) |
| Button icon↔label gap | 8px |
| Sidebar header padding | 24px 32px 24px 24px |
| Sidebar menu padding | 16px 24px |
| Navbar padding | 24px 24px 24px 32px |
| Navbar gap | 24px |
| Layout gap (sections) | 32px, 64px, 80px |
| Content padding | 48px 56px 80px |

### Escala de spacing provável (baseada em observações):
4 · 8 · 12 · 16 · 20 · 24 · 32 · 40 · 48 · 56 · 64 · 80

---

## Border

Seção no Figma: "Definen la curvatura de los bordes en los componentes"

### Valores observados:
| Componente | Border Radius |
|------------|--------------|
| Button (large) | 12px |
| Card / Cover | 48px |
| Section container | 20px |
| Sidebar border | 0px 1px 0px 0px (right only) |

---

## Como usar este arquivo

1. **Para construir interfaces**: use os tokens documentados para cores, tipografia e spacing
2. **Para gaps nas specs**: consulte o Figma diretamente nos nodes indicados
3. **Para componentes específicos**: busque a página do componente no Figma (cada um tem sua própria canvas)

### Páginas do Figma para consulta rápida:

| Dado necessário | Página no Figma | Node ID |
|-----------------|----------------|---------|
| Cores core | Core values (Color, Font, Dimensions) | 95785:8280 |
| Tokens semânticos | Semantic values (Border, Color, Shadow, Size, Spacing, Text) | 95785:12729 |
| Layout & Grid | Layout & grid | 42021:3564 |
| Tokens visuais | Tokens | 143019:818 |
| Button specs | Button | 3676:55533 |
| Card specs | Card | 11963:7010 |
| Textfield specs | Textfield | 14606:47913 |
| Modal specs | Modal | 20764:3826 |
| Bottom sheet | Bottom sheet | 9909:58 |
| Feedback screen | Feedback screen | 21200:193297 |
| Empty states | Empty states | 21308:21450 |
| Coach mark | Coach mark | 20658:478 |
