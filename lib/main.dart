import 'package:flutter/material.dart';
import 'package:sakuga_vfx/fx/squashy.dart';

import 'services/scrcpy_service_stub.dart'
    if (dart.library.js_interop) 'services/scrcpy_web_service.dart';
import 'services/settings_service_stub.dart'
    if (dart.library.js_interop) 'services/settings_web_service.dart';
import 'theme/app_theme.dart';
import 'viewmodels/locale_controller.dart';
import 'viewmodels/theme_controller.dart';
import 'widgets/scrcpy_web_widget.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  bootstrapScrcpyService();
  bootstrapSettings();
  final localeController = LocaleController();
  runApp(
    ScrcpyWebApp(
      themeController: ThemeController(settings: localeController.settings),
      localeController: localeController,
    ),
  );
}

class ScrcpyWebApp extends StatelessWidget {
  final ThemeController themeController;
  final LocaleController localeController;

  const ScrcpyWebApp({
    super.key,
    required this.themeController,
    required this.localeController,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([themeController, localeController]),
      builder: (context, _) {
        return MaterialApp(
          title: 'Scrcpy Web',
          debugShowCheckedModeBanner: false,
          locale: localeController.locale,
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: supportedLocales,
          localeResolutionCallback: (locale, supported) {
            if (locale == null) return supported.first;
            return supported.firstWhere(
              (l) =>
                  l.languageCode == locale.languageCode ||
                  l.toString() == locale.toString(),
              orElse: () => supported.first,
            );
          },
          themeMode: themeController.mode,
          theme: buildAppTheme(Brightness.light),
          darkTheme: buildAppTheme(Brightness.dark),
          builder: (context, child) => Stack(
            children: [
              ?child,
              // Global sakuga effects canvas (katakana SFX, bursts, rings).
              const SakugaFXOverlay(),
            ],
          ),
          home: ScrcpyWebWidget(
            themeController: themeController,
            localeController: localeController,
          ),
        );
      },
    );
  }
}
