import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../themes/futlike_dark_colors.dart';
import '../themes/futlike_dark_fonts.dart';

/// Símbolo do FutLike da direção escura (componente "Logo FutLike
/// (escuro)" do Figma): F branco com a tabela verde e a célula amarela.
class LogoFutLike extends StatelessWidget {
  const LogoFutLike({super.key, this.tamanho = 100});

  /// Lado do quadrado, em dp. No Figma: 150 (boas-vindas), 64 (login).
  final double tamanho;

  static const caminho = 'assets/images/logo_futlike_escuro.svg';

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      caminho,
      width: tamanho,
      height: tamanho,
      semanticsLabel: 'FutLike',
    );
  }
}

/// Marca escrita do FutLike (componente "Marca FutLike (escuro)" do
/// Figma): "FUT" em `escuro/texto` e "LIKE" em neon, com a tagline
/// "GESTÃO ESPORTIVA" entre dois traços.
///
/// O tamanho de referência é o do Figma (palavra em 52); [escala] reduz
/// tudo junto: 0,78 no login e 0,52 na barra superior do perfil. Sem
/// tagline, só a palavra é desenhada (barra superior do perfil).
class MarcaFutLike extends StatelessWidget {
  const MarcaFutLike({super.key, this.escala = 1, this.comTagline = true});

  final double escala;
  final bool comTagline;

  // Medidas do componente no Figma, no tamanho de referência.
  static const _larguraTraco = 28.0;
  static const _alturaTraco = 2.0;
  static const _espacoTraco = 10.0;
  static const _espacoTagline = 6.0;

  @override
  Widget build(BuildContext context) {
    final estiloMarca = FutLikeDarkFonts.marca.copyWith(
      fontSize: FutLikeDarkFonts.marca.fontSize! * escala,
      letterSpacing: FutLikeDarkFonts.marca.letterSpacing! * escala,
      color: FutLikeDarkColors.texto,
    );

    final palavra = Text.rich(
      TextSpan(
        style: estiloMarca,
        children: const [
          TextSpan(text: 'FUT'),
          TextSpan(
            text: 'LIKE',
            style: TextStyle(color: FutLikeDarkColors.neon),
          ),
        ],
      ),
      semanticsLabel: 'FutLike',
    );

    if (!comTagline) return palavra;

    final traco = Container(
      width: _larguraTraco * escala,
      height: _alturaTraco * escala,
      color: FutLikeDarkColors.neon,
    );

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        palavra,
        SizedBox(height: _espacoTagline * escala),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            traco,
            SizedBox(width: _espacoTraco * escala),
            Text(
              'GESTÃO ESPORTIVA',
              style: FutLikeDarkFonts.tagline.copyWith(
                fontSize: FutLikeDarkFonts.tagline.fontSize! * escala,
                letterSpacing: FutLikeDarkFonts.tagline.letterSpacing! * escala,
                color: FutLikeDarkColors.texto,
              ),
            ),
            SizedBox(width: _espacoTraco * escala),
            traco,
          ],
        ),
      ],
    );
  }
}
