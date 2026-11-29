import 'package:flutter/material.dart';

import '../../../data/models/atributo.dart';
import '../../core/shared/themes/themes.dart';
import '../../core/shared/widgets/widgets.dart';
import 'icone_atributo.dart';

/// Linha de um atributo em "Distribuir pontos" (E10): ícone, nome, valor,
/// ganho pendente ("+1") e os botões de tirar e colocar.
class LinhaDistribuirAtributo extends StatelessWidget {
  const LinhaDistribuirAtributo({
    super.key,
    required this.atributo,
    required this.valor,
    required this.ganho,
    required this.onTirar,
    required this.onColocar,
  });

  final Atributo atributo;
  final int valor;
  final int ganho;

  /// Nulo quando não há ponto desta sessão para tirar.
  final VoidCallback? onTirar;

  /// Nulo quando o banco de pontos acabou.
  final VoidCallback? onColocar;

  static const _larguraGanho = 30.0;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: FutLikeSizes.linhaAtributo,
      child: Row(
        children: [
          FutLikeIcon(
            iconeDoAtributo(atributo),
            tamanho: FutLikeSizes.iconePequeno,
            cor: FutLikeDarkColors.neon,
          ),
          const SizedBox(width: FutLikeSpaces.s8),
          Expanded(
            child: Text(
              atributo.nome,
              style: FutLikeDarkFonts.nomeAtributo.copyWith(
                color: FutLikeDarkColors.texto,
              ),
            ),
          ),
          Text(
            '$valor',
            style: FutLikeDarkFonts.valorAtributo.copyWith(
              color: FutLikeDarkColors.texto,
            ),
          ),
          const SizedBox(width: FutLikeSpaces.s8),
          SizedBox(
            width: _larguraGanho,
            child: ganho > 0
                ? Text(
                    '+$ganho',
                    style: FutLikeDarkFonts.ganhoAtributo.copyWith(
                      color: FutLikeDarkColors.neon,
                    ),
                  )
                : null,
          ),
          const SizedBox(width: FutLikeSpaces.s8),
          _BotaoRedondo(
            icone: FutLikeIcone.menos,
            rotulo: 'Tirar ponto de ${atributo.nome}',
            corAtiva: FutLikeDarkColors.textoSuave,
            corIcone: FutLikeDarkColors.texto,
            onPressed: onTirar,
          ),
          const SizedBox(width: FutLikeSpaces.s8),
          _BotaoRedondo(
            icone: FutLikeIcone.adicionar,
            rotulo: 'Colocar ponto em ${atributo.nome}',
            corAtiva: FutLikeDarkColors.neon,
            corIcone: FutLikeDarkColors.neon,
            onPressed: onColocar,
          ),
        ],
      ),
    );
  }
}

/// Botão redondo de 40 dp com borda; apagado quando desabilitado.
class _BotaoRedondo extends StatelessWidget {
  const _BotaoRedondo({
    required this.icone,
    required this.rotulo,
    required this.corAtiva,
    required this.corIcone,
    required this.onPressed,
  });

  final FutLikeIcone icone;
  final String rotulo;
  final Color corAtiva;
  final Color corIcone;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final habilitado = onPressed != null;
    return Semantics(
      button: true,
      enabled: habilitado,
      label: rotulo,
      excludeSemantics: true,
      child: InkResponse(
        onTap: onPressed,
        radius: FutLikeSpaces.alvoToque / 2,
        child: Container(
          width: FutLikeSizes.botaoMedio,
          height: FutLikeSizes.botaoMedio,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: habilitado ? corAtiva : FutLikeDarkColors.borda,
              width: 1.5,
            ),
          ),
          child: FutLikeIcon(
            icone,
            tamanho: FutLikeSizes.iconePequeno,
            cor: habilitado ? corIcone : FutLikeDarkColors.borda,
          ),
        ),
      ),
    );
  }
}
