# Prompts prontos

## Aplicar no projeto

```text
Leia https://github.com/guilhermeforprojeto/design-para-sistema-web e siga o AGENTS.md. Aplique as 5 regras neste sistema.
```

## Só uma tela

```text
/design-sistema-web src/pages/clientes
```

## Só apontar, sem editar

```text
/design-sistema-web: não edite nada. Rode o verificador, olhe as telas e me diga o que quebra as 5 regras, por ordem de impacto.
```

## Criar tela nova já no padrão

```text
Crie a tela de [pedidos] seguindo https://github.com/guilhermeforprojeto/design-para-sistema-web: uma ação principal, o resto em "Mais ações" e numa barra que aparece ao selecionar, tokens do tokens.css, botões de até 3 palavras e transições de 200ms ease-out.
```

## No CI

```text
Adicione ao nosso CI um passo que roda ferramentas/verificar_design.py nas pastas de front-end e falha o PR com erro.
```
