import 'package:flutter/painting.dart';

/// Cores da direção escura (neon), a direção visual escolhida pelo cliente.
///
/// Os nomes espelham as variáveis `escuro/*` do Figma (`escuro/texto-suave`
/// → `textoSuave`). Os degradês não são variáveis no Figma; os valores vêm
/// dos componentes "Botão primário · ação" e "Carta do atleta".
abstract final class FutLikeDarkColors {
  /// `escuro/fundo`: fundo das telas e dos campos de texto.
  static const fundo = Color(0xFF0A1016);

  /// `escuro/superficie`: cartões, barra de navegação e folhas inferiores.
  static const superficie = Color(0xFF111B23);

  /// `escuro/superficie-2`: superfície sobre outra superfície (chips,
  /// opções não selecionadas).
  static const superficie2 = Color(0xFF172430);

  /// `escuro/borda`: bordas de cartão e de campo, divisores e trilho das
  /// barras de progresso.
  static const borda = Color(0xFF26384A);

  /// `escuro/texto`: texto principal e ícones.
  static const texto = Color(0xFFF2F5F7);

  /// `escuro/texto-suave`: texto secundário, placeholders e destinos
  /// inativos da barra de navegação.
  static const textoSuave = Color(0xFF9BA8B4);

  /// `escuro/neon`: cor de ação e destaque (verde neon).
  static const neon = Color(0xFF8BE22C);

  /// `escuro/sobre-neon`: texto e ícones sobre o neon.
  static const sobreNeon = Color(0xFF0A1016);

  /// `escuro/amarelo`: célula de destaque do logo e realces pontuais.
  static const amarelo = Color(0xFFF5D90A);

  /// `cor/erro`: a mesma cor de erro da direção clara.
  static const erro = Color(0xFFBA1A1A);

  /// Borda do botão contornado sobre foto ("Entrar" na tela de boas-vindas):
  /// `escuro/texto` com 45% de opacidade.
  static const bordaContorno = Color(0x73F2F5F7);

  /// Borda do cartão de vidro (login): `escuro/texto` com 12% de opacidade.
  static const bordaVidro = Color(0x1FF2F5F7);

  /// Véu sobre a miniatura de um item privado da galeria: `escuro/fundo`
  /// com 45% de opacidade.
  static const veuPrivado = Color(0x730A1016);

  /// Degradê do botão primário, da esquerda para a direita.
  static const gradienteNeon = LinearGradient(
    colors: [Color(0xFFA6F03A), Color(0xFF5FC21E)],
  );

  /// Degradê metálico do número da carta do atleta, de cima para baixo.
  /// No Flutter, aplique com `ShaderMask` sobre o `Text` (nota do Figma).
  static const gradienteMetalico = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFFFFFFFF),
      Color(0xFFC9D1D9),
      Color(0xFF7D8792),
      Color(0xFFF2F5F7),
    ],
    stops: [0, 0.45, 0.55, 1],
  );

  /// Halo neon atrás da carta e das miniaturas de treino: `escuro/neon`
  /// com 33% de opacidade no centro, sumindo nas bordas.
  static const haloNeon = RadialGradient(
    colors: [Color(0x548BE22C), Color(0x008BE22C)],
  );
}
