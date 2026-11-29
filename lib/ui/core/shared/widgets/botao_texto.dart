import 'package:flutter/material.dart';

import '../themes/themes.dart';

/// Botão só de texto, com área de toque de 48 dp ("Desfazer escolhas",
/// "Excluir").
class BotaoTexto extends StatelessWidget {
  const BotaoTexto({
    super.key,
    required this.rotulo,
    required this.onPressed,
    this.cor = FutLikeDarkColors.texto,
    this.estilo = FutLikeDarkFonts.link,
  });

  final String rotulo;
  final VoidCallback? onPressed;
  final Color cor;
  final TextStyle estilo;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        foregroundColor: cor,
        minimumSize: const Size.fromHeight(FutLikeSpaces.alvoToque),
        textStyle: estilo,
      ),
      child: Text(rotulo),
    );
  }
}
