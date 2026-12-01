# Design para sistema web

**5 regras para a IA deixar seu sistema web limpo: menos design, cores 60-30-10, espaçamento em múltiplos de 8, rótulos curtos e transições de 150–250ms. Com skill para Claude Code, tokens CSS prontos e um verificador que acha no código o que quebra as regras.**

🇧🇷 Português | [🇺🇸 English](README.en.md)

![Antes: seis botões coloridos e caixas em tudo. Depois: uma ação principal, o resto num menu e numa barra contextual](cover.png)

A IA monta tela de sistema do mesmo jeito: um botão colorido para cada ação, card dentro de card, um parágrafo explicando a tela, espaçamento no chute, "Clique aqui para importar seu arquivo CSV" e transição de 600ms em tudo. Funciona, mas cansa. Estas regras resolvem isso sem trocar a identidade do produto.

---

## Jeito mais fácil: mande o link para a IA

Abra o Claude Code (ou Cursor, Codex) no projeto e cole:

```text
Leia https://github.com/guilhermeforprojeto/design-para-sistema-web e siga o AGENTS.md. Aplique as 5 regras neste sistema.
```

## As 5 regras

| # | Regra | Em uma linha |
| --- | --- | --- |
| R1 | **Menos design** | Uma ação principal por tela; o resto em "Mais ações" ou numa barra que aparece ao selecionar itens. Sem bordas duplicadas, textão ou enfeite |
| R2 | **Cores 60-30-10** | 60% neutra no fundo, 30% secundária em cards e sidebar, 10% destaque só no botão principal e em estados ativos |
| R3 | **Espaçamento em 8** | 8, 16, 24, 32… em margens, paddings e gaps. Hierarquia por tamanho, peso e cor do texto, não por caixas |
| R4 | **Rótulos curtos** | Botões com 1 a 3 palavras, verbo primeiro: "Importar CSV", "Unir duplicados" |
| R5 | **Fluidez** | 150–250ms ease-out em abas, menus, modais e hover. Só opacity, transform e cor. Respeita reduced-motion |

Exemplos certo × errado de cada uma em [`REGRAS.md`](REGRAS.md).

## Antes e depois

| Antes | Depois |
| --- | --- |
| ![Tela com seis botões coloridos, faixa decorativa, texto longo e tabela com caixas](demo/antes.png) | ![Mesma tela com título, "Mais ações", "Importar CSV" e uma lista limpa](demo/depois.png) |
| 25 erros e 2 avisos no verificador | 0 erros, 0 avisos |

Abra [`demo/depois.html`](demo/depois.html) no navegador: o menu "Mais ações" abre e fecha com Esc, e a barra com "Unir duplicados", "Exportar" e "Excluir" aparece quando você marca clientes.

![Barra contextual com 2 selecionados](demo/depois-selecao.png)

## Verificador

Python 3, sem instalar nada:

```bash
python ferramentas/verificar_design.py src/
```

```
ERRO  [R3] demo/antes.html:11  padding: 13px não é múltiplo de 8 (use 8, 16, 24, 32…)
ERRO  [R5] demo/antes.html:13  transition: 600ms fora de 150–250ms
ERRO  [R5] demo/antes.html:13  transição em all: anime só opacity, transform e cor
ERRO  [R4] demo/antes.html:35  botão "Clique aqui para importar seu arquivo CSV": diga a ação, não "clique aqui"
aviso [R1] demo/antes.html:34  6 elementos com a classe de destaque "btn-primary" neste arquivo: deixe uma ação principal por tela ou bloco

1 arquivos · 25 erros · 2 avisos
```

Lê CSS, SCSS, HTML, JSX, TSX, Vue e Svelte, entende classes do Tailwind (`p-3`, `gap-5`, `p-[13px]`, `duration-300`, `animate-pulse`) e sai com código 1 quando há erro, então serve no CI. Use `--avisos` para só listar. Cores (R2) não dá para checar no código: tire um print e meça com o [`regra-60-30-10`](https://github.com/guilhermeforprojeto/regra-60-30-10).

O verificador é uma ajuda, não um juiz: pode haver falso positivo (um `padding: 12px` de propósito) e coisas que só se veem na tela.

## Tokens prontos

[`tokens/tokens.css`](tokens/tokens.css): espaçamento (`--esp-1` = 8px…), cores por papel (`--cor-principal`, `--cor-secundaria`, `--cor-destaque`), tipografia para hierarquia, alturas, raios e movimento (`--dur` = 200ms, `--curva` ease-out), com `prefers-reduced-motion`. Troque as cores pelas da sua marca e mantenha os nomes.

Com Tailwind: [`tokens/tailwind.md`](tokens/tailwind.md) (v3 e v4).

## Instalar a skill

```bash
npx skills add guilhermeforprojeto/design-para-sistema-web
```

Ou clone e rode `bash instalar.sh` (Windows: `powershell -ExecutionPolicy Bypass -File instalar.ps1`). Depois, no Claude Code: `/design-sistema-web` ou `/design-sistema-web src/pages/clientes`.

## O que tem aqui

| Arquivo | Para quê |
| --- | --- |
| [`AGENTS.md`](AGENTS.md) | O que a IA faz ao receber o link |
| [`REGRAS.md`](REGRAS.md) | As 5 regras com exemplos certo × errado |
| [`skills/design-sistema-web/SKILL.md`](skills/design-sistema-web/SKILL.md) | A skill |
| [`ferramentas/verificar_design.py`](ferramentas/verificar_design.py) | O verificador |
| [`tokens/`](tokens) | Tokens CSS e o mapeamento para Tailwind |
| [`demo/`](demo) | A tela antes e depois, com prints |
| [`prompts/`](prompts) | Prompts prontos em português e inglês |

## Relacionados

- [regra-60-30-10](https://github.com/guilhermeforprojeto/regra-60-30-10): medir as cores de um print e o contraste.
- [dashboard-sem-cara-de-ia](https://github.com/guilhermeforprojeto/dashboard-sem-cara-de-ia): os sinais que denunciam um dashboard feito por IA.
- [cantos-apple](https://github.com/guilhermeforprojeto/cantos-apple): cantos concêntricos e contínuos.
- [web-moderna-para-ia](https://github.com/guilhermeforprojeto/web-moderna-para-ia): padrões de HTML, CSS e JS modernos.

## Licença

[CC BY 4.0](LICENSE). Se te ajudou, deixa uma ⭐.
