import 'dart:io';

import '../../application/reconhecer_palavra.dart';
import 'formatador_resultado.dart';

/// Interação com o usuário no terminal: lê uma palavra por linha.
class ConsoleApp {
  final ReconhecerPalavra reconhecer;
  final FormatadorResultado formatador;

  const ConsoleApp({required this.reconhecer, required this.formatador});

  void executar() {
    _mostrarAjuda();

    while (true) {
      stdout.write('\nPalavra> ');
      final linha = stdin.readLineSync();

      // null indica fim da entrada.
      if (linha == null || linha == 'sair') {
        break;
      }

      // A linha segue sem ajustes: espaço e minúscula estão fora de Σ.
      final resultado = reconhecer.executar(linha);
      stdout.writeln(formatador.formatar(resultado));
    }

    stdout.writeln('Até logo!');
  }

  void _mostrarAjuda() {
    stdout.writeln('=== Robô no Labirinto (AFD) ===');
    stdout.writeln('Comandos: N sobe | S desce | L direita | O esquerda');
    stdout.writeln('Enter em linha vazia testa a palavra vazia.');
    stdout.writeln('Digite sair para encerrar.');
  }
}
