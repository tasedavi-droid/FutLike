/// Espaçamentos do design, em dp.
///
/// Valores usados nas telas da direção escura do Figma (paddings e gaps).
/// O nome é o valor: `FutLikeSpaces.s16` = 16.
abstract final class FutLikeSpaces {
  static const s2 = 2.0;
  static const s4 = 4.0;
  static const s6 = 6.0;
  static const s8 = 8.0;
  static const s10 = 10.0;
  static const s12 = 12.0;
  static const s14 = 14.0;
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

  /// Célula de dia ("ESTA SEMANA"), célula do banco de pontos e selos sobre
  /// mídia.
  static const celula = 10.0;

  /// Campo de texto, campo de seleção e item da grade da galeria.
  static const campo = 12.0;

  /// Linha de atleta (Buscar).
  static const linha = 14.0;

  /// Cartão de conteúdo (atributos, treinos, progresso).
  static const cartao = 16.0;

  /// Chip de filtro (altura 36).
  static const chip = 18.0;

  /// Cartão de vidro (login).
  static const folha = 20.0;

  /// Topo das folhas inferiores.
  static const folhaInferior = 24.0;

  /// Barra de busca (altura 52).
  static const busca = 26.0;

  /// Botões em pílula (altura 56) e botão Registrar (+).
  static const pilula = 28.0;
}

/// Tamanhos fixos do design, em dp.
abstract final class FutLikeSizes {
  /// Altura do botão primário e dos botões grandes.
  static const botao = 56.0;

  /// Altura do botão médio ("Adicionar") e diâmetro dos botões redondos de
  /// mais e menos.
  static const botaoMedio = 40.0;

  /// Altura do chip de filtro e da célula do banco de pontos.
  static const chip = 36.0;

  /// Altura do campo de seleção (data, hora).
  static const campo = 56.0;

  /// Altura da barra de busca.
  static const busca = 52.0;

  /// Lado do quadrado com o número da camisa (Buscar).
  static const numeroCamisa = 52.0;

  /// Lado do ícone de hábito no cartão de resumo.
  static const iconeHabito = 44.0;

  /// Altura de um item da grade da galeria.
  static const itemGaleria = 150.0;

  /// Altura do selo sobre mídia.
  static const selo = 22.0;

  /// Miniatura na folha de visibilidade (largura × altura).
  static const miniaturaFolhaLargura = 68.0;
  static const miniaturaFolhaAltura = 76.0;

  /// Altura de uma linha de atributo ao distribuir pontos.
  static const linhaAtributo = 56.0;

  /// Altura da ilustração do estado vazio da galeria.
  static const ilustracaoVazio = 282.0;

  /// Ícones: padrão, médio, pequeno e de selo.
  static const icone = 24.0;
  static const iconeMedio = 20.0;
  static const iconePequeno = 18.0;
  static const iconeSelo = 13.0;
}
