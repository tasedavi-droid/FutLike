import 'package:flutter/material.dart';

import '../../core/shared/themes/themes.dart';
import '../../core/shared/widgets/widgets.dart';

/// Galeria vazia, primeiro uso (D18).
class GaleriaVazia extends StatelessWidget {
  const GaleriaVazia({super.key, required this.onAdicionar});

  final VoidCallback onAdicionar;

  static const ilustracao = 'assets/images/recorte_tecnico_drible.png';

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(FutLikeSpaces.margemTela),
      children: [
        const TituloDuasCores(
          inicio: 'MINHA ',
          destaque: 'GALERIA',
          estilo: FutLikeDarkFonts.tituloTela,
        ),
        Text(
          'Nenhum item ainda',
          style: FutLikeDarkFonts.corpoMedio.copyWith(
            color: FutLikeDarkColors.textoSuave,
          ),
        ),
        const SizedBox(height: FutLikeSpaces.s32),
        Container(
          height: FutLikeSizes.ilustracaoVazio,
          decoration: BoxDecoration(
            color: FutLikeDarkColors.superficie,
            border: Border.all(color: FutLikeDarkColors.borda),
            borderRadius: const BorderRadius.all(
              Radius.circular(FutLikeRadii.cartao),
            ),
          ),
          clipBehavior: Clip.antiAlias,
          child: Image.asset(
            ilustracao,
            fit: BoxFit.fitHeight,
            alignment: Alignment.bottomCenter,
          ),
        ),
        const SizedBox(height: FutLikeSpaces.s32),
        const TituloDuasCores(
          inicio: 'SUA GALERIA ESTÁ ',
          destaque: 'VAZIA',
          estilo: FutLikeDarkFonts.tituloEstadoVazio,
        ),
        const SizedBox(height: FutLikeSpaces.s16),
        Text(
          'Adicione fotos e vídeos de treinos e jogos. Cada item começa '
          'privado, e você escolhe o que vai para o perfil público.',
          style: FutLikeDarkFonts.corpoGrande.copyWith(
            color: FutLikeDarkColors.textoSuave,
          ),
        ),
        const SizedBox(height: FutLikeSpaces.s32),
        BotaoPrimario(
          rotulo: 'ADICIONAR FOTOS E VÍDEOS',
          onPressed: onAdicionar,
        ),
      ],
    );
  }
}
