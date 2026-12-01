---
name: design-sistema-web
description: Limpa a interface de um sistema web (painel, SaaS, dashboard, CRUD) com 5 regras objetivas. Uma ação principal por tela e o resto em menus ou barra contextual, cores 60-30-10, espaçamento em múltiplos de 8px, botões com até 3 palavras e transições de 150–250ms ease-out. Use quando pedirem /design-sistema-web, "a tela está poluída", "muitos botões", "deixa a interface limpa", "padroniza o espaçamento", "melhora o design do sistema" ou ao criar telas novas de um sistema.
---

# /design-sistema-web

Faz parte de https://github.com/guilhermeforprojeto/design-para-sistema-web (regras completas, com exemplos certo × errado, no `REGRAS.md` de lá).

## As 5 regras

1. **Menos design.** Uma ação principal por tela ou bloco (só ela com a cor de destaque). Ações secundárias num menu "Mais ações" ou numa barra contextual que aparece ao selecionar itens. Ações de linha no hover/foco ou num menu ⋯. Sem card com borda dentro de card com borda, sem texto de ajuda com mais de 2 linhas (vira link ou tooltip), sem enfeite.
2. **Cores 60-30-10.** 60% neutra (fundo), 30% secundária (cards, sidebar, divisórias sutis), 10% destaque só no botão principal e em estados ativos. Cor de erro só onde há erro. Texto com contraste ≥ 4.5:1.
3. **Espaçamento e hierarquia.** Margin, padding e gap em 8, 16, 24, 32, 40, 48, 64 (4px só para ajuste fino dentro de componentes pequenos; bordas de 1–2px). Controles com 40px de altura. Hierarquia por tamanho, peso e cor do texto, não por caixas e bordas.
4. **Rótulos curtos.** Botões com 1 a 3 palavras, verbo primeiro ("Importar CSV", "Unir duplicados"). Destrutivo diz o que destrói ("Excluir cliente"). Nada de "Clique aqui".
5. **Fluidez.** Transições de 150–250ms ease-out em abas, menus, modais, barras, hover e foco. Só `opacity`, `transform` e cor. `prefers-reduced-motion` respeitado. Sem loop decorativo.

## Escopo

Sem argumento: as telas e componentes alterados no `git diff`. Com argumento: o caminho ou a tela (`/design-sistema-web src/pages/clientes`). "Tudo": o projeto, começando pelas telas mais usadas.

## Passos

1. **Medir.** Se houver Python, rode o verificador do repositório (`python verificar_design.py <pasta>`; baixe de `ferramentas/verificar_design.py` se não estiver no projeto, pedindo permissão). Se houver Playwright ou navegador, tire print das telas do escopo.
2. **Tokens.** Procure tokens existentes (variáveis CSS, tema do Tailwind, `theme.ts`). Se não houver, crie com nomes por papel (`--esp-2`, `--cor-destaque`, `--dur`), usando `tokens/tokens.css` do repositório como base. Valores soltos viram tokens.
3. **Aplicar na ordem R1 → R5.** Primeiro cortar e agrupar, depois cor, espaçamento, rótulos e movimento.
4. **Conferir.** Rode o verificador de novo, tire os prints de novo, teste teclado: Tab chega em tudo, Esc fecha menus e modais, foco visível.
5. **Relatar.**

| Regra | O que mudou | Onde |
| --- | --- | --- |

E a lista de ações que foram para menus ou para a barra contextual, para a pessoa saber onde ficaram.

## Não faça

- Não remova funcionalidade: ação movida para menu continua acessível pelo teclado e pelo leitor de tela.
- Não troque a cor da marca sem perguntar; ela normalmente vira o destaque.
- Não mude fluxo de negócio, textos legais, avisos de cobrança ou consentimento. Pergunte antes de encurtar qualquer texto que pareça obrigatório.
- Não reescreva componentes inteiros quando só o estilo precisa mudar.
