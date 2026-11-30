# Arquitetura do AFD — Robô no Labirinto

## 1. Descrição do problema

O projeto implementa um Autômato Finito Determinístico (AFD) para
reconhecer sequências de comandos de movimento em um labirinto 4 × 4.

O robô inicia na posição I, correspondente à célula (0, 0), e deve
terminar na posição F, correspondente à célula (3, 3).

Uma palavra é aceita quando, após a leitura de todos os seus símbolos,
o robô termina em F sem ter saído da grade nem entrado em uma parede.

## 2. Representação do labirinto

As linhas são numeradas de 0 a 3, de cima para baixo.
As colunas são numeradas de 0 a 3, da esquerda para a direita.

```text
       Colunas
        0  1  2  3
Linha 0 I  .  #  .
Linha 1 .  .  #  .
Linha 2 #  .  .  .
Linha 3 .  #  .  F
```

Legenda:

- I: posição inicial;
- F: posição final;
- .: célula livre;
- #: parede.

Cada estado qRC representa a posição do robô na linha R e
coluna C.

O estado qErro representa uma situação inválida: movimento para
fora da grade, entrada em parede ou leitura de símbolo fora do alfabeto.

## 3. Alfabeto

O alfabeto do autômato é:

Σ = {N, S, L, O}

| Símbolo | Movimento |
|---|---|
| N | Sobe |
| S | Desce |
| L | Vai para a direita |
| O | Vai para a esquerda |

Os comandos são sensíveis a maiúsculas e minúsculas.
Caracteres diferentes dos quatro símbolos pertencentes a Σ são
considerados inválidos e levam ao estado qErro.

## 4. Definição formal — 5-tupla

O autômato é definido pela 5-tupla:

M = (Q, Σ, δ, q₀, F)

### Q — Conjunto de estados

Q = {
q00, q01, q03,
q10, q11, q13,
q21, q22, q23,
q30, q32, q33,
qErro
}

Os estados qRC representam as células livres do labirinto.
O estado qErro representa o poço.

### Σ — Alfabeto

Σ = {N, S, L, O}

### δ — Função de transição

A função δ determina o próximo estado a partir do estado atual
e do símbolo lido.

δ: Q × Σ → Q

A função está implementada em uma tabela de transições no arquivo
`src/lib/domain/labirinto/afd_labirinto.dart`.

Toda transição inválida leva a qErro.
O estado qErro possui transições para si mesmo em todos os símbolos,
permanecendo no poço após uma falha.

### q₀ — Estado inicial

q₀ = q00

O robô começa na posição (0, 0).

### F — Conjunto de estados finais

F = {q33}

O único estado final é q33, correspondente à posição (3, 3).

## 5. Tabela de transições

| Estado | N | S | L | O |
|---|---|---|---|---|
| q00 | qErro | q10 | q01 | qErro |
| q01 | qErro | q11 | qErro | q00 |
| q03 | qErro | q13 | qErro | qErro |
| q10 | q00 | qErro | q11 | qErro |
| q11 | q01 | q21 | qErro | q10 |
| q13 | q03 | q23 | qErro | qErro |
| q21 | q11 | qErro | q22 | qErro |
| q22 | qErro | q32 | q23 | q21 |
| q23 | q13 | q33 | qErro | q22 |
| q30 | qErro | qErro | qErro | qErro |
| q32 | q22 | qErro | q33 | qErro |
| q33 | q23 | qErro | qErro | q32 |
| qErro | qErro | qErro | qErro | qErro |

## 6. Critério de reconhecimento

A palavra é aceita se o estado alcançado após a leitura completa
for q33.

Caso contrário, a palavra é rejeitada.

O autômato não interrompe a leitura quando passa por q33.
O resultado depende do estado em que termina a palavra.

Por isso, uma palavra pode passar por q33 e depois ser rejeitada,
caso termine em outro estado ou entre no poço.

## 7. Organização do código

A implementação foi dividida em camadas:

- `domain/automato`: representa os conceitos gerais de AFD,
  alfabeto, estado e função de transição;
- `domain/labirinto`: define o AFD específico do labirinto e
  associa estados às posições da grade;
- `application`: executa o reconhecimento de uma palavra e
  registra os passos percorridos;
- `presentation/console`: apresenta a interação e o resultado
  no terminal.

Essa separação permite reutilizar a lógica do autômato em uma
futura interface visual, sem duplicar a função de reconhecimento.

## 8. Estado inalcançável

O estado q30 corresponde à célula (3, 0), que é livre no mapa,
mas não pode ser alcançada a partir de q00 devido às paredes
e à configuração dos caminhos.

Ele permanece definido em Q e possui transições explícitas,
mantendo a tabela completa.