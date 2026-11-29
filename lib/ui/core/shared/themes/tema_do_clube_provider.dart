import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'futlike_club_theme.dart';

/// Tema do clube aplicado ao app inteiro. Trocar o valor recolore todas as
/// telas.
final temaDoClubeProvider = StateProvider<FutLikeClubTheme>(
  (ref) => FutLikeClubTheme.verde,
);
