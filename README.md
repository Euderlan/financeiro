# Meu Gerenciador Financeiro

**Integrante** — Euderlan Freire da Silva Abreu

**Trilha** — Desenvolvimento Mobile

Projeto do Desafio 3 da trilha. É um programa de terminal escrito em Dart para registrar receitas e despesas, consultar movimentações e acompanhar o saldo. Os registros ficam em memória durante a execução e são descartados ao sair.

## Funcionalidades

| Opção | O que faz |
| --- | --- |
| `1` | Cadastra uma receita ou despesa com descrição, valor e categoria. O programa gera um identificador único. |
| `2` | Lista as movimentações com identificador, tipo, descrição, categoria e valor. |
| `3` | Filtra as movimentações por tipo ou categoria. |
| `4` | Remove uma movimentação pelo identificador. |
| `5` | Exibe o total de receitas, o total de despesas, o saldo e os gastos por categoria. |
| `0` | Encerra o programa. |

O menu lê as opções com `stdin.readLineSync()`. O programa aceita valores positivos e finitos, com ponto ou vírgula como separador decimal, e exige descrição e categoria preenchidas. A saída apresenta os valores em reais com duas casas decimais e permite saldo negativo. As operações simulam um segundo de carregamento com `Future.delayed`, `async` e `await`.

## Como executar

Com o SDK do Dart 3.11.3 ou uma versão 3.x posterior instalado, abra o terminal na pasta do projeto e execute os comandos abaixo.

```shell
dart pub get
dart run
```

## Uso de IA

Usei IA para para me guiar na organização do código, na elaboração dos testes e na revisão do README. Na adaptação para o meu projeto, escolhi estender o carregamento a todas as opções válidas e reunir os arquivos da interface de terminal em bin/. Fui entedendo a estrutura do codigo, quando devo usa e em qual parte posso simplificar para ficar um codigp mais limpo.

## Link do video

```shell
https://youtu.be/xuOMXoBTDgc
```