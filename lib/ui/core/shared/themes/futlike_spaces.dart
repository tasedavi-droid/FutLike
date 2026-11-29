/// Espaçamentos do design, em dp.
///
/// Valores usados nas telas da direção escura do Figma (paddings e gaps).
/// O nome é o valor: `FutLikeSpaces.s16` = 16.
abstract final class FutLikeSpaces {
  static const s2 = 2.0;
  static const s4 = 4.0;
  static const s8 = 8.0;
  static const s12 = 12.0;
  static const s16 = 16.0;
  static const s20 = 20.0;
  static const s24 = 24.0;
  static const s32 = 32.0;

  /// Margem lateral das telas (conteúdo de 328 em tela de 360).
  static const margemTela = s16;

  /// Área mínima de toque (botões de ícone, links): 48 dp.
  static const alvoToque = 48.0;
}

/// Arredondamentos do design, em dp.
///
/// Os nomes indicam onde cada raio aparece nas telas da direção escura.
abstract final class FutLikeRadii {
  /// Miniatura de treino.
  static const miniatura = 8.0;

  /// Célula de dia ("ESTA SEMANA").
  static const celula = 10.0;

  /// Campo de texto.
  static const campo = 12.0;

  /// Cartão de conteúdo (atributos, treinos, progresso).
  static const cartao = 16.0;

  /// Cartão de vidro (login) e topo das folhas inferiores.
  static const folha = 20.0;

  /// Botões em pílula (altura 56) e botão Registrar (+).
  static const pilula = 28.0;
}
