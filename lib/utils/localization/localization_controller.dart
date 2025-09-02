import 'package:get/get.dart';
import 'package:oneklik/utils/localization/localization_manager.dart';

class LocalizationController extends GetxController {
  final LocalizationManager _manager = LocalizationManager.instance;

  // Reactive current locale
  RxString get currentLocale => _manager.reactiveCurrentLocale;

  // Stream for reactive listening
  Stream<String> get localeStream => _manager.localeStream;

  // Initialize localization
  Future<void> initialize({String locale = 'en'}) async {
    await _manager.initialize(locale: locale);
  }

  // Change locale
  Future<void> changeLocale(String newLocale) async {
    await _manager.changeLocale(newLocale);
  }

  // Translate method
  String translate(String key, {Map<String, dynamic>? params}) {
    return _manager.translate(key, params: params);
  }
}