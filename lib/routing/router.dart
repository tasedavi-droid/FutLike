// Registro de todas as rotas do app.
//
// Como adicionar uma tela:
//
// 1. Crie o caminho em `Routes` (`routes.dart`).
// 2. Registre a rota na lista `routes` abaixo, apontando para a tela.
// 3. Inclua o caminho na lista do teste `test/routing/router_test.dart`.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'routes.dart';

/// Router do app. Leia com `ref.watch(routerProvider)`.
final routerProvider = Provider<GoRouter>((ref) {
  final router = criarRouter();
  ref.onDispose(router.dispose);
  return router;
});

/// Cria o router. Fica separado do provider para os testes criarem um
/// router próprio.
GoRouter criarRouter({String localInicial = Routes.inicio}) {
  return GoRouter(
    navigatorKey: GlobalKey<NavigatorState>(debugLabel: 'raiz'),
    initialLocation: localInicial,
    routes: [
      // Rota inicial vazia: as telas ainda estão sendo prototipadas no Figma.
      GoRoute(
        path: Routes.inicio,
        builder: (context, state) => const Scaffold(),
      ),
    ],
  );
}
