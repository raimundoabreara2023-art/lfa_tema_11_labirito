import '../automato/estado.dart';
import 'afd_labirinto.dart';

/// Uma célula da grade 4 x 4.
class Posicao {
  final int linha;
  final int coluna;

  const Posicao(this.linha, this.coluna);

  @override
  String toString() => '($linha, $coluna)';
}

/// Onde o robô está em cada estado. O poço não tem posição.
const posicoes = <Estado, Posicao>{
  q00: Posicao(0, 0),
  q01: Posicao(0, 1),
  q03: Posicao(0, 3),
  q10: Posicao(1, 0),
  q11: Posicao(1, 1),
  q13: Posicao(1, 3),
  q21: Posicao(2, 1),
  q22: Posicao(2, 2),
  q23: Posicao(2, 3),
  q30: Posicao(3, 0),
  q32: Posicao(3, 2),
  q33: Posicao(3, 3),
};
