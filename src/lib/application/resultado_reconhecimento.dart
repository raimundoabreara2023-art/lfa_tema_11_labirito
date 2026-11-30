import '../domain/automato/estado.dart';
import 'passo.dart';

/// O que o autômato fez com uma palavra. Só dados, sem texto de tela.
class ResultadoReconhecimento {
  final String palavra;
  final Estado estadoInicial;
  final List<Passo> passos;
  final bool aceita;

  const ResultadoReconhecimento({
    required this.palavra,
    required this.estadoInicial,
    required this.passos,
    required this.aceita,
  });

  /// Estado em que o autômato parou. Na palavra vazia, é o inicial.
  Estado get estadoDeParada =>
      passos.isEmpty ? estadoInicial : passos.last.destino;

  /// Todos os estados percorridos, na ordem.
  List<Estado> get caminho => [
        estadoInicial,
        for (final passo in passos) passo.destino,
      ];
}
