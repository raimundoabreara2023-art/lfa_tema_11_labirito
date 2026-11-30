import 'dart:io';

import 'caso_teste.dart';

/// Lê um arquivo com um caso por linha: palavra;aceita ou palavra;rejeita.
/// Linhas em branco e iniciadas por # são ignoradas.
class LeitorCasos {
  const LeitorCasos();

  List<CasoTeste> ler(File arquivo) {
    final casos = <CasoTeste>[];
    final linhas = arquivo.readAsLinesSync();

    for (var i = 0; i < linhas.length; i++) {
      final linha = linhas[i];
      if (linha.trim().isEmpty || linha.startsWith('#')) {
        continue;
      }

      final separador = linha.lastIndexOf(';');
      final esperado = linha.substring(separador + 1).trim();

      if (separador < 0 || (esperado != 'aceita' && esperado != 'rejeita')) {
        throw FormatException(
          '${arquivo.path}, linha ${i + 1}: '
          'use palavra;aceita ou palavra;rejeita',
        );
      }

      // A palavra não é ajustada: espaços fazem parte do teste.
      final texto = linha.substring(0, separador);

      casos.add(CasoTeste(
        palavra: texto == 'ε' ? '' : texto,
        deveAceitar: esperado == 'aceita',
      ));
    }

    return casos;
  }
}
