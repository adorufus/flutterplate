import 'package:chucker_flutter/chucker_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:oneklik/components/custom_button.dart';
import 'package:oneklik/config/env_config.dart';
import 'package:oneklik/core/services/http.service.dart';
import 'package:oneklik/modules/dev_settings/controllers/dev_mode_controller.dart';

class DevView extends GetView<DevModeController> {
  const DevView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        appBar: AppBar(title: Text('Developer Settings')),
        body: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              Row(
                children: [
                  Text("Show Floating Dev Tools:"),
                  Expanded(child: SizedBox()),
                  Switch(
                    value: controller.showFloatingDevTools.value,
                    onChanged: (value) {
                      controller.setShowFloatingDevTools(value);
                    },
                  ),
                ],
              ),
              Row(
                children: [
                  Text("Use Chucker Network Inspector:"),
                  Expanded(child: SizedBox()),
                  Switch(
                    value: controller.useChucker.value,
                    onChanged: (value) {
                      controller.setUseChucker(value);
                      if (!value) {
                        ChuckerFlutter.showNotification = false;
                        controller.setShowChuckerNotification(false);
                      }
                    },
                  ),
                ],
              ),
              if (controller.useChucker.value)
                Row(
                  children: [
                    Text("Show Chucker Notification:"),
                    Expanded(child: SizedBox()),
                    Switch(
                      value: controller.showChuckerNotification.value,
                      onChanged: (value) {
                        ChuckerFlutter.showNotification = value;
                        controller.setShowChuckerNotification(value);
                      },
                    ),
                  ],
                ),
              if (controller.useChucker.value)
                Row(
                  children: [
                    Text("Show Chucker On Release Mode:"),
                    Expanded(child: SizedBox()),
                    Switch(
                      value: controller.showChuckerOnReleaseMode.value,
                      onChanged: (value) {
                        ChuckerFlutter.showOnRelease = value;
                        controller.setShowChuckerOnReleaseMode(value);
                      },
                    ),
                  ],
                ),
              if (controller.useChucker.value) ...[
                CustomButton(
                  text: "Open Chucker Inspector Screen",
                  onPressed: () {
                    ChuckerFlutter.showChuckerScreen();
                  },
                ),
                SizedBox(height: 12.h,),
                CustomButton(
                  text: "Check Chucker Status",
                  onPressed: () {
                    final httpService = Get.find<HttpService>();
                    final isActive = httpService.isChuckerInterceptorActive();
                    Get.snackbar(
                      "Chucker Status",
                      "Chucker interceptor is ${isActive ? 'ACTIVE' : 'INACTIVE'}",
                    );
                  },
                ),
                SizedBox(height: 12.h,),
                CustomButton(
                  text: "Test API Call",
                  onPressed: () async {
                    final httpService = Get.find<HttpService>();
                    try {
                      // Make a test API call to see if chucker intercepts it
                      await httpService.dio.get('/test-endpoint');
                    } catch (e) {
                      print('Test API call failed (expected): $e');
                      Get.snackbar(
                        "Test Result",
                        "API call made. Check Chucker if enabled.",
                      );
                    }
                  },
                ),
              ],
              Row(
                children: [
                  Text("Show Debug Info:"),
                  Expanded(child: SizedBox()),
                  Switch(
                    value: controller.showDebugInfo.value,
                    onChanged: (value) {
                      controller.setShowDebugInfo(value);
                    },
                  ),
                ],
              ),
              Row(
                spacing: 15.w,
                children: [
                  Text("Rest API Environment:"),
                  Expanded(child: SizedBox()),
                  DropdownButton<EnvMode>(
                    items: [
                      DropdownMenuItem(
                        value: EnvMode.dev,
                        child: Text('Development'),
                      ),
                      DropdownMenuItem(
                        value: EnvMode.prod,
                        child: Text('Production'),
                      ),
                      DropdownMenuItem(
                        value: EnvMode.mock,
                        child: Text('Mock'),
                      ),
                    ],
                    value: controller.apiEnvironment.value,
                    onChanged: (EnvMode? value) {
                      controller.setApiEnvironment(value ?? EnvMode.prod);
                    },
                  ),
                ],
              ),
              CustomButton(
                text: "Test Base URL Update",
                onPressed: () {
                  final httpService = Get.find<HttpService>();
                  httpService.updateBaseUrl();
                  Get.snackbar(
                    "Info",
                    "Base URL updated. Check console for details.",
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
