import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../data/models/atributo.dart';
import '../../core/shared/themes/themes.dart';
import '../../core/shared/widgets/widgets.dart';
import '../view_models/distribuir_pontos_view_model.dart';
import '../widgets/banco_de_pontos.dart';
import '../widgets/linha_distribuir_atributo.dart';

/// Distribuir pontos (Figma: E10). Os pontos vêm de treinos e hábitos; o
/// atleta escolhe em que atributos colocá-los e confirma.
class DistribuirPontosScreen extends ConsumerWidget {
  const DistribuirPontosScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(distribuirPontosViewModelProvider, (anterior, proximo) {
      final estado = proximo.valueOrNull;
      if (estado == null) return;
      final mensagem = ScaffoldMessenger.of(context);
      if (estado.erro != null && estado.erro != anterior?.valueOrNull?.erro) {
        mensagem.showSnackBar(SnackBar(content: Text(estado.erro!)));
      }
      if (estado.concluido && !(anterior?.valueOrNull?.concluido ?? false)) {
        mensagem.showSnackBar(
          const SnackBar(content: Text('Pontos distribuídos.')),
        );
        if (context.canPop()) context.pop();
      }
    });

    final asyncEstado = ref.watch(distribuirPontosViewModelProvider);
    final viewModel = ref.read(distribuirPontosViewModelProvider.notifier);

    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            BarraSuperiorAcao(
              inicio: 'DISTRIBUIR ',
              destaque: 'PONTOS',
              icone: FutLikeIcone.voltar,
              rotuloAcao: 'Voltar',
              onAcao: () => context.canPop() ? context.pop() : null,
            ),
            Expanded(
              child: asyncEstado.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (_, _) => _Erro(
                  onTentar: () {
                    ref.invalidate(distribuirPontosViewModelProvider);
                  },
                ),
                data: (estado) =>
                    _Conteudo(estado: estado, viewModel: viewModel),
              ),
            ),
            if (asyncEstado.valueOrNull case final estado?)
              _Rodape(estado: estado, viewModel: viewModel),
          ],
        ),
      ),
    );
  }
}

class _Conteudo extends StatelessWidget {
  const _Conteudo({required this.estado, required this.viewModel});

  final EstadoDistribuicao estado;
  final DistribuirPontosViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(
        horizontal: FutLikeSpaces.margemTela,
        vertical: FutLikeSpaces.s12,
      ),
      children: [
        Text(
          'Pontos vêm dos seus treinos e hábitos. Nível não se compra.',
          style: FutLikeDarkFonts.auxiliar.copyWith(
            color: FutLikeDarkColors.textoSuave,
          ),
        ),
        const SizedBox(height: FutLikeSpaces.s16),
        BancoDePontos(total: estado.pontosLivres, restantes: estado.restantes),
        const SizedBox(height: FutLikeSpaces.s16),
        CartaoSuperficie(
          padding: const EdgeInsets.only(
            left: FutLikeSpaces.s12,
            right: FutLikeSpaces.s8,
            top: FutLikeSpaces.s6,
            bottom: FutLikeSpaces.s6,
          ),
          child: Column(
            children: [
              for (final atributo in Atributo.values) ...[
                if (atributo != Atributo.values.first) const Divider(),
                LinhaDistribuirAtributo(
                  atributo: atributo,
                  valor: estado.atributos[atributo] ?? 0,
                  ganho: estado.ganhoDe(atributo),
                  onTirar: estado.podeTirar(atributo)
                      ? () => viewModel.tirar(atributo)
                      : null,
                  onColocar: estado.podeColocar()
                      ? () => viewModel.colocar(atributo)
                      : null,
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _Rodape extends StatelessWidget {
  const _Rodape({required this.estado, required this.viewModel});

  final EstadoDistribuicao estado;
  final DistribuirPontosViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    final pontos = estado.usados == 1 ? 'PONTO' : 'PONTOS';
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        FutLikeSpaces.margemTela,
        FutLikeSpaces.s8,
        FutLikeSpaces.margemTela,
        FutLikeSpaces.s16,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          BotaoPrimario(
            rotulo: estado.usados == 0
                ? 'CONFIRMAR PONTOS'
                : 'CONFIRMAR ${estado.usados} $pontos',
            carregando: estado.salvando,
            onPressed: estado.podeConfirmar ? viewModel.confirmar : null,
          ),
          const SizedBox(height: FutLikeSpaces.s2),
          BotaoTexto(
            rotulo: 'Desfazer escolhas',
            onPressed: estado.usados > 0 ? viewModel.desfazer : null,
          ),
        ],
      ),
    );
  }
}

class _Erro extends StatelessWidget {
  const _Erro({required this.onTentar});

  final VoidCallback onTentar;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(FutLikeSpaces.s24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Não foi possível carregar seus pontos.',
              textAlign: TextAlign.center,
              style: FutLikeDarkFonts.corpo.copyWith(
                color: FutLikeDarkColors.texto,
              ),
            ),
            const SizedBox(height: FutLikeSpaces.s8),
            BotaoTexto(
              rotulo: 'Tentar de novo',
              cor: FutLikeDarkColors.neon,
              onPressed: onTentar,
            ),
          ],
        ),
      ),
    );
  }
}
