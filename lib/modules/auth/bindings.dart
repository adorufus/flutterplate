import 'package:get/get.dart';
import 'package:oneklik/modules/auth/controllers/register_controller.dart';

class AuthBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RegisterController>(() => RegisterController());
  }
}
