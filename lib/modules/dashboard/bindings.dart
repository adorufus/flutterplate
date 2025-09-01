import 'package:oneklik/modules/dashboard/controllers/dashboard_controller.dart';
import 'package:get/get.dart';
import 'package:oneklik/modules/dashboard/controllers/home_list_controller.dart';

class DashboardBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DashboardController>(() => DashboardController());
    Get.lazyPut<HomeListController>(() => HomeListController());
  }
}
