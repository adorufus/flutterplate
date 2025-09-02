import 'package:flutter/cupertino.dart';
import 'package:oneklik/utils/localization/localization_manager.dart';

extension Localizator on String {
  String get translate {
    return LocalizationManager.instance.translate(this);
  }

  String translateWith(Map<String, dynamic> params) {
    return LocalizationManager.instance.translate(this, params: params);
  }

  bool get hasTranslation {
    return LocalizationManager.instance.hasTranslation(this);
  }
}

extension LocalizatorContext on BuildContext {
  String translate(String key, {Map<String, dynamic>? params}) {
    return LocalizationManager.instance.translate(key, params: params);
  }

  String get currentLocale => LocalizationManager.instance.currentLocale;

  Future<void> changeLocale(String newLocale) async {
    await LocalizationManager.instance.changeLocale(newLocale);
    // You might want to trigger a rebuild here using a state management solution
  }
}