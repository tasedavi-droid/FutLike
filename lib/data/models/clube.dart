/// Cor do clube, nos três modos de "Tema do clube" do Figma.
enum CorClube { verde, azul, vinho }

/// Clube de futebol de base.
class Clube {
  const Clube({
    required this.id,
    required this.nome,
    required this.sigla,
    required this.cor,
  });

  final String id;
  final String nome;

  /// Sigla do escudo ("EV").
  final String sigla;
  final CorClube cor;
}

/// Passagem do atleta por um clube (atual ou anterior).
class PassagemClube {
  const PassagemClube({
    required this.clube,
    required this.entrada,
    this.saida,
    this.numeroCamisa,
  });

  final Clube clube;
  final DateTime entrada;

  /// Vazia enquanto o atleta continua no clube.
  final DateTime? saida;
  final int? numeroCamisa;

  bool get atual => saida == null;
}
