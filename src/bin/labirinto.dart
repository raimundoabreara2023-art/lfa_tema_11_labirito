import '../lib/application/reconhecer_palavra.dart';
import '../lib/domain/labirinto/afd_labirinto.dart';
import '../lib/domain/labirinto/posicao.dart';
import '../lib/presentation/console/console_app.dart';
import '../lib/presentation/console/formatador_resultado.dart';

/// Ponto de entrada: monta as peças e inicia o console.
void main() {
  const app = ConsoleApp(
    reconhecer: ReconhecerPalavra(afdLabirinto),
    formatador: FormatadorResultado(posicoes),
  );

  app.executar();
}
