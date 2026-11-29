import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '../../../routing/routes.dart';
import '../../core/shared/themes/themes.dart';
import '../../core/shared/widgets/widgets.dart';
import '../widgets/botao_contornado_foto.dart';

/// Boas-vindas (Figma: E1): foto do estádio, faixas neon, logo e marca, e
/// os caminhos "Crie sua conta" (onboarding) e "Entrar" (login).
class BoasVindasScreen extends StatelessWidget {
  const BoasVindasScreen({super.key});

  static const fundoEstadio = 'assets/images/fundo_estadio.jpg';
  static const faixasNeon = 'assets/images/faixas_neon.svg';

  // Medidas da tela no Figma.
  static const _tamanhoLogo = 150.0;
  static const _espacoLogoMarca = 30.0;
  static const _margemBotoes = 30.0;
  static const _espacoEntreBotoes = 14.0;
  static const _margemInferior = 114.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(fundoEstadio, fit: BoxFit.cover),
          SvgPicture.asset(faixasNeon, fit: BoxFit.fill),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: _margemBotoes),
              child: Column(
                children: [
                  const Spacer(flex: 2),
                  const LogoFutLike(tamanho: _tamanhoLogo),
                  const SizedBox(height: _espacoLogoMarca),
                  const MarcaFutLike(),
                  const Spacer(flex: 3),
                  BotaoPrimario(
                    rotulo: 'Crie sua conta',
                    icone: FutLikeIcone.criarConta,
                    estiloRotulo: FutLikeDarkFonts.botaoGrande,
                    onPressed: () => context.push(Routes.onboarding),
                  ),
                  const SizedBox(height: _espacoEntreBotoes),
                  BotaoContornadoFoto(
                    rotulo: 'Entrar',
                    icone: FutLikeIcone.entrar,
                    onPressed: () => context.push(Routes.login),
                  ),
                  const SizedBox(height: _margemInferior),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
