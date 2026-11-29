import 'package:flutter/painting.dart';

import 'futlike_fonts.dart';

/// Estilos de texto da direção escura (neon).
///
/// A direção escura não tem estilos de texto no Figma; os valores abaixo
/// vêm das telas e dos componentes da seção "Direção do cliente (escura,
/// neon)". Os nomes descrevem o uso. Como em `FutLikeFonts`, os estilos não
/// têm cor (aplique com `copyWith`) e a caixa alta é feita no texto.
///
/// O espaçamento entre letras do Figma é percentual; aqui está convertido
/// para pixels.
abstract final class FutLikeDarkFonts {
  /// Família dos títulos de celebração ("NOVA CATEGORIA!") e do botão de
  /// celebração.
  static const familiaCelebracao = 'BarlowCondensed';

  /// Título de tela de aba ("GALERIA", "BUSCAR"): Big Shoulders Display
  /// 900, 36.
  static const tituloTela = TextStyle(
    fontFamily: FutLikeFonts.familiaTitulo,
    fontWeight: FontWeight.w900,
    fontSize: 36,
  );

  /// Título da barra superior com ação ("DISTRIBUIR PONTOS", "REGISTRAR
  /// SONO"): Big Shoulders Display 900, 28.
  static const tituloBarra = TextStyle(
    fontFamily: FutLikeFonts.familiaTitulo,
    fontWeight: FontWeight.w900,
    fontSize: 28,
  );

  /// Título de estado vazio ("SUA GALERIA ESTÁ VAZIA"): Big Shoulders
  /// Display 900, 29.
  static const tituloEstadoVazio = TextStyle(
    fontFamily: FutLikeFonts.familiaTitulo,
    fontWeight: FontWeight.w900,
    fontSize: 29,
  );

  /// Título do cartão de resumo de hábito ("NOITE DE SONO"): Big Shoulders
  /// Display 900, 30.
  static const tituloResumo = TextStyle(
    fontFamily: FutLikeFonts.familiaTitulo,
    fontWeight: FontWeight.w900,
    fontSize: 30,
  );

  /// Número da camisa no quadrado do clube (Buscar): Big Shoulders Display
  /// 900, 30.
  static const numeroCamisa = TextStyle(
    fontFamily: FutLikeFonts.familiaTitulo,
    fontWeight: FontWeight.w900,
    fontSize: 30,
  );

  /// Número de resumo ("8h", "9h"): Big Shoulders Display 900, 32.
  static const numeroResumo = TextStyle(
    fontFamily: FutLikeFonts.familiaTitulo,
    fontWeight: FontWeight.w900,
    fontSize: 32,
  );

  /// Pontos estimados no rodapé dos registros ("+6"): Big Shoulders
  /// Display 900, 33.
  static const pontosEstimados = TextStyle(
    fontFamily: FutLikeFonts.familiaTitulo,
    fontWeight: FontWeight.w900,
    fontSize: 33,
  );

  /// Valor do atributo ao distribuir pontos ("82"): Big Shoulders Display
  /// 900, 26.
  static const valorAtributo = TextStyle(
    fontFamily: FutLikeFonts.familiaTitulo,
    fontWeight: FontWeight.w900,
    fontSize: 26,
  );

  /// Título de folha inferior ("TREINO DE CONES"): Big Shoulders Display
  /// 900, 26.
  static const tituloFolha = TextStyle(
    fontFamily: FutLikeFonts.familiaTitulo,
    fontWeight: FontWeight.w900,
    fontSize: 26,
  );

  /// Ganho pendente de um atributo ("+1"): Big Shoulders Display 900, 22.
  static const ganhoAtributo = TextStyle(
    fontFamily: FutLikeFonts.familiaTitulo,
    fontWeight: FontWeight.w900,
    fontSize: 22,
  );

  /// Título de seção e nome em lista ("BANCO DE PONTOS", "DO SEU CLUBE",
  /// "LUCAS ANDRADE"): Big Shoulders Display 900, 20.
  static const tituloSecao = TextStyle(
    fontFamily: FutLikeFonts.familiaTitulo,
    fontWeight: FontWeight.w900,
    fontSize: 20,
  );

