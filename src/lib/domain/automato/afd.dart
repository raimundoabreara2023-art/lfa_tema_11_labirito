import 'alfabeto.dart';
import 'estado.dart';
import 'funcao_transicao.dart';

/// Autômato Finito Determinístico: a 5-tupla (Q, Σ, δ, q0, F).
class Afd {
  final Set<Estado> estados; // Q
  final Alfabeto alfabeto; // Σ
  final FuncaoTransicao transicao; // δ
  final Estado estadoInicial; // q0
  final Set<Estado> estadosFinais; // F

  const Afd({
    required this.estados,
    required this.alfabeto,
    required this.transicao,
    required this.estadoInicial,
    required this.estadosFinais,
  });

  /// Lê um único símbolo. Símbolo fora de Σ leva ao poço.
  Estado proximoEstado(Estado atual, String simbolo) {
    if (!alfabeto.contem(simbolo)) {
      return transicao.poco;
    }
    return transicao.aplicar(atual, simbolo);
  }

  bool ehFinal(Estado estado) => estadosFinais.contains(estado);
}
