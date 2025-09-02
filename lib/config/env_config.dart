import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get/get.dart';
import 'package:oneklik/modules/dev_settings/controllers/dev_mode_controller.dart';

enum EnvMode {
  prod,
  dev,
  mock
}

class EnvConfig {
  static String get prodUrl => dotenv.env['PROD_URL'] ?? 'https://default.api.com/';
  static String get devUrl => dotenv.env['DEV_URL'] ?? 'https://dev.api.com/';
  static String get mockUrl => dotenv.env['MOCK_URL'] ?? 'https://mock.api.com/';

  // Add more environment variables here
  // static String get someOtherKey => dotenv.env['SOME_OTHER_KEY'] ?? 'default_value';

  static Future<void> load() async {
    await dotenv.load(fileName: ".env");
    print('EnvConfig: Environment variables loaded');
    print('EnvConfig: PROD_URL = ${dotenv.env['PROD_URL']}');
    print('EnvConfig: DEV_URL = ${dotenv.env['DEV_URL']}');
    print('EnvConfig: MOCK_URL = ${dotenv.env['MOCK_URL']}');
  }

  static String getBaseUrl() {
    print('EnvConfig: Getting base URL...');
    print('EnvConfig: PROD_URL from env = ${dotenv.env['PROD_URL']}');
    print('EnvConfig: DEV_URL from env = ${dotenv.env['DEV_URL']}');
    print('EnvConfig: MOCK_URL from env = ${dotenv.env['MOCK_URL']}');
    
    try {
      final devModeController = Get.find<DevModeController>();
      final environment = devModeController.apiEnvironment.value;
      
      print('Current API Environment: $environment');
      
      switch (environment) {
        case EnvMode.prod:
          final url = prodUrl;
          print('EnvConfig: Returning PROD_URL = $url');
          return url;
        case EnvMode.dev:
          final url = devUrl;
          print('EnvConfig: Returning DEV_URL = $url');
          return url;
        case EnvMode.mock:
          final url = mockUrl;
          print('EnvConfig: Returning MOCK_URL = $url');
          return url;
        default:
          final url = prodUrl;
          print('EnvConfig: Returning default PROD_URL = $url');
          return url; // Default to production URL
      }
    } catch (e) {
      print('DevModeController not found, using default production URL: $e');
      final url = prodUrl;
      print('EnvConfig: Returning fallback PROD_URL = $url');
      return url; // Default to production URL if controller not found
    }
  }
}
