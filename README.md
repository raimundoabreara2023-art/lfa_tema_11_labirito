# Tema 11: Robô no Labirinto (AFD)

Trabalho prático de Linguagens Formais e Autômatos, 2026.2
Prof. Dr. Leonardo Angelo · UNIPE

**Aluno:** Raimundo de Abreu Araújo (trabalho individual)

## Requisito

[Dart SDK](https://dart.dev/get-dart) 3.0 ou superior. Para conferir:

```text
dart --version
```

Não há pacotes externos e não é preciso ter o Flutter.

## Como rodar

Execute os comandos na pasta raiz do projeto (a que contém este arquivo).

Programa no terminal:

```text
dart src/bin/labirinto.dart
```

Todos os testes de uma vez:

```text
dart testes/rodar_testes.dart
```

Resultado esperado no final: `Total: 30 | Passaram: 30 | Falharam: 0`

## Como usar

Digite uma palavra e tecle Enter. O programa mostra a posição do robô a cada
passo, o caminho de estados percorrido e se a palavra foi aceita ou rejeitada.

| Entrada       | Significado                  |
|---------------|------------------------------|
| `N`           | sobe                         |
| `S`           | desce                        |
| `L`           | vai para a direita           |
| `O`           | vai para a esquerda          |
| linha vazia   | testa a palavra vazia        |
| `sair`        | encerra o programa           |

Exemplos: `LSSLLS` é aceita; `LL` é rejeitada.

## A linguagem

O robô começa em I (linha 0, coluna 0). A palavra é aceita se ele nunca sai da
grade, nunca entra em uma parede (`#`) e termina em F (linha 3, coluna 3).

```text
I . # .
. . # .
# . . .
. # . F
```

Maiúsculas e minúsculas são diferentes. Símbolos fora de {N, S, L, O},
inclusive espaços, levam ao estado de erro (`qErro`).

## Estrutura

```text
src/
  bin/labirinto.dart        ponto de entrada
  lib/domain/               o autômato (tabela em labirinto/afd_labirinto.dart)
  lib/application/          reconhecimento da palavra
  lib/presentation/console/ entrada e saída no terminal
testes/
  casos/                    palavras de teste (obrigatórias e próprias)
  rodar_testes.dart         roda todas as palavras
docs/
  relatorio.pdf             relatório
  diagrama.png              diagrama do autômato
```

Para acrescentar um teste, adicione uma linha `palavra;aceita` ou
`palavra;rejeita` em um dos arquivos de `testes/casos/`. Use `ε` para a palavra
vazia.
