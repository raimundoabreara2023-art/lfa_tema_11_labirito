import 'estado.dart';

/// A função de transição δ: Q x Σ -> Q, representada por uma tabela.
class FuncaoTransicao {
  final Map<Estado, Map<String, Estado>> tabela;

  /// Estado de erro, destino de qualquer transição que não exista.
  final Estado poco;

  const FuncaoTransicao({required this.tabela, required this.poco});

  Estado aplicar(Estado origem, String simbolo) =>
      tabela[origem]?[simbolo] ?? poco;
}
