import 'package:flutter/material.dart';

import '../themes/themes.dart';
import 'futlike_icon.dart';

/// Botão principal da direção escura (componente "Botão primário · ação"
/// do Figma): pílula de 56 dp com o degradê neon.
///
/// Sem [onPressed], ou com [carregando], o botão fica desabilitado: não
/// responde ao toque e aparece apagado (desabilitado) ou com um indicador
/// de progresso no lugar do rótulo (carregando).
class BotaoPrimario extends StatelessWidget {
  const BotaoPrimario({
    super.key,
    required this.rotulo,
    required this.onPressed,
    this.icone,
    this.carregando = false,
    this.estiloRotulo = FutLikeDarkFonts.botao,
  });

  final String rotulo;
  final VoidCallback? onPressed;

  /// Ícone opcional antes do rótulo (boas-vindas e login).
  final FutLikeIcone? icone;
  final bool carregando;

  /// Estilo do rótulo; os botões grandes da entrada usam
  /// `FutLikeDarkFonts.botaoGrande`.
  final TextStyle estiloRotulo;

  static const _opacidadeDesabilitado = 0.4;
  static const _tamanhoIndicador = 24.0;
  static const _espessuraIndicador = 2.5;

  @override
  Widget build(BuildContext context) {
    final habilitado = onPressed != null && !carregando;

    return Semantics(
      button: true,
      enabled: habilitado,
      label: rotulo,
      excludeSemantics: true,
      child: Opacity(
        opacity: onPressed == null ? _opacidadeDesabilitado : 1,
        child: DecoratedBox(
          decoration: const BoxDecoration(
            gradient: FutLikeDarkColors.gradienteNeon,
            borderRadius: BorderRadius.all(
              Radius.circular(FutLikeRadii.pilula),
            ),
          ),
          child: Material(
            type: MaterialType.transparency,
            child: InkWell(
              onTap: habilitado ? onPressed : null,
              borderRadius: const BorderRadius.all(
                Radius.circular(FutLikeRadii.pilula),
              ),
              child: SizedBox(
                height: FutLikeSizes.botao,
                width: double.infinity,
                child: Center(child: _conteudo()),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _conteudo() {
    if (carregando) {
      return const SizedBox.square(
        dimension: _tamanhoIndicador,
        child: CircularProgressIndicator(
          strokeWidth: _espessuraIndicador,
          color: FutLikeDarkColors.sobreNeon,
        ),
      );
    }
    final texto = Text(
      rotulo,
      style: estiloRotulo.copyWith(color: FutLikeDarkColors.sobreNeon),
      overflow: TextOverflow.ellipsis,
    );
    if (icone == null) return texto;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        FutLikeIcon(icone!, cor: FutLikeDarkColors.sobreNeon),
        const SizedBox(width: FutLikeSpaces.s12),
        Flexible(child: texto),
      ],
    );
  }
}
