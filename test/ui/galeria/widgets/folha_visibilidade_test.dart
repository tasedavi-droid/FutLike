import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:futlike/data/repositories/memoria/dados_exemplo.dart';
import 'package:futlike/ui/core/shared/themes/themes.dart';
import 'package:futlike/ui/galeria/widgets/folha_visibilidade.dart';

void main() {
  // "Treino de cones": vídeo privado.
  final item = DadosExemplo.galeriaPietro.firstWhere(
    (i) => i.id == 'treino-de-cones',
  );

  /// Abre a folha e devolve um getter da decisão recebida ao fechar.
  Future<DecisaoVisibilidade? Function()> abrirFolha(
    WidgetTester tester,
  ) async {
    DecisaoVisibilidade? decisao;
    await tester.pumpWidget(
      MaterialApp(
        theme: FutLikeTheme.escuro(),
        home: Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () async =>
                  decisao = await mostrarFolhaVisibilidade(context, item),
              child: const Text('abrir'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('abrir'));
    await tester.pumpAndSettle();
    return () => decisao;
  }

  testWidgets('ligar a chave e fechar sem tocar no botão não decide nada', (
    tester,
  ) async {
    final decisao = await abrirFolha(tester);

    await tester.tap(find.byType(Switch));
    await tester.pumpAndSettle();
    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();

    expect(decisao(), isNull);
  });

  testWidgets('ligar a chave e tocar em PUBLICAR VÍDEO pede para publicar', (
    tester,
  ) async {
    final decisao = await abrirFolha(tester);

    expect(find.text('MANTER VÍDEO PRIVADO'), findsOneWidget);
    await tester.tap(find.byType(Switch));
    await tester.pumpAndSettle();
    await tester.tap(find.text('PUBLICAR VÍDEO'));
    await tester.pumpAndSettle();

    expect(decisao(), isA<SalvarVisibilidade>());
    expect((decisao()! as SalvarVisibilidade).publico, isTrue);
  });
}
