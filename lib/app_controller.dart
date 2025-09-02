import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class AppController extends GetxController {
  RxBool isGuest = true.obs;

  RxBool get getIsGuest => (isGuest.value).obs;

  void setIsGuest(bool value) {
    isGuest.value = value;
  }
}