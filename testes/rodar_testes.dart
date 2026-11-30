import 'dart:io';

import '../src/lib/application/reconhecer_palavra.dart';
import '../src/lib/domain/labirinto/afd_labirinto.dart';
import 'leitor_casos.dart';

const arquivos = ['obrigatorias.txt', 'grupo.txt'];

/// Roda todas as palavras e mostra esperado, obtido e se bateu.
void main() {
  const reconhecer = ReconhecerPalavra(afdLabirinto);
  const leitor = LeitorCasos();

  var total = 0;
  var falhas = 0;

  for (final nome in arquivos) {
    // Caminho relativo a este script, não à pasta atual do terminal.
    final arquivo = File.fromUri(Platform.script.resolve('casos/$nome'));

    stdout.writeln('\n== $nome ==');
    stdout.writeln(_linha('PALAVRA', 'ESPERADO', 'OBTIDO', 'BATEU'));

    for (final caso in leitor.ler(arquivo)) {
      final resultado = reconhecer.executar(caso.palavra);
      final bateu = resultado.aceita == caso.deveAceitar;

      total++;
      if (!bateu) {
        falhas++;
      }

      stdout.writeln(_linha(
        caso.palavra.isEmpty ? 'ε' : caso.palavra,
        _veredito(caso.deveAceitar),
        _veredito(resultado.aceita),
        bateu ? 'sim' : 'NÃO',
      ));
    }
  }

  stdout.writeln('\nTotal: $total | Passaram: ${total - falhas} '
      '| Falharam: $falhas');

  // Código de saída diferente de zero indica falha.
  exitCode = falhas == 0 ? 0 : 1;
}

String _veredito(bool aceita) => aceita ? 'aceita' : 'rejeita';

String _linha(String palavra, String esperado, String obtido, String bateu) =>
    '${palavra.padRight(16)}${esperado.padRight(10)}'
    '${obtido.padRight(10)}$bateu';
