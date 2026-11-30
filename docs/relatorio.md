# Robô no Labirinto: aplicação de um Autômato Finito Determinístico

**Linguagens Formais e Autômatos · Trabalho prático · Tema 11**\
Prof. Dr. Leonardo Angelo · Ciência da Computação · 2026.2 · UNIPE

**Integrantes:** Raimundo de Abreu Araújo

## 1. Introdução e descrição do problema

Este trabalho foi desenvolvido na disciplina de Linguagens Formais e Autômatos, a partir do Tema 11, Robô no Labirinto. O objetivo é aplicar o conceito de Autômato Finito Determinístico (AFD) no reconhecimento de sequências de comandos de movimento em um ambiente delimitado.

Um robô anda em uma grade 4 × 4 com paredes. Ele começa na célula **I**, na posição (0, 0), e precisa terminar na célula **F**, na posição (3, 3). Cada símbolo da palavra de entrada é um comando de movimento.

Uma palavra é **aceita** quando, lidos todos os seus símbolos, o robô nunca saiu da grade, nunca entrou em uma parede e está em F. Passar por F e sair de novo é permitido: o que vale é onde a palavra termina. Nos demais casos a palavra é **rejeitada**.

A implementação foi feita em Dart, com a função de transição definida explicitamente por uma tabela. O programa processa a palavra símbolo por símbolo, registra o caminho de estados percorrido e informa o resultado.

## 2. Mapa do labirinto e alfabeto

As linhas são numeradas de 0 a 3, de cima para baixo, e as colunas de 0 a 3, da esquerda para a direita.

|         | Coluna 0 | Coluna 1 | Coluna 2 | Coluna 3 |
|:-------:|:--------:|:--------:|:--------:|:--------:|
| Linha 0 |    I     |    .     |    #     |    .     |
| Linha 1 |    .     |    .     |    #     |    .     |
| Linha 2 |    #     |    .     |    .     |    .     |
| Linha 3 |    .     |    #     |    .     |    F     |

**Legenda:** `I` posição inicial; `F` posição final; `.` célula livre; `#` parede.

O alfabeto é Σ = {N, S, L, O}:

| Símbolo | Movimento        | Efeito na posição (linha, coluna) |
|:-------:|:-----------------|:----------------------------------|
|    N    | Norte: sobe      | (r, c) para (r − 1, c)            |
|    S    | Sul: desce       | (r, c) para (r + 1, c)            |
|    L    | Leste: direita   | (r, c) para (r, c + 1)            |
|    O    | Oeste: esquerda  | (r, c) para (r, c − 1)            |

Os comandos são reconhecidos exatamente como definidos. Qualquer outro símbolo, incluindo letras minúsculas e espaços, está fora de Σ e leva ao estado de erro.

## 3. Modelagem dos estados

O autômato não precisa lembrar o caminho já feito: para decidir o que acontece com o próximo comando, basta saber **onde o robô está** ou se **já houve um erro**. Como o número de células é finito, uma memória finita é suficiente.

Cada estado `qRC` significa: *todos os símbolos lidos até agora foram movimentos válidos e o robô está na linha R, coluna C*. O estado `qErro` significa que essa condição deixou de valer.

| Estado | Significado |
|:-----|:----------------------------------------------------------------------|
| q00 | Na posição inicial I (no começo da leitura ou após voltar a ela). |
| q01 | No bloco inicial, à direita de I. Há parede a leste. |
| q10 | No bloco inicial, abaixo de I. Há parede ao sul. |
| q11 | No canto do bloco inicial que dá acesso ao resto do labirinto, pelo sul. |
| q21 | No começo do corredor da linha 2, única ligação entre o início e a região de F. |
| q22 | Na entrada do bloco final. Dali se vai a (2, 3) ou a (3, 2). |
| q23 | Acima de F e na entrada do ramo da coluna 3. |
| q32 | À esquerda de F. |
| q33 | Na saída F. A palavra é aceita se terminar aqui. |
| q13 | No meio do ramo sem saída da coluna 3. |
| q03 | Na ponta do ramo sem saída. Só é possível descer. |
| q30 | Na célula (3, 0), livre mas isolada. Nenhuma palavra leva o autômato até ela. |
| qErro | Poço: o robô saiu da grade, bateu em parede ou foi lido um símbolo fora de Σ. Não há retorno. |

## 4. Definição formal do AFD

O labirinto é modelado pelo AFD M = (Q, Σ, δ, q₀, F), em que:

- **Q** = {q00, q01, q03, q10, q11, q13, q21, q22, q23, q30, q32, q33, qErro}, com 13 estados: 12 células livres e o poço;
- **Σ** = {N, S, L, O};
- **δ : Q × Σ → Q**, a função de transição, dada pela tabela da seção 5;
- **q₀** = q00;
- **F** = {q33}.

Para uma célula (r, c) e um símbolo s, seja (r', c') a célula vizinha na direção s. Então δ(qrc, s) = qr'c' se (r', c') está dentro da grade e não é parede; caso contrário, δ(qrc, s) = qErro. Além disso, δ(qErro, s) = qErro para todo s ∈ Σ.

