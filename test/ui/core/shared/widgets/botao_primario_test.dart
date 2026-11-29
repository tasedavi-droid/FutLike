import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:futlike/ui/core/shared/widgets/widgets.dart';

void main() {
  Future<int> tocarNoBotao(
    WidgetTester tester, {
    required bool carregando,
  }) async {
    var toques = 0;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: BotaoPrimario(
            rotulo: 'SALVAR',
            carregando: carregando,
            onPressed: () => toques++,
          ),
        ),
      ),
    );
    await tester.tap(find.byType(BotaoPrimario));
    await tester.pump();
    return toques;
  }

  testWidgets('chama onPressed ao tocar quando está habilitado', (
    tester,
  ) async {
    expect(await tocarNoBotao(tester, carregando: false), 1);
  });

  testWidgets('não chama onPressed enquanto está carregando', (tester) async {
    expect(await tocarNoBotao(tester, carregando: true), 0);
  });
}
