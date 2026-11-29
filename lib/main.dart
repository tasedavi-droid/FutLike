import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app.dart';
import 'config/licencas_fontes.dart';

void main() {
  registrarLicencasDasFontes();
  runApp(const ProviderScope(child: FutLikeApp()));
}
