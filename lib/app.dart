import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'routing/router.dart';
import 'ui/core/shared/themes/themes.dart';

/// Raiz do app: tema da direção escura e router.
class FutLikeApp extends ConsumerWidget {
  const FutLikeApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      title: 'FutLike',
      debugShowCheckedModeBanner: false,
      theme: FutLikeTheme.escuro(),
      routerConfig: router,
    );
  }
}
