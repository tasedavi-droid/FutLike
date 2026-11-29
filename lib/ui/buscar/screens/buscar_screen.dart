import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/models/atleta.dart';
import '../../core/shared/themes/themes.dart';
import '../../core/shared/widgets/widgets.dart';
import '../view_models/buscar_view_model.dart';
import '../widgets/linha_atleta.dart';

/// Buscar atletas (Figma: E8): campo de busca, filtros, "Do seu clube" e
/// "Vistos recentemente"; com texto ou filtro, mostra os resultados.
class BuscarScreen extends ConsumerWidget {
  const BuscarScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncEstado = ref.watch(buscarViewModelProvider);

    return Scaffold(
      body: SafeArea(
        child: asyncEstado.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (_, _) => Center(
            child: BotaoTexto(
              rotulo: 'Não foi possível carregar. Tentar de novo',
              cor: FutLikeDarkColors.neon,
              onPressed: () => ref.invalidate(buscarViewModelProvider),
            ),
          ),
          data: (estado) => _Busca(
            estado: estado,
            viewModel: ref.read(buscarViewModelProvider.notifier),
          ),
        ),
      ),
    );
  }
}

class _Busca extends StatelessWidget {
  const _Busca({required this.estado, required this.viewModel});

  final EstadoBusca estado;
  final BuscarViewModel viewModel;

  Future<void> _escolherPosicao(BuildContext context) async {
    final escolha = await _escolher<Posicao>(
      context,
      titulo: 'POSIÇÃO',
      opcoes: {for (final p in Posicao.values) p: p.nome},
      atual: estado.posicao,
    );
    if (escolha != null) viewModel.filtrarPosicao(escolha.valor);
  }

  Future<void> _escolherClube(BuildContext context) async {
    final escolha = await _escolher(
      context,
      titulo: 'CLUBE',
      opcoes: {for (final c in estado.clubes) c: c.nome},
      atual: estado.clube,
    );
    if (escolha != null) viewModel.filtrarClube(escolha.valor);
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.only(bottom: FutLikeSpaces.s12),
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(
            FutLikeSpaces.margemTela,
            FutLikeSpaces.s10,
            FutLikeSpaces.margemTela,
            FutLikeSpaces.s6,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'BUSCAR',
                style: FutLikeDarkFonts.tituloTela.copyWith(
                  color: FutLikeDarkColors.texto,
                ),
              ),
              const SizedBox(height: FutLikeSpaces.s10),
              _CampoBusca(onChanged: viewModel.digitar),
            ],
          ),
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(
            horizontal: FutLikeSpaces.margemTela,
            vertical: FutLikeSpaces.s8,
          ),
          child: Row(
            children: [
              ChipOpcao(
                rotulo: estado.posicao?.nome ?? 'Posição',
                selecionado: estado.posicao != null,
                iconeFim: FutLikeIcone.setaBaixo,
                onTap: () => _escolherPosicao(context),
              ),
              const SizedBox(width: FutLikeSpaces.s8),
              ChipOpcao(
                rotulo: estado.categoriaDoAtleta,
                selecionado: estado.categoria != null,
                iconeInicio: estado.categoria != null
                    ? FutLikeIcone.check
                    : null,
                onTap: viewModel.alternarCategoria,
              ),
              const SizedBox(width: FutLikeSpaces.s8),
              ChipOpcao(
                rotulo: estado.clube?.nome ?? 'Clube',
                selecionado: estado.clube != null,
                iconeFim: FutLikeIcone.setaBaixo,
                onTap: () => _escolherClube(context),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: FutLikeSpaces.s12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: estado.emBusca
                ? _resultados()
                : [
                    ..._secao('DO SEU CLUBE', estado.doSeuClube),
                    ..._secao('VISTOS RECENTEMENTE', estado.vistos),
                  ],
          ),
        ),
        const Padding(
          padding: EdgeInsets.fromLTRB(
            FutLikeSpaces.s16,
            FutLikeSpaces.s6,
            FutLikeSpaces.s16,
            0,
          ),
          child: _AvisoPrivacidade(),
        ),
      ],
    );
  }

  List<Widget> _resultados() {
    if (estado.buscando && estado.resultados == null) {
      return const [
        Padding(
          padding: EdgeInsets.all(FutLikeSpaces.s24),
          child: Center(child: CircularProgressIndicator()),
        ),
      ];
    }
    if (estado.erro) {
      return const [_Mensagem('Não foi possível buscar agora. Tente de novo.')];
    }
    final resultados = estado.resultados ?? const <Atleta>[];
    if (resultados.isEmpty) {
      return const [
        _Mensagem('Nenhum atleta encontrado. Confira o nome ou os filtros.'),
      ];
    }
    return _secao('RESULTADOS', resultados);
  }

  List<Widget> _secao(String titulo, List<Atleta> atletas) {
    if (atletas.isEmpty) return const [];
    return [
      Padding(
        padding: const EdgeInsets.only(
          left: FutLikeSpaces.s4,
          top: FutLikeSpaces.s6,
          bottom: FutLikeSpaces.s8,
        ),
        child: Text(
          titulo,
          style: FutLikeDarkFonts.tituloSecao.copyWith(
            color: FutLikeDarkColors.texto,
          ),
        ),
      ),
      for (final atleta in atletas) ...[
        LinhaAtleta(atleta: atleta),
        const SizedBox(height: FutLikeSpaces.s8),
      ],
    ];
  }
}

