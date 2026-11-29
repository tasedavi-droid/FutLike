import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '../../../utils/agora.dart';
import '../../../utils/datas.dart';
import '../../core/shared/themes/themes.dart';
import '../../core/shared/widgets/widgets.dart';
import '../view_models/registrar_sono_view_model.dart';
import '../widgets/campo_selecao.dart';

/// Registrar sono (Figma: D12): a noite, o horário em que dormiu e em que
/// acordou, o total comparado com a meta e os pontos estimados.
class RegistrarSonoScreen extends ConsumerWidget {
  const RegistrarSonoScreen({super.key});

  static const iconeHabito = 'assets/images/habito_sono.svg';

  /// Até onde o seletor de data volta no tempo.
  static const _diasNoPassado = 30;

  void _fechar(BuildContext context) {
    if (context.canPop()) context.pop();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(registrarSonoViewModelProvider, (anterior, proximo) {
      final estado = proximo.valueOrNull;
      if (estado == null) return;
      final mensagem = ScaffoldMessenger.of(context);
      if (estado.erro != null && estado.erro != anterior?.valueOrNull?.erro) {
        mensagem.showSnackBar(SnackBar(content: Text(estado.erro!)));
      }
      if (estado.salvo && !(anterior?.valueOrNull?.salvo ?? false)) {
        mensagem.showSnackBar(
          const SnackBar(content: Text('Sono registrado.')),
        );
        _fechar(context);
      }
    });

    final asyncEstado = ref.watch(registrarSonoViewModelProvider);
    final viewModel = ref.read(registrarSonoViewModelProvider.notifier);

    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            BarraSuperiorAcao(
              inicio: 'REGISTRAR ',
              destaque: 'SONO',
              icone: FutLikeIcone.fechar,
              rotuloAcao: 'Fechar',
              onAcao: () => _fechar(context),
            ),
            Expanded(
              child: asyncEstado.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (_, _) => Center(
                  child: BotaoTexto(
                    rotulo: 'Não foi possível abrir. Tentar de novo',
                    cor: FutLikeDarkColors.neon,
                    onPressed: () =>
                        ref.invalidate(registrarSonoViewModelProvider),
                  ),
                ),
                data: (estado) => _Formulario(
                  estado: estado,
                  onEscolherNoite: () async {
                    final hoje = somenteData(ref.read(agoraProvider)());
                    final dia = await showDatePicker(
                      context: context,
                      initialDate: estado.diaQueAcordou,
                      firstDate: hoje.subtract(
                        const Duration(days: _diasNoPassado),
                      ),
                      lastDate: hoje,
                      helpText: 'Dia em que acordou',
                    );
                    if (dia != null) viewModel.escolherNoite(dia);
                  },
                  onEscolherDormiu: () async {
                    final hora = await _escolherHora(context, estado.dormiu);
                    if (hora != null) viewModel.escolherDormiu(hora);
                  },
                  onEscolherAcordou: () async {
                    final hora = await _escolherHora(context, estado.acordou);
                    if (hora != null) viewModel.escolherAcordou(hora);
                  },
                ),
              ),
            ),
            if (asyncEstado.valueOrNull case final estado?)
              _Rodape(estado: estado, onSalvar: viewModel.salvar),
          ],
        ),
      ),
    );
  }

  Future<Horario?> _escolherHora(BuildContext context, Horario atual) async {
    final hora = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: atual.hora, minute: atual.minuto),
    );
    return hora == null ? null : Horario(hora.hour, hora.minute);
  }
}

class _Formulario extends StatelessWidget {
  const _Formulario({
    required this.estado,
    required this.onEscolherNoite,
    required this.onEscolherDormiu,
    required this.onEscolherAcordou,
  });

  final EstadoSono estado;
  final VoidCallback onEscolherNoite;
  final VoidCallback onEscolherDormiu;
  final VoidCallback onEscolherAcordou;

  String get _noite {
    final dormiu = estado.dormiuAs;
    final acordou = estado.acordouAs;
    if (mesmoDia(dormiu, acordou)) {
      return '${diaDaSemanaCurto(acordou)} ${diaEMes(acordou)}';
    }
    return '${diaDaSemanaCurto(dormiu)} ${dormiu.day} para '
        '${diaDaSemanaCurto(acordou).toLowerCase()} ${diaEMes(acordou)}';
  }

