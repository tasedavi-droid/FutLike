import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// Registra as licenças OFL das fontes embutidas, para aparecerem na tela de
/// licenças do app.
void registrarLicencasDasFontes() {
  LicenseRegistry.addLicense(() async* {
    yield LicenseEntryWithLineBreaks([
      'Archivo',
    ], await rootBundle.loadString('assets/fonts/OFL-Archivo.txt'));
    yield LicenseEntryWithLineBreaks([
      'Big Shoulders Display',
    ], await rootBundle.loadString('assets/fonts/OFL-BigShoulders.txt'));
    yield LicenseEntryWithLineBreaks([
      'Barlow Condensed',
    ], await rootBundle.loadString('assets/fonts/OFL-BarlowCondensed.txt'));
  });
}
