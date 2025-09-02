import 'package:chucker_flutter/chucker_flutter.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:oneklik/config/env_config.dart'; // Import EnvConfig
import 'package:oneklik/constants/oneklik_colors.dart';
import 'package:oneklik/core/app_routes.dart';
import 'package:oneklik/core/di.dart';
import 'package:oneklik/core/services/error_handler_service.dart';
import 'package:oneklik/core/services/firebase/firebase_analytic_service.dart';
import 'package:oneklik/core/services/firebase/firebase_notification_service.dart';
import 'package:oneklik/core/services/firebase/firebase_service.dart';
import 'package:oneklik/modules/dev_settings/controllers/dev_mode_controller.dart';

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  print("Handling a background message: ${message.notification!.body}");
}

void main() async {
  try {
    WidgetsFlutterBinding.ensureInitialized();
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ));
    await EnvConfig.load();
    await FirebaseService.init();
    await initDependencies();

    final FirebaseAnalyticService analyticService =
        Get.find<FirebaseAnalyticService>();
    analyticService.logEvent("test_event", parameters: {'debug': "true"});

    final FirebaseNotificationService notificationService =
        Get.find<FirebaseNotificationService>();
    notificationService.initialize();
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

    // final ErrorHandlerService errorHandlerService = Get.find<ErrorHandlerService>();
    // errorHandlerService.initialize(
    //   onLogError: (error) {
    //     print(error);
    //   }
    // );

    runApp(const MyApp());
  } catch (e, stackTrace) {
    print('Error during app initialization: $e');
    print('Stack trace: $stackTrace');
    // Still run the app even if there's an error
    runApp(const MyApp());
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(375, 1354),
      ensureScreenSize: true,
      child: GetMaterialApp(
        title: 'oneklik',
        debugShowCheckedModeBanner: false,
        navigatorObservers: [
          FirebaseAnalyticsObserver(analytics: Get.find<FirebaseAnalyticService>().analytics),
          ChuckerFlutter.navigatorObserver,
        ],
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: OneclickColors.darkBlue),
        ),
        initialRoute: AppRoutes.dashboardPath,
        getPages: AppRoutes.pages,
        builder: (context, child) {
          return Obx(() {
            final devModeController = Get.find<DevModeController>();
            return Stack(
              children: [
                child!,
                if (devModeController.showFloatingDevTools.value) Positioned(
                  bottom: 50.h,
                  right: 50.h,
                  child: FloatingActionButton(
                    onPressed: () {
                      Get.toNamed(AppRoutes.devSettingsPath);
                    },
                    backgroundColor: Colors.green,
                    child: Text("Dev\nTools", textAlign: TextAlign.center, style: TextStyle(color: Colors.white),),
                  ),
                ),
              ],
            );
          });
        },
      ),
    );
  }
}
