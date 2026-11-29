import 'clube.dart';

/// Posição em campo, com o nome e a sigla usados nas telas.
enum Posicao {
  goleiro('Goleiro', 'GOL'),
  zagueiro('Zagueiro', 'ZAG'),
  lateral('Lateral', 'LAT'),
  meioCampo('Meio-campo', 'MEI'),
  atacante('Atacante', 'ATA');

  const Posicao(this.nome, this.sigla);

  final String nome;
  final String sigla;
}

enum PeDominante { direito, esquerdo, ambos }

/// Atleta de base.
class Atleta {
  const Atleta({
    required this.id,
    required this.nome,
    required this.sobrenome,
    required this.posicao,
    required this.categoria,
    required this.numeroCamisa,
    required this.peDominante,
    required this.nivel,
    this.clube,
  });

  final String id;
  final String nome;
  final String sobrenome;
  final Posicao posicao;

  /// Categoria por idade ("Sub-10").
  final String categoria;
  final int numeroCamisa;
  final PeDominante peDominante;
  final int nivel;

  /// Vazio para atleta com passe livre.
  final Clube? clube;

  String get nomeCompleto => '$nome $sobrenome';
}