A função é total: para todo estado e todo símbolo de Σ existe exatamente um próximo estado. A linguagem reconhecida é L(M) = { w ∈ Σ\* | δ\*(q00, w) = q33 }, em que δ\* é a extensão de δ para palavras. Símbolos que não pertencem a Σ são tratados pelo programa como erro e levam a qErro.

## 5. Tabela de transições

A seta indica o estado inicial e o asterisco, o estado final.

| δ | N | S | L | O |
|:--------|:------|:------|:------|:------|
| → q00 | qErro | q10 | q01 | qErro |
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
| \* q33 | q23 | qErro | qErro | q32 |
| qErro | qErro | qErro | qErro | qErro |

## 6. Diagrama

O diagrama mantém os estados na mesma posição das células do mapa. Para não cruzar a figura com setas até o poço, os símbolos que levam a `qErro` aparecem escritos dentro de cada estado.

![Diagrama do AFD do Robô no Labirinto](diagrama.png)

## 7. Expressão regular equivalente

**Notação:** `+` é a união, a justaposição é a concatenação, `*` é o fecho de Kleene e ε é a palavra vazia.

**Ideia da construção.** A expressão foi obtida por eliminação de estados. Todo movimento troca a paridade de r + c; por isso, do estado inicial (paridade par) até q33 (par), a leitura pode ser dividida em pares de símbolos. Os pontos de referência são q00, q11, q22 e q33. Os estados intermediários são eliminados, e cada trecho entre os pontos de referência vira uma subexpressão. O estado qErro não aparece, pois nenhuma palavra aceita passa por ele, e q30 também não, por ser inalcançável.

| Nome | Subexpressão | Trecho do autômato |
|:----|:-------------------------------|:------------------------------------------|
| a | LO + SN | sai de q00 e volta a q00 em dois passos |
| b | LS + SL | de q00 a q11 |
| d | NO + ON | de q11 a q00 |
| t | (N (NS)\* S)\* | idas ao ramo (q13, q03), saindo de q23 e voltando |
| β | NS + OL + SN + d a\* b | voltas a q11, sem avançar até q22 |
| P | a\* b β\* SL | de q00 até q22 |
| γ | L t O + SN + OL + ON β\* SL | voltas a q22, sem chegar a q33 |
| e | L t S + SL | de q22 a q33 |
| g | N t O + ON | de q33 a q22 |
| φ | N t S + OL + g γ\* e | voltas a q33 |

A expressão regular equivalente ao AFD é:

```text
R = P γ* e φ*
```

Substituindo P:

```text
R = a* b β* SL γ* e φ*
```

**Relação com o autômato.** A concatenação representa trechos percorridos em sequência; a união, caminhos alternativos; e o fecho de Kleene, os ciclos do diagrama, que podem ser repetidos qualquer número de vezes. Assim, L(R) = L(M).

**Exemplos.**

| Palavra | Decomposição |
|:-----------|:--------------------------------------------------------|
| LSSLLS | b = LS; SL; e = LS (com t = ε) |
| LSSLLSNS | b = LS; SL; e = LS; φ = NS (com t = ε) |
| LSSLLNNSSS | b = LS; SL; e = L t S, com t = NNSS |

A menor palavra aceita tem 6 símbolos, e há quatro delas: LSSLLS, LSSLSL, SLSLLS e SLSLSL.

## 8. Implementação em Dart

O código é dividido em camadas, com dependências em um só sentido: apresentação → aplicação → domínio.

| Pasta ou arquivo | Responsabilidade |
|:---------------------------------|:------------------------------------------|
| `src/lib/domain/automato/` | Estado, alfabeto, função de transição e AFD |
| `src/lib/domain/labirinto/` | A 5-tupla do tema, a tabela δ e a posição de cada estado |
| `src/lib/application/` | Reconhece uma palavra e registra os passos |
| `src/lib/presentation/console/` | Lê a entrada e mostra o resultado |
| `src/bin/labirinto.dart` | Ponto de entrada: monta as peças |

O autômato é explícito: a tabela δ está em `afd_labirinto.dart` como um mapa de estado e símbolo para o próximo estado. O reconhecimento lê a palavra símbolo por símbolo:

```dart
for (final codigo in palavra.runes) {
  final simbolo = String.fromCharCode(codigo);
  final destino = afd.proximoEstado(atual, simbolo);

  passos.add(Passo(origem: atual, simbolo: simbolo, destino: destino));
  atual = destino;
}
```

Ao final, a palavra é aceita se o estado atual pertence a F. Não são usadas expressões regulares nem funções prontas que resolvam o problema.

**Execução**, a partir da raiz do projeto, com o Dart SDK 3 instalado:

```text
dart src/bin/labirinto.dart
dart testes/rodar_testes.dart
```

Exemplo de saída para a palavra `LL`:

