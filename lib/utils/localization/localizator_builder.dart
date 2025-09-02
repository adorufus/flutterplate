import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:oneklik/utils/localization/localization_controller.dart';
import 'package:oneklik/utils/localization/localization_manager.dart';

class LocalizatorBuilder extends StatelessWidget {
  final Widget Function(BuildContext context, String locale) builder;

  const LocalizatorBuilder({
    super.key,
    required this.builder,
  });

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<String>(
      stream: LocalizationManager.instance.localeStream,
      initialData: LocalizationManager.instance.currentLocale,
      builder: (context, snapshot) {
        return builder(context, snapshot.data ?? 'en');
      },
    );
  }
}

// Alternative GetX-based LocalizationBuilder
class GetXLocalizationBuilder extends StatelessWidget {
  final Widget Function(BuildContext context, String locale) builder;

  const GetXLocalizationBuilder({
    Key? key,
    required this.builder,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<LocalizationController>(
      builder: (controller) {
        return builder(context, controller.currentLocale.value);
      },
    );
  }
}

// Obx-based LocalizationBuilder for reactive updates
class ObxLocalizationBuilder extends StatelessWidget {
  final Widget Function(BuildContext context, String locale) builder;

  const ObxLocalizationBuilder({
    Key? key,
    required this.builder,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<LocalizationController>();
    return Obx(() => builder(context, controller.currentLocale.value));
  }
}