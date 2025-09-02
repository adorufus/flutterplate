import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:oneklik/config/env_config.dart';
import 'package:oneklik/modules/dev_settings/controllers/dev_mode_controller.dart';
import 'package:chucker_flutter/chucker_flutter.dart';

class HttpService {
  late final Dio dio;
  final DevModeController devModeController = Get.find<DevModeController>();
  bool _chuckerInterceptorAdded = false;

  HttpService() {
    dio = Dio(
      BaseOptions(
        baseUrl: EnvConfig.getBaseUrl(), // Change to your API base URL
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        headers: {'Content-Type': 'application/json'},
      ),
    );

    // Listen to environment changes and update base URL
    devModeController.apiEnvironment.listen((environment) {
      if (environment != null) {
        dio.options.baseUrl = EnvConfig.getBaseUrl();
        print('HTTP Service: Base URL updated to ${dio.options.baseUrl}');
      }
    });

    // Listen to chucker setting changes
    devModeController.useChucker.listen((useChucker) {
      _updateChuckerInterceptor(useChucker);
    });

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          print('[DIO][REQUEST] => PATH: ${options.path}');
          print('[DIO][REQUEST] => METHOD: ${options.method}');
          print('[DIO][REQUEST] => HEADERS: ${options.headers}');
          print('[DIO][REQUEST] => DATA: ${options.data}');
          return handler.next(options);
        },
        onResponse: (response, handler) {
          print('[DIO][RESPONSE] => PATH: ${response.requestOptions.path}');
          print('[DIO][RESPONSE] => STATUS: ${response.statusCode}');
          print('[DIO][RESPONSE] => DATA: ${response.data}');
          return handler.next(response);
        },
        onError: (DioException e, handler) {
          Get.snackbar("Error", e.message!);
          print('[DIO][ERROR] => PATH: ${e.requestOptions.path}');
          print('[DIO][ERROR] => MESSAGE: ${e.message}');
          print('[DIO][ERROR] => RESPONSE: ${e.response?.data}');
          return handler.next(e);
        },
      ),
    );

    // Initialize chucker interceptor based on current setting
    _updateChuckerInterceptor(devModeController.useChucker.value);
  }

  void _updateChuckerInterceptor(bool useChucker) {
    if (useChucker && !_chuckerInterceptorAdded) {
      dio.interceptors.add(ChuckerDioInterceptor());
      _chuckerInterceptorAdded = true;
      print('HTTP Service: Chucker interceptor added');
    } else if (!useChucker && _chuckerInterceptorAdded) {
      // Remove chucker interceptor
      dio.interceptors.removeWhere((interceptor) => interceptor is ChuckerDioInterceptor);
      _chuckerInterceptorAdded = false;
      print('HTTP Service: Chucker interceptor removed');
    }
  }

  // Method to manually update base URL (useful for testing)
  void updateBaseUrl() {
    final newBaseUrl = EnvConfig.getBaseUrl();
    dio.options.baseUrl = newBaseUrl;
    print('HTTP Service: Base URL manually updated to $newBaseUrl');
  }

  // Method to check chucker interceptor status
  bool isChuckerInterceptorActive() {
    return _chuckerInterceptorAdded;
  }

  // Method to manually toggle chucker interceptor
  void toggleChuckerInterceptor() {
    final newValue = !devModeController.useChucker.value;
    devModeController.setUseChucker(newValue);
    print('HTTP Service: Chucker interceptor toggled to $newValue');
  }
}