  @override
  Widget build(BuildContext context) {
    final dormiu = duracaoEmHoras(estado.duracao);
    final meta = duracaoEmHoras(estado.meta);

    return ListView(
      padding: const EdgeInsets.symmetric(
        horizontal: FutLikeSpaces.margemTela,
        vertical: FutLikeSpaces.s8,
      ),
      children: [
        CartaoSuperficie(
          padding: const EdgeInsets.all(FutLikeSpaces.s16),
          child: Row(
            children: [
              SvgPicture.asset(
                RegistrarSonoScreen.iconeHabito,
                width: FutLikeSizes.iconeHabito,
                height: FutLikeSizes.iconeHabito,
              ),
              const SizedBox(width: FutLikeSpaces.s16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'NOITE DE SONO',
                      style: FutLikeDarkFonts.tituloResumo.copyWith(
                        color: FutLikeDarkColors.texto,
                      ),
                    ),
                    Text(
                      '$dormiu de sono · meta de $meta',
                      style: FutLikeDarkFonts.corpoMedio.copyWith(
                        color: FutLikeDarkColors.textoSuave,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: FutLikeSpaces.s20),
        CampoSelecao(
          rotulo: 'Noite · dia em que acordou',
          valor: _noite,
          icone: FutLikeIcone.calendarioData,
          onTap: onEscolherNoite,
        ),
        const SizedBox(height: FutLikeSpaces.s12),
        Row(
          children: [
            Expanded(
              child: CampoSelecao(
                rotulo: 'Dormiu às',
                valor: horaCurta(estado.dormiuAs),
                icone: FutLikeIcone.relogio,
                onTap: onEscolherDormiu,
              ),
            ),
            const SizedBox(width: FutLikeSpaces.s8),
            Expanded(
              child: CampoSelecao(
                rotulo: 'Acordou às',
                valor: horaCurta(estado.acordouAs),
                icone: FutLikeIcone.relogio,
                onTap: onEscolherAcordou,
              ),
            ),
          ],
        ),
        const SizedBox(height: FutLikeSpaces.s24),
        _TotalDeSono(estado: estado),
        const SizedBox(height: FutLikeSpaces.s20),
        CampoSelecao(rotulo: 'Sua meta de sono', valor: '$meta por noite'),
      ],
    );
  }
}

class _TotalDeSono extends StatelessWidget {
  const _TotalDeSono({required this.estado});

  final EstadoSono estado;

  static const _alturaDivisoria = 50.0;

  @override
  Widget build(BuildContext context) {
    final faltou = estado.faltouParaMeta;
    final mensagem = faltou == Duration.zero
        ? 'Você bateu a sua meta de sono.'
        : 'Faltou ${duracaoEmHoras(faltou)} para a sua meta. O registro '
              'conta do mesmo jeito.';

    Widget coluna(String rotulo, String valor, Color cor) => Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            rotulo,
            style: FutLikeDarkFonts.rotuloDestaque.copyWith(
              color: FutLikeDarkColors.textoSuave,
            ),
          ),
          Text(
            valor,
            style: FutLikeDarkFonts.numeroResumo.copyWith(color: cor),
          ),
        ],
      ),
    );

    return CartaoSuperficie(
      padding: const EdgeInsets.all(FutLikeSpaces.s14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              coluna(
                'Dormiu',
                duracaoEmHoras(estado.duracao),
                FutLikeDarkColors.neon,
              ),
              Container(
                width: 1,
                height: _alturaDivisoria,
                margin: const EdgeInsets.symmetric(
                  horizontal: FutLikeSpaces.s16,
                ),
                color: FutLikeDarkColors.borda,
              ),
              coluna(
                'Meta',
                duracaoEmHoras(estado.meta),
                FutLikeDarkColors.texto,
              ),
            ],
          ),
          const SizedBox(height: FutLikeSpaces.s12),
          const Divider(),
          const SizedBox(height: FutLikeSpaces.s12),
          Text(
            mensagem,
            style: FutLikeDarkFonts.corpo.copyWith(
              color: FutLikeDarkColors.texto,
            ),
          ),
        ],
      ),
    );
  }
}

class _Rodape extends StatelessWidget {
  const _Rodape({required this.estado, required this.onSalvar});

  final EstadoSono estado;
  final VoidCallback onSalvar;

  static const _alturaDivisoria = 28.0;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: FutLikeDarkColors.superficie,
        border: Border(top: BorderSide(color: FutLikeDarkColors.borda)),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          FutLikeSpaces.margemTela,
          FutLikeSpaces.s8,
          FutLikeSpaces.margemTela,
          FutLikeSpaces.s16,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Text(
                  '+${estado.pontosEstimados}',
                  style: FutLikeDarkFonts.pontosEstimados.copyWith(
                    color: FutLikeDarkColors.neon,
                  ),
                ),
                Container(
                  width: 1,
                  height: _alturaDivisoria,
                  margin: const EdgeInsets.symmetric(
                    horizontal: FutLikeSpaces.s14,
                  ),
                  color: FutLikeDarkColors.borda,
                ),
                Text(
                  'Pontos estimados',
                  style: FutLikeDarkFonts.link.copyWith(
                    color: FutLikeDarkColors.texto,
                  ),
                ),
              ],
            ),
            const SizedBox(height: FutLikeSpaces.s8),
            BotaoPrimario(
              rotulo: 'SALVAR SONO',
              carregando: estado.salvando,
              onPressed: onSalvar,
            ),
          ],
        ),
      ),
    );
  }
}
