import '../../application/resultado_reconhecimento.dart';
import '../../domain/automato/estado.dart';
import '../../domain/labirinto/posicao.dart';

/// Transforma um resultado em texto para o terminal.
class FormatadorResultado {
  final Map<Estado, Posicao> posicoes;

  const FormatadorResultado(this.posicoes);

  String formatar(ResultadoReconhecimento resultado) {
    final palavra =
        resultado.palavra.isEmpty ? 'ε (vazia)' : resultado.palavra;

    final texto = StringBuffer()
      ..writeln('Palavra: $palavra')
      ..writeln('  início : ${_descrever(resultado.estadoInicial)}');

    for (final passo in resultado.passos) {
      texto.writeln("  leu '${passo.simbolo}': ${_descrever(passo.destino)}");
    }

    texto
      ..writeln('Caminho: ${resultado.caminho.join(' → ')}')
      ..write('Resultado: ${_veredito(resultado)}');

    return texto.toString();
  }

  /// Estado sem posição no mapa é o poço.
  String _descrever(Estado estado) {
    final posicao = posicoes[estado];
    return posicao == null ? '$estado (poço)' : '$estado  posição $posicao';
  }

  String _veredito(ResultadoReconhecimento resultado) {
    if (resultado.aceita) {
      return 'ACEITA - o robô chegou em F.';
    }

    final posicao = posicoes[resultado.estadoDeParada];
    if (posicao == null) {
      return 'REJEITA - o autômato terminou no poço.';
    }
    return 'REJEITA - o robô parou em $posicao, fora de F.';
  }
}
