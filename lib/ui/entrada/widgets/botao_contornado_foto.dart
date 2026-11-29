import 'package:flutter/material.dart';

import '../../core/shared/themes/themes.dart';
import '../../core/shared/widgets/widgets.dart';

/// Botão contornado sobre a foto do estádio ("Entrar" nas boas-vindas):
/// pílula de 56 dp com borda `escuro/texto` a 45%.
class BotaoContornadoFoto extends StatelessWidget {
  const BotaoContornadoFoto({
    super.key,
    required this.rotulo,
    required this.icone,
    required this.onPressed,
  });

  final String rotulo;
  final FutLikeIcone icone;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        foregroundColor: FutLikeDarkColors.texto,
        minimumSize: const Size.fromHeight(FutLikeSizes.botao),
        side: const BorderSide(
          color: FutLikeDarkColors.bordaContorno,
          width: 1.5,
        ),
        shape: const StadiumBorder(),
        textStyle: FutLikeDarkFonts.botaoGrande,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          FutLikeIcon(icone),
          const SizedBox(width: FutLikeSpaces.s12),
          Text(rotulo),
        ],
      ),
    );
  }
}
