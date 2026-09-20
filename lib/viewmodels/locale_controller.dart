import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import '../services/settings_service.dart' show SettingsService;
import '../services/settings_service_stub.dart'
    if (dart.library.js_interop) '../services/settings_web_service.dart';
import '../l10n/generated/app_localizations.dart';

const List<Locale> supportedLocales = [
  Locale('en'),
  Locale('vi'),
];

const List<LocalizationsDelegate> appLocalizationsDelegates = [
  AppLocalizations.delegate,
  GlobalMaterialLocalizations.delegate,
  GlobalWidgetsLocalizations.delegate,
  GlobalCupertinoLocalizations.delegate,
];

class LocaleController extends ChangeNotifier {
  static const String _storageKey = 'scrcpy_locale';

  final SettingsService settings;
  Locale _locale;

  LocaleController({SettingsService? settings})
      : settings = settings ?? settingsService,
        _locale = _resolve(settings ?? settingsService);

  Locale get locale => _locale;

  bool get isVietnamese => _locale == const Locale('vi');

  void setLocale(Locale locale) {
    if (locale == _locale) return;
    _locale = locale;
    settings.setString(_storageKey, locale.toString());
    notifyListeners();
  }

  void toggleLocale() {
    setLocale(
      _locale == const Locale('en')
          ? const Locale('vi')
          : const Locale('en'),
    );
  }

  static Locale _resolve(SettingsService settings) {
    final stored =
        settings.getString(_storageKey) ??
        ui.window.locale.toString();
    final matched = supportedLocales.firstWhere(
      (l) =>
          l.languageCode == stored.split('_').first ||
          l.toString() == stored,
      orElse: () => const Locale('en'),
    );
    return matched;
  }
}
