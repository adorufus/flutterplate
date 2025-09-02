import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:rxdart/rxdart.dart';

class LocalizationManager extends GetxController {
  static LocalizationManager? _instance;
  static LocalizationManager get instance => _instance ??= LocalizationManager._();

  LocalizationManager._();

  Map<String, dynamic> _localizedStrings = {};

  // RxDart BehaviorSubject for reactive locale changes
  final BehaviorSubject<String> _localeSubject = BehaviorSubject<String>.seeded('en');

  // GetX reactive variable
  final RxString _currentLocale = 'en'.obs;

  // Stream getter for reactive listening
  Stream<String> get localeStream => _localeSubject.stream;

  // Current locale getter
  String get currentLocale => _currentLocale.value;
  RxString get reactiveCurrentLocale => _currentLocale;

  // Supported locales
  static const List<String> supportedLocales = ['en', 'id', 'es', 'fr', 'de'];

  // Initialize with default locale
  Future<void> initialize({String locale = 'en'}) async {
    _currentLocale.value = locale;
    _localeSubject.add(locale);
    await _loadTranslations();
  }

  // Load translations from JSON file
  Future<void> _loadTranslations() async {
    try {
      String jsonString = await rootBundle.loadString('assets/localization/${_currentLocale.value}.json');
      Map<String, dynamic> jsonMap = json.decode(jsonString);
      _localizedStrings = jsonMap;
    } catch (e) {
      // Fallback to English if current locale fails
      if (_currentLocale.value != 'en') {
        try {
          String jsonString = await rootBundle.loadString('assets/localization/en.json');
          Map<String, dynamic> jsonMap = json.decode(jsonString);
          _localizedStrings = jsonMap;
        } catch (e) {
          print('Failed to load translations: $e');
          _localizedStrings = {};
        }
      }
    }
  }

  // Change locale and reload translations
  Future<void> changeLocale(String newLocale) async {
    if (supportedLocales.contains(newLocale)) {
      _currentLocale.value = newLocale;
      _localeSubject.add(newLocale);
      await _loadTranslations();
      update(); // Notify GetX listeners
    }
  }

  // Get translated string
  String translate(String key, {Map<String, dynamic>? params}) {
    String translation = _getNestedTranslation(key) ?? key;

    // Replace parameters if provided
    if (params != null) {
      params.forEach((paramKey, paramValue) {
        translation = translation.replaceAll('{$paramKey}', paramValue.toString());
      });
    }

    return translation;
  }

  // Get nested translation using dot notation (e.g., "common.buttons.save")
  String? _getNestedTranslation(String key) {
    List<String> keys = key.split('.');
    dynamic current = _localizedStrings;

    for (String k in keys) {
      if (current is Map<String, dynamic> && current.containsKey(k)) {
        current = current[k];
      } else {
        return null;
      }
    }

    return current is String ? current : null;
  }

  // Check if translation exists
  bool hasTranslation(String key) {
    return _getNestedTranslation(key) != null;
  }

  // Get all translations for current locale
  Map<String, dynamic> get allTranslations => Map<String, dynamic>.from(_localizedStrings);

  // Dispose method for cleanup
  @override
  void onClose() {
    _localeSubject.close();
    super.onClose();
  }
}