class _CampoBusca extends StatelessWidget {
  const _CampoBusca({required this.onChanged});

  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    const borda = OutlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(FutLikeRadii.busca)),
      borderSide: BorderSide(color: FutLikeDarkColors.borda, width: 1.5),
    );
    return SizedBox(
      height: FutLikeSizes.busca,
      child: TextField(
        onChanged: onChanged,
        textInputAction: TextInputAction.search,
        style: FutLikeDarkFonts.corpo.copyWith(color: FutLikeDarkColors.texto),
        decoration: InputDecoration(
          hintText: 'Nome do atleta ou clube',
          hintStyle: FutLikeDarkFonts.corpo.copyWith(
            color: FutLikeDarkColors.textoSuave,
          ),
          fillColor: FutLikeDarkColors.superficie,
          contentPadding: EdgeInsets.zero,
          prefixIcon: const Padding(
            padding: EdgeInsets.only(
              left: FutLikeSpaces.s16,
              right: FutLikeSpaces.s12,
            ),
            child: FutLikeIcon(
              FutLikeIcone.buscar,
              cor: FutLikeDarkColors.neon,
            ),
          ),
          prefixIconConstraints: const BoxConstraints(),
          border: borda,
          enabledBorder: borda,
          focusedBorder: borda.copyWith(
            borderSide: const BorderSide(
              color: FutLikeDarkColors.neon,
              width: 1.5,
            ),
          ),
        ),
      ),
    );
  }
}

class _AvisoPrivacidade extends StatelessWidget {
  const _AvisoPrivacidade();

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const FutLikeIcon(
          FutLikeIcone.cadeado,
          tamanho: FutLikeSpaces.s14,
          cor: FutLikeDarkColors.textoSuave,
        ),
        const SizedBox(width: FutLikeSpaces.s8),
        Expanded(
          child: Text(
            'A busca mostra só dados públicos. Atletas sem perfil aprovado '
            'não aparecem.',
            style: FutLikeDarkFonts.legenda.copyWith(
              color: FutLikeDarkColors.textoSuave,
            ),
          ),
        ),
      ],
    );
  }
}

class _Mensagem extends StatelessWidget {
  const _Mensagem(this.texto);

  final String texto;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: FutLikeSpaces.s4,
        vertical: FutLikeSpaces.s16,
      ),
      child: Text(
        texto,
        style: FutLikeDarkFonts.corpo.copyWith(
          color: FutLikeDarkColors.textoSuave,
        ),
      ),
    );
  }
}

/// Escolha feita na folha de opções; [valor] nulo significa "Todos".
class _Escolha<T> {
  const _Escolha(this.valor);

  final T? valor;
}

/// Folha inferior com as opções de um filtro e a opção "Todos".
Future<_Escolha<T>?> _escolher<T>(
  BuildContext context, {
  required String titulo,
  required Map<T, String> opcoes,
  required T? atual,
}) {
  Widget opcao(String rotulo, T? valor) {
    final selecionada = valor == atual;
    return ListTile(
      title: Text(
        rotulo,
        style: FutLikeDarkFonts.rotuloOpcao.copyWith(
          color: selecionada ? FutLikeDarkColors.neon : FutLikeDarkColors.texto,
        ),
      ),
      trailing: selecionada
          ? const FutLikeIcon(FutLikeIcone.check, cor: FutLikeDarkColors.neon)
          : null,
      onTap: () => Navigator.of(context).pop(_Escolha<T>(valor)),
    );
  }

  return showModalBottomSheet<_Escolha<T>>(
    context: context,
    builder: (_) => SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: FutLikeSpaces.margemTela,
            ),
            child: Text(
              titulo,
              style: FutLikeDarkFonts.tituloSecao.copyWith(
                color: FutLikeDarkColors.texto,
              ),
            ),
          ),
          opcao('Todos', null),
          for (final MapEntry(:key, :value) in opcoes.entries)
            opcao(value, key),
        ],
      ),
    ),
  );
}
