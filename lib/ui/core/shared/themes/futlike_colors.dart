import 'package:flutter/painting.dart';

/// Cores fixas do design, iguais para todos os clubes.
///
/// Os nomes espelham as variáveis `cor/*` do Figma. As cores que mudam
/// conforme o clube (marca, papel, filete...) ficam em `FutLikeClubTheme`.
abstract final class FutLikeColors {
  /// `cor/tinta`: texto principal, bordas de tabela e botões contornados.
  static const tinta = Color(0xFF14213D);

  /// `cor/tinta-suave`: texto secundário, rótulos e bordas de campo.
  static const tintaSuave = Color(0xFF4A5A70);

  /// `cor/sobre-marca`: texto e ícones sobre a cor da marca.
  static const sobreMarca = Color(0xFFFFFFFF);

  /// `cor/destaque`: botão principal, nível e barra de XP.
  static const destaque = Color(0xFFFFD21F);

  /// `cor/sobre-destaque`: texto sobre a cor de destaque.
  static const sobreDestaque = Color(0xFF14213D);

  /// `cor/hoje`: marcação do dia atual.
  static const hoje = Color(0xFFD7263D);

  /// `cor/erro`: bordas, rótulos e mensagens de erro.
  static const erro = Color(0xFFBA1A1A);

  /// `cor/nav-fundo`: fundo da barra de navegação inferior.
  static const navFundo = Color(0xFF14213D);

  /// `cor/nav-texto`: ícones e rótulos dos destinos inativos da barra.
  static const navTexto = Color(0xFFB8C2D6);
}
