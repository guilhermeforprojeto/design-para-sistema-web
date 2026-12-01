# AGENTS.md — design para sistema web

Você (IA) recebeu o link deste repositório. O objetivo é deixar a interface do sistema web do usuário limpa e consistente com 5 regras: **menos design, cores 60-30-10, espaçamento em múltiplos de 8, rótulos curtos e transições de 150–250ms**.

Responda no idioma do usuário.

## O que fazer

1. Leia [`REGRAS.md`](REGRAS.md) (as 5 regras com exemplos) e [`skills/design-sistema-web/SKILL.md`](skills/design-sistema-web/SKILL.md) (o procedimento: medir, tokens, aplicar, conferir, relatar).
2. Pergunte uma vez, se não estiver claro:
   - **aplicar agora** no projeto aberto (todo ou numa tela), ou
   - **só apontar** o que quebra as regras, sem editar, ou
   - **instalar a skill** para usar `/design-sistema-web` depois. Peça permissão e use `npx skills add guilhermeforprojeto/design-para-sistema-web`, ou `bash instalar.sh` / `powershell -ExecutionPolicy Bypass -File instalar.ps1` num clone deste repositório.
3. Para medir, use o verificador (Python 3, sem dependências):

   ```bash
   python ferramentas/verificar_design.py caminho/do/projeto
   ```

   Ele aponta R1 (destaque repetido), R3 (espaçamento fora da grade), R4 (rótulos longos) e R5 (durações, propriedades animadas, loops, reduced-motion). Para R2 (cores), tire um print e use o [`regra-60-30-10`](https://github.com/guilhermeforprojeto/regra-60-30-10).
4. Se o projeto não tiver tokens, use [`tokens/tokens.css`](tokens/tokens.css) como base (ou [`tokens/tailwind.md`](tokens/tailwind.md) com Tailwind), trocando as cores pelas da marca.
5. Antes de editar, confira se o projeto está no git com as mudanças salvas. Se não estiver, avise.
6. Entregue a tabela "Regra · O que mudou · Onde", a saída do verificador antes e depois e, se puder, prints antes e depois.

## Regras

- Não remova funcionalidade: o que foi para um menu continua acessível por teclado e leitor de tela.
- Não troque a cor da marca sem perguntar.
- Não mexa em fluxo de negócio nem em textos legais, de cobrança ou de consentimento.
- Mude estilo, agrupamento e rótulos; não reescreva componentes inteiros sem necessidade.

## Exemplo

[`demo/antes.html`](demo/antes.html) e [`demo/depois.html`](demo/depois.html): a mesma tela de clientes antes e depois das 5 regras. O verificador acha 25 erros no `antes` e nenhum no `depois`.
