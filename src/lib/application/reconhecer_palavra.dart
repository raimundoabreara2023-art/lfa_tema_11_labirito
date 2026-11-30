import '../domain/automato/afd.dart';
import 'passo.dart';
import 'resultado_reconhecimento.dart';

/// Caso de uso: executar uma palavra no AFD, símbolo por símbolo.
class ReconhecerPalavra {
  final Afd afd;

  const ReconhecerPalavra(this.afd);

  ResultadoReconhecimento executar(String palavra) {
    final passos = <Passo>[];
    var atual = afd.estadoInicial;

    for (final codigo in palavra.runes) {
      final simbolo = String.fromCharCode(codigo);
      final destino = afd.proximoEstado(atual, simbolo);

      passos.add(Passo(origem: atual, simbolo: simbolo, destino: destino));
      atual = destino;
    }

    return ResultadoReconhecimento(
      palavra: palavra,
      estadoInicial: afd.estadoInicial,
      passos: List.unmodifiable(passos),
      aceita: afd.ehFinal(atual),
    );
  }
}
