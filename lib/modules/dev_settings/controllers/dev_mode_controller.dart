import 'package:get/get.dart';
import 'package:oneklik/config/env_config.dart';

class DevModeController extends GetxController {

  RxBool useChucker = false.obs;
  RxBool showChuckerNotification = true.obs;
  RxBool showChuckerOnReleaseMode = false.obs;
  RxBool showFloatingDevTools = false.obs;
  RxBool showDebugInfo = false.obs;
  Rxn<EnvMode> apiEnvironment = Rxn<EnvMode>(EnvMode.prod);

  void setUseChucker(bool value) {
    useChucker.value = value;
    print('DevModeController: useChucker set to $value');
  }

  void setShowChuckerNotification(bool value) {
    showChuckerNotification.value = value;
  }

  void setShowChuckerOnReleaseMode(bool value) {
    showChuckerOnReleaseMode.value = value;
  }

  void setShowFloatingDevTools(bool value) {
    showFloatingDevTools.value = value;
  }

  void setShowDebugInfo(bool value) {
    showDebugInfo.value = value;
  }

  void setApiEnvironment(EnvMode value) {
    apiEnvironment.value = value;
  }


}