  /// Nome do atleta no perfil ("PIETRO DAN"): Big Shoulders Display 900, 48.
  static const nomeAtleta = TextStyle(
    fontFamily: FutLikeFonts.familiaTitulo,
    fontWeight: FontWeight.w900,
    fontSize: 48,
  );

  /// Título de cartão ("ATRIBUTOS", "ÚLTIMOS TREINOS", "ESTA SEMANA"):
  /// Big Shoulders Display 900, 23.
  static const tituloCartao = TextStyle(
    fontFamily: FutLikeFonts.familiaTitulo,
    fontWeight: FontWeight.w900,
    fontSize: 23,
  );

  /// Linha de destaque ("ESTRELA DO VALE · SUB-10", "2.350 / 3.000 PONTOS"):
  /// Big Shoulders Display 900, 15.
  static const destaque = TextStyle(
    fontFamily: FutLikeFonts.familiaTitulo,
    fontWeight: FontWeight.w900,
    fontSize: 15,
    height: 18 / 15,
  );

  /// Nome de modalidade em lista ("PASSE", "VELOCIDADE"):
  /// Big Shoulders Display 900, 14.
  static const itemLista = TextStyle(
    fontFamily: FutLikeFonts.familiaTitulo,
    fontWeight: FontWeight.w900,
    fontSize: 14,
  );

  /// Título de cartão de formulário ("Entrar"): Archivo 700, 26.
  static const tituloFormulario = TextStyle(
    fontFamily: FutLikeFonts.familiaCorpo,
    fontWeight: FontWeight.w700,
    fontSize: 26,
  );

  /// Texto corrido e chamadas: Archivo 400, 15, linha de 22.
  static const corpo = TextStyle(
    fontFamily: FutLikeFonts.familiaCorpo,
    fontWeight: FontWeight.w400,
    fontSize: 15,
    height: 22 / 15,
  );

  /// Valor e placeholder de campo de texto: Archivo 400, 16.
  static const campo = TextStyle(
    fontFamily: FutLikeFonts.familiaCorpo,
    fontWeight: FontWeight.w400,
    fontSize: 16,
  );

  /// Texto corrido maior (estado vazio): Archivo 400, 16.
  static const corpoGrande = TextStyle(
    fontFamily: FutLikeFonts.familiaCorpo,
    fontWeight: FontWeight.w400,
    fontSize: 16,
  );

  /// Subtítulo de cartão ("8h de sono · meta de 9h"): Archivo 400, 14.
  static const corpoMedio = TextStyle(
    fontFamily: FutLikeFonts.familiaCorpo,
    fontWeight: FontWeight.w400,
    fontSize: 14,
  );

  /// Legenda de linha de lista ("Atacante · Sub-10 · Estrela do Vale"):
  /// Archivo 400, 12.
  static const legenda = TextStyle(
    fontFamily: FutLikeFonts.familiaCorpo,
    fontWeight: FontWeight.w400,
    fontSize: 12,
  );

  /// Rótulo de opção com chave ("Mostrar no perfil público"): Archivo 700,
  /// 16.
  static const rotuloOpcao = TextStyle(
    fontFamily: FutLikeFonts.familiaCorpo,
    fontWeight: FontWeight.w700,
    fontSize: 16,
  );

  /// Valor de campo de seleção ("22:00", "Sáb 7 para dom 8 nov") e botão
  /// secundário ("Excluir"): Archivo 700, 15.
  static const valorCampo = TextStyle(
    fontFamily: FutLikeFonts.familiaCorpo,
    fontWeight: FontWeight.w700,
    fontSize: 15,
  );

  /// Nome do atributo ao distribuir pontos ("Marcação"): Archivo 600, 14.
  static const nomeAtributo = TextStyle(
    fontFamily: FutLikeFonts.familiaCorpo,
    fontWeight: FontWeight.w600,
    fontSize: 14,
  );

  /// Texto de chip e botão médio ("Tudo", "Sub-10", "Adicionar"): Archivo
  /// 700, 14.
  static const chip = TextStyle(
    fontFamily: FutLikeFonts.familiaCorpo,
    fontWeight: FontWeight.w700,
    fontSize: 14,
  );

