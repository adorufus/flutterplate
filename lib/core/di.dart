import 'package:oneklik/app_controller.dart';
import 'package:oneklik/core/services/error_handler_service.dart';
import 'package:oneklik/modules/auth/controllers/login_controller.dart';
import 'package:oneklik/modules/dev_settings/controllers/dev_mode_controller.dart';
import 'package:oneklik/remote/datasources/auth_datasource.dart';
import 'package:oneklik/remote/repositories/auth_repository.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:get/get.dart';
import 'package:oneklik/core/services/firebase/firebase_analytic_service.dart';
import 'package:oneklik/core/services/firebase/firebase_notification_service.dart';
import 'package:oneklik/core/services/http.service.dart';
import 'package:oneklik/core/services/local_storage_service.dart';
import 'package:oneklik/core/services/hive_storage_service.dart';
import 'package:oneklik/core/services/secure_storage_service.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hive/hive.dart';
import 'package:path_provider/path_provider.dart';

Future<void> initDependencies() async {
  // Initialize DevModeController first
  final DevModeController devModeController = DevModeController();
  Get.put<DevModeController>(devModeController, permanent: true);
  
  final ErrorHandlerService errorHandlerService = ErrorHandlerService();
  Get.put<ErrorHandlerService>(errorHandlerService, permanent: true);

  //http services - now DevModeController is available
  final httpService = HttpService();
  Get.put<HttpService>(httpService, permanent: true);
  //shared prefs service
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  final localStorageService = LocalStorageService(prefs);
  Get.put<LocalStorageService>(localStorageService, permanent: true);
  
  //initialize Hive
  try {
    final appDocumentDir = await getApplicationDocumentsDirectory();
    Hive.init(appDocumentDir.path);
  } catch (e) {
    print('Error initializing Hive: $e');
    // Continue without Hive if there's an error
  }
  
  //hive storage service
  try {
    final hiveStorageService = HiveStorageService();
    await hiveStorageService.initialize();
    Get.put<HiveStorageService>(hiveStorageService, permanent: true);
  } catch (e) {
    print('Error initializing HiveStorageService: $e');
    // Continue without Hive storage if there's an error
  }
  
  //secure storage service
  try {
    final secureStorageService = SecureStorageService();
    Get.put<SecureStorageService>(secureStorageService, permanent: true);
  } catch (e) {
    print('Error initializing SecureStorageService: $e');
    // Continue without secure storage if there's an error
  }
  
  //analytics service
  final FirebaseAnalytics analytics = FirebaseAnalytics.instance;
  Get.put<FirebaseAnalyticService>(FirebaseAnalyticService(analytics));
  final FirebaseMessaging messaging = FirebaseMessaging.instance;
  Get.put<FirebaseNotificationService>(FirebaseNotificationService(messaging));

  //global datasources
  final AuthDatasource authDatasource = AuthDatasource(httpService);
  Get.put<AuthDatasource>(authDatasource);

  //global repositories
  final AuthRepository authRepository = AuthRepository(authDatasource);
  Get.put<AuthRepository>(authRepository);

  //global controllers
  final AppController appController = AppController();
  Get.put<AppController>(appController);
  final LoginController authController = LoginController(authRepository, appController, devModeController);
  Get.put<LoginController>(authController);
}
