import 'package:oneklik/core/services/http.service.dart';
import 'package:oneklik/modules/dashboard/controllers/dashboard_controller.dart';
import 'package:get/get.dart';
import 'package:oneklik/modules/dashboard/controllers/home_list_controller.dart';
import 'package:oneklik/modules/dashboard/controllers/pusdiklat_home_controller.dart';
import 'package:oneklik/remote/datasources/banner_datasource.dart';
import 'package:oneklik/remote/repositories/banner_repository.dart';

class DashboardBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DashboardController>(() => DashboardController());
    Get.lazyPut<HomeListController>(() => HomeListController());
    Get.lazyPut<PusdiklatHomeController>(() => PusdiklatHomeController());
    Get.lazyPut<BannerDatasource>(() => BannerDatasource(Get.find()));
    Get.lazyPut<BannerRepository>(() => BannerRepository(Get.find()));
  }
}