  /// Rótulo de destaque pequeno ("3 de 5 livres", "Dormiu", "Privado"):
  /// Archivo 700, 13.
  static const rotuloDestaque = TextStyle(
    fontFamily: FutLikeFonts.familiaCorpo,
    fontWeight: FontWeight.w700,
    fontSize: 13,
  );

  /// Selo sobre mídia ("Público", "0:18"): Archivo 700, 11.
  static const selo = TextStyle(
    fontFamily: FutLikeFonts.familiaCorpo,
    fontWeight: FontWeight.w700,
    fontSize: 11,
  );

  /// Texto da célula do banco de pontos ("usado"): Archivo 600, 11.
  static const celulaPonto = TextStyle(
    fontFamily: FutLikeFonts.familiaCorpo,
    fontWeight: FontWeight.w600,
    fontSize: 11,
  );

  /// Texto auxiliar pequeno ("Ainda não tem conta?"): Archivo 400, 13.
  static const auxiliar = TextStyle(
    fontFamily: FutLikeFonts.familiaCorpo,
    fontWeight: FontWeight.w400,
    fontSize: 13,
  );

  /// Botão de texto ("Esqueci minha senha"): Archivo 700, 14.
  static const link = TextStyle(
    fontFamily: FutLikeFonts.familiaCorpo,
    fontWeight: FontWeight.w700,
    fontSize: 14,
  );

  /// Rótulo do botão primário ("SALVAR TREINO"): Archivo 700, 17, 4%.
  static const botao = TextStyle(
    fontFamily: FutLikeFonts.familiaCorpo,
    fontWeight: FontWeight.w700,
    fontSize: 17,
    letterSpacing: 0.68,
  );

  /// Rótulo dos botões grandes da entrada ("Crie sua conta", "Entrar"):
  /// Archivo 700, 18.
  static const botaoGrande = TextStyle(
    fontFamily: FutLikeFonts.familiaCorpo,
    fontWeight: FontWeight.w700,
    fontSize: 18,
  );

  /// Rótulo forte pequeno (destino ativo da barra, "VER TODOS", nome de
  /// atributo): Archivo 700, 12.
  static const rotuloForte = TextStyle(
    fontFamily: FutLikeFonts.familiaCorpo,
    fontWeight: FontWeight.w700,
    fontSize: 12,
  );

  /// Rótulo pequeno (destino inativo da barra, abas inativas):
  /// Archivo 600, 12.
  static const rotulo = TextStyle(
    fontFamily: FutLikeFonts.familiaCorpo,
    fontWeight: FontWeight.w600,
    fontSize: 12,
  );

  /// Valor numérico pequeno (valor de atributo): Archivo 700, 13.
  static const valor = TextStyle(
    fontFamily: FutLikeFonts.familiaCorpo,
    fontWeight: FontWeight.w700,
    fontSize: 13,
  );

  /// Palavra "FUTLIKE" da marca: Archivo 900 itálico, 52, −2%. Em outros
  /// tamanhos, use `MarcaFutLike(altura: ...)`, que escala o estilo.
  static const marca = TextStyle(
    fontFamily: FutLikeFonts.familiaCorpo,
    fontWeight: FontWeight.w900,
    fontStyle: FontStyle.italic,
    fontSize: 52,
    letterSpacing: -1.04,
  );

  /// Tagline "GESTÃO ESPORTIVA" da marca: Archivo 600, 11, 32%.
  static const tagline = TextStyle(
    fontFamily: FutLikeFonts.familiaCorpo,
    fontWeight: FontWeight.w600,
    fontSize: 11,
    letterSpacing: 3.52,
  );

  /// Título de celebração ("NOVA", "CATEGORIA!"): Barlow Condensed 900
  /// itálico, 72, −1%.
  static const tituloCelebracao = TextStyle(
    fontFamily: familiaCelebracao,
    fontWeight: FontWeight.w900,
    fontStyle: FontStyle.italic,
    fontSize: 72,
    height: 1,
    letterSpacing: -0.72,
  );

  /// Rótulo do botão de celebração e das placas de categoria: Barlow
  /// Condensed 900 itálico, 22, 4%.
  static const botaoCelebracao = TextStyle(
    fontFamily: familiaCelebracao,
    fontWeight: FontWeight.w900,
    fontStyle: FontStyle.italic,
    fontSize: 22,
    letterSpacing: 0.88,
  );
}
