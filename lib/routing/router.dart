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

import '../ui/buscar/screens/buscar_screen.dart';
import '../ui/entrada/screens/boas_vindas_screen.dart';
import '../ui/galeria/screens/galeria_screen.dart';
import '../ui/meu_dia/screens/registrar_sono_screen.dart';
import '../ui/perfil/screens/distribuir_pontos_screen.dart';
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
      // Sem sessão, o app abre nas boas-vindas.
      GoRoute(
        path: Routes.inicio,
        redirect: (context, state) => Routes.boasVindas,
      ),
      GoRoute(
        path: Routes.boasVindas,
        builder: (context, state) => const BoasVindasScreen(),
      ),
      // Onboarding e login: telas provisórias até as tarefas de cada uma.
      GoRoute(
        path: Routes.onboarding,
        builder: (context, state) => const Scaffold(),
      ),
      GoRoute(
        path: Routes.login,
        builder: (context, state) => const Scaffold(),
      ),
      // Galeria e Buscar entram no shell de navegação (abas) na tarefa da
      // barra de navegação; por enquanto são rotas simples.
      GoRoute(
        path: Routes.galeria,
        builder: (context, state) => const GaleriaScreen(),
      ),
      GoRoute(
        path: Routes.buscar,
        builder: (context, state) => const BuscarScreen(),
      ),
      GoRoute(
        path: Routes.distribuirPontos,
        builder: (context, state) => const DistribuirPontosScreen(),
      ),
      GoRoute(
        path: Routes.registrarSono,
        builder: (context, state) => const RegistrarSonoScreen(),
      ),
    ],
  );
}
