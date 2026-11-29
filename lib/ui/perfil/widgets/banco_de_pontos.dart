import 'package:flutter/material.dart';

import '../../core/shared/themes/themes.dart';
import '../../core/shared/widgets/widgets.dart';

/// Cartão "BANCO DE PONTOS" (E10): uma célula por ponto livre; as livres
/// em degradê neon e as já escolhidas como "usado".
class BancoDePontos extends StatelessWidget {
  const BancoDePontos({
    super.key,
    required this.total,
    required this.restantes,
  });

  final int total;
  final int restantes;

  @override
  Widget build(BuildContext context) {
    return CartaoSuperficie(
      padding: const EdgeInsets.symmetric(
        horizontal: FutLikeSpaces.s16,
        vertical: FutLikeSpaces.s14,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'BANCO DE PONTOS',
                  style: FutLikeDarkFonts.tituloSecao.copyWith(
                    color: FutLikeDarkColors.texto,
                  ),
                ),
              ),
              Text(
                '$restantes de $total livres',
                style: FutLikeDarkFonts.rotuloDestaque.copyWith(
                  color: FutLikeDarkColors.neon,
                ),
              ),
            ],
          ),
          if (total > 0) ...[
            const SizedBox(height: FutLikeSpaces.s10),
            Row(
              children: [
                for (var i = 0; i < total; i++) ...[
                  if (i > 0) const SizedBox(width: FutLikeSpaces.s6),
                  Expanded(child: _Celula(livre: i < restantes)),
                ],
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _Celula extends StatelessWidget {
  const _Celula({required this.livre});

  final bool livre;

  static const _raio = BorderRadius.all(Radius.circular(FutLikeRadii.celula));

  @override
  Widget build(BuildContext context) {
    return Container(
      height: FutLikeSizes.chip,
      alignment: Alignment.center,
      decoration: livre
          ? const BoxDecoration(
              gradient: FutLikeDarkColors.gradienteNeon,
              borderRadius: _raio,
            )
          : BoxDecoration(
              color: FutLikeDarkColors.fundo,
              border: Border.all(color: FutLikeDarkColors.borda),
              borderRadius: _raio,
            ),
      child: livre
          ? null
          : Text(
              'usado',
              style: FutLikeDarkFonts.celulaPonto.copyWith(
                color: FutLikeDarkColors.textoSuave,
              ),
            ),
    );
  }
}
