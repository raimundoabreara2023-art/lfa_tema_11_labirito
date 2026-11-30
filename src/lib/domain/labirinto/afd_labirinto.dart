import '../automato/afd.dart';
import '../automato/alfabeto.dart';
import '../automato/estado.dart';
import '../automato/funcao_transicao.dart';

// Mapa (linha 0 em cima; # é parede):
//
//          col 0  col 1  col 2  col 3
// linha 0    I      .      #      .
// linha 1    .      .      #      .
// linha 2    #      .      .      .
// linha 3    .      #      .      F
//
// q<linha><coluna> = "o robô está nesta célula".
// qErro (poço)     = "o robô saiu da grade, bateu em parede
//                    ou foi lido um símbolo fora do alfabeto".

const q00 = Estado('q00');
const q01 = Estado('q01');
const q03 = Estado('q03');
const q10 = Estado('q10');
const q11 = Estado('q11');
const q13 = Estado('q13');
const q21 = Estado('q21');
const q22 = Estado('q22');
const q23 = Estado('q23');
const q30 = Estado('q30'); // inalcançável: cercada por paredes e pela borda
const q32 = Estado('q32');
const q33 = Estado('q33');
const qErro = Estado('qErro'); // poço

// N = sobe, S = desce, L = direita, O = esquerda
const _tabela = <Estado, Map<String, Estado>>{
  q00: {'N': qErro, 'S': q10, 'L': q01, 'O': qErro},
  q01: {'N': qErro, 'S': q11, 'L': qErro, 'O': q00},
  q03: {'N': qErro, 'S': q13, 'L': qErro, 'O': qErro},
  q10: {'N': q00, 'S': qErro, 'L': q11, 'O': qErro},
  q11: {'N': q01, 'S': q21, 'L': qErro, 'O': q10},
  q13: {'N': q03, 'S': q23, 'L': qErro, 'O': qErro},
  q21: {'N': q11, 'S': qErro, 'L': q22, 'O': qErro},
  q22: {'N': qErro, 'S': q32, 'L': q23, 'O': q21},
  q23: {'N': q13, 'S': q33, 'L': qErro, 'O': q22},
  q30: {'N': qErro, 'S': qErro, 'L': qErro, 'O': qErro},
  q32: {'N': q22, 'S': qErro, 'L': q33, 'O': qErro},
  q33: {'N': q23, 'S': qErro, 'L': qErro, 'O': q32},
  qErro: {'N': qErro, 'S': qErro, 'L': qErro, 'O': qErro},
};

const afdLabirinto = Afd(
  estados: {
    q00, q01, q03, //
    q10, q11, q13, //
    q21, q22, q23, //
    q30, q32, q33, //
    qErro,
  },
  alfabeto: Alfabeto({'N', 'S', 'L', 'O'}),
  transicao: FuncaoTransicao(tabela: _tabela, poco: qErro),
  estadoInicial: q00,
  estadosFinais: {q33},
);
