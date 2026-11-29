import 'package:flutter/painting.dart';

/// Estilos de texto do design.
///
/// Os nomes espelham os estilos de texto do Figma (`Titulo/Pagina` →
/// `tituloPagina`). Os estilos não têm cor: aplique com `copyWith`.
/// O Figma mostra títulos, números de clube e botões em caixa alta; isso é
/// feito no texto (`toUpperCase()`), não no estilo.
///
/// O espaçamento entre letras do Figma é percentual; aqui está convertido
/// para pixels (`Rotulo`: 4% de 12 = 0,48).
abstract final class FutLikeFonts {
  /// Família dos títulos e números.
  static const familiaTitulo = 'BigShouldersDisplay';

  /// Família dos rótulos e do corpo de texto.
  static const familiaCorpo = 'Archivo';

  /// `Titulo/Nome`: nome do app e do atleta em destaque.
  static const tituloNome = TextStyle(
    fontFamily: familiaTitulo,
    fontWeight: FontWeight.w900,
    fontSize: 44,
    height: 0.92,
    leadingDistribution: TextLeadingDistribution.even,
  );

  /// `Titulo/Onboarding`.
  static const tituloOnboarding = TextStyle(
    fontFamily: familiaTitulo,
    fontWeight: FontWeight.w900,
    fontSize: 40,
    height: 0.92,
    leadingDistribution: TextLeadingDistribution.even,
  );

  /// `Titulo/Pagina`: título das barras superiores e nomes de clube.
  static const tituloPagina = TextStyle(
    fontFamily: familiaTitulo,
    fontWeight: FontWeight.w900,
    fontSize: 32,
    height: 0.92,
    leadingDistribution: TextLeadingDistribution.even,
  );

  /// `Numero/Nivel`: nível do atleta.
  static const numeroNivel = TextStyle(
    fontFamily: familiaTitulo,
    fontWeight: FontWeight.w900,
    fontSize: 88,
    height: 0.88,
    leadingDistribution: TextLeadingDistribution.even,
  );

  /// `Numero/G`: atributo mais alto e número da camisa.
  static const numeroG = TextStyle(
    fontFamily: familiaTitulo,
    fontWeight: FontWeight.w900,
    fontSize: 40,
    height: 0.9,
    leadingDistribution: TextLeadingDistribution.even,
  );

  /// `Numero/M`: atributos e pontos do dia atual.
  static const numeroM = TextStyle(
    fontFamily: familiaTitulo,
    fontWeight: FontWeight.w800,
    fontSize: 30,
    height: 0.9,
    leadingDistribution: TextLeadingDistribution.even,
  );

  /// `Numero/P`: pontos por dia e atributo mais baixo.
  static const numeroP = TextStyle(
    fontFamily: familiaTitulo,
    fontWeight: FontWeight.w500,
    fontSize: 24,
    height: 0.9,
    leadingDistribution: TextLeadingDistribution.even,
  );

  /// `Clube/Faixa`: nome do clube na faixa do topo.
  static const clubeFaixa = TextStyle(
    fontFamily: familiaTitulo,
    fontWeight: FontWeight.w900,
    fontSize: 22,
    height: 1,
    letterSpacing: 0.66,
    leadingDistribution: TextLeadingDistribution.even,
  );

  /// `Rotulo`: rótulos, dados secundários e textos pequenos.
  static const rotulo = TextStyle(
    fontFamily: familiaCorpo,
    fontWeight: FontWeight.w600,
    fontSize: 12,
    height: 16 / 12,
    letterSpacing: 0.48,
    leadingDistribution: TextLeadingDistribution.even,
  );

  /// `Corpo`: texto corrido.
  static const corpo = TextStyle(
    fontFamily: familiaCorpo,
    fontWeight: FontWeight.w600,
    fontSize: 14,
    height: 20 / 14,
    leadingDistribution: TextLeadingDistribution.even,
  );

  /// `Corpo/Forte`: valores de campo, chips e nomes em lista.
  static const corpoForte = TextStyle(
    fontFamily: familiaCorpo,
    fontWeight: FontWeight.w700,
    fontSize: 15,
    height: 20 / 15,
    leadingDistribution: TextLeadingDistribution.even,
  );

  /// Título de seção ("ESTA SEMANA · PONTOS POR DIA"). Usado nas telas do
  /// Figma, mas sem estilo de texto próprio lá.
  static const secao = TextStyle(
    fontFamily: familiaTitulo,
    fontWeight: FontWeight.w800,
    fontSize: 16,
    height: 1,
    letterSpacing: 2.24,
    leadingDistribution: TextLeadingDistribution.even,
  );

  /// Rótulo dos botões grandes ("DISTRIBUIR 5 PONTOS"). Usado nas telas do
  /// Figma, mas sem estilo de texto próprio lá.
  static const botao = TextStyle(
    fontFamily: familiaTitulo,
    fontWeight: FontWeight.w900,
    fontSize: 20,
    height: 1,
    letterSpacing: 1.6,
    leadingDistribution: TextLeadingDistribution.even,
  );
}