```text
Palavra: LL
  início : q00  posição (0, 0)
  leu 'L': q01  posição (0, 1)
  leu 'L': qErro (poço)
Caminho: q00 → q01 → qErro
Resultado: REJEITA - o autômato terminou no poço.
```

## 9. Testes e resultados

O script `testes/rodar_testes.dart` lê os arquivos de `testes/casos/` e mostra, para cada palavra, o resultado esperado, o obtido e se bateram. Na execução, **as 30 palavras passaram e nenhuma falhou**.

### 9.1 Palavras obrigatórias do tema

| Palavra | Esperado | Obtido | Estado de parada | Bateu |
|:------------|:-------|:-------|:------|:----|
| `LSSLLS` | aceita | aceita | q33 | sim |
| `SLSLSL` | aceita | aceita | q33 | sim |
| `LSSLLSNS` | aceita | aceita | q33 | sim |
| `LL` | rejeita | rejeita | qErro | sim |
| `LSSLLSN` | rejeita | rejeita | q23 | sim |
| `O` | rejeita | rejeita | qErro | sim |
| `ε` | rejeita | rejeita | q00 | sim |
| `SSLL` | rejeita | rejeita | qErro | sim |

### 9.2 Palavras do grupo (10 aceitas e 12 rejeitadas)

| Palavra | Esperado | Obtido | Estado de parada | Bateu | Borda testada |
|:------------|:-------|:-------|:------|:----|:------------------|
| `LSSLSL` | aceita | aceita | q33 | sim | menor palavra aceita (6) |
| `SLSLLS` | aceita | aceita | q33 | sim | menor palavra aceita (6) |
| `LSSLLSOL` | aceita | aceita | q33 | sim | sai de F e volta |
| `LOLSSLLS` | aceita | aceita | q33 | sim | volta ao início |
| `SNSLSLSL` | aceita | aceita | q33 | sim | volta ao início |
| `LSNSSLLS` | aceita | aceita | q33 | sim | desvio e retorno |
| `LSSLOLLS` | aceita | aceita | q33 | sim | recuo no corredor |
| `SLSLSLONLS` | aceita | aceita | q33 | sim | contorna o bloco final |
| `LSSLLNNSSS` | aceita | aceita | q33 | sim | passa por (0,3) |
| `SLNOSLSLLS` | aceita | aceita | q33 | sim | ciclo no bloco inicial |
| `LSSLL` | rejeita | rejeita | q23 | sim | um símbolo a menos |
| `SLSLS` | rejeita | rejeita | q32 | sim | um símbolo a menos |
| `LSSLLSS` | rejeita | rejeita | qErro | sim | um a mais: sai por baixo |
| `LSSLLSL` | rejeita | rejeita | qErro | sim | um a mais: sai à direita |
| `N` | rejeita | rejeita | qErro | sim | sai da grade |
| `LSSLLNNN` | rejeita | rejeita | qErro | sim | sai da grade em (0,3) |
| `LSL` | rejeita | rejeita | qErro | sim | parede (1,2) |
| `SLSLSO` | rejeita | rejeita | qErro | sim | parede (3,1) |
| `NLSSLLS` | rejeita | rejeita | qErro | sim | não há volta do poço |
| `lsslls` | rejeita | rejeita | qErro | sim | minúsculas, fora de Σ |
| `LSSLLSX` | rejeita | rejeita | qErro | sim | X fora de Σ |
| `LSS LLS` | rejeita | rejeita | qErro | sim | espaço, fora de Σ |

A palavra vazia, uma das bordas exigidas, está entre as obrigatórias: o autômato permanece em q00 e a rejeita.

## 10. Limitações e decisões do projeto

**Decisões**

- Um estado por célula livre e um único poço para todos os tipos de erro.
- `q30` foi mantido em Q para a tabela corresponder ao mapa. Como é inalcançável, pode ser removido sem mudar a linguagem; ele é equivalente a `qErro`, e o AFD mínimo tem 12 estados.
- Depois de um erro, a leitura continua em `qErro`, para o caminho mostrar a palavra inteira.
- A entrada não é corrigida: minúsculas e espaços não são convertidos nem removidos.
- A palavra vazia é testada com Enter em uma linha vazia no console e com `ε` nos arquivos de teste.
- Console em Dart puro, sem pacotes externos.

**Limitações**

- O mapa é fixo no código; não é lido de um arquivo.
- O programa não procura o menor caminho até F.
- O resultado não diferencia, na mensagem, parede, saída da grade e símbolo inválido.
- No console, a palavra `sair` encerra o programa e não é avaliada.
- A versão entregue usa apenas o terminal.

## 11. Conclusão

O Robô no Labirinto mostra que um problema de movimentação em um ambiente finito pode ser resolvido por um AFD: cada estado guarda a única informação necessária, a posição do robô, e a função de transição representa o mapa. A tabela explícita permitiu relacionar diretamente o labirinto, a definição formal, o diagrama, a expressão regular e o código. As palavras obrigatórias e as do grupo produziram os resultados esperados, e a divisão em camadas permite reaproveitar o mesmo autômato em uma futura interface gráfica.
