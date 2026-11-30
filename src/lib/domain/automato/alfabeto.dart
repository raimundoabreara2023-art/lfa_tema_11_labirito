/// O alfabeto Σ: os símbolos que o autômato conhece.
class Alfabeto {
  final Set<String> simbolos;

  const Alfabeto(this.simbolos);

  bool contem(String simbolo) => simbolos.contains(simbolo);
}
