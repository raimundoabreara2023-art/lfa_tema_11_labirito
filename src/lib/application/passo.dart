import '../domain/automato/estado.dart';

/// Uma aplicação de δ: δ(origem, simbolo) = destino.
class Passo {
  final Estado origem;
  final String simbolo;
  final Estado destino;

  const Passo({
    required this.origem,
    required this.simbolo,
    required this.destino,
  });
}
