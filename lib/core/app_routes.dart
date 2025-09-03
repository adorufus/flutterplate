import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:oneklik/modules/auth/bindings.dart';
import 'package:oneklik/modules/auth/views/login_view.dart';
import 'package:oneklik/modules/auth/views/register_view.dart';
import 'package:oneklik/modules/dashboard/bindings.dart';
import 'package:oneklik/modules/dashboard/views/dashboard_view.dart';
import 'package:oneklik/modules/dashboard/views/home/detail_diklat_view.dart';
import 'package:oneklik/modules/dashboard/views/home/home_list_view.dart';
import 'package:oneklik/modules/dashboard/views/home/pusdiklat/pusdiklat_detail_view.dart';
import 'package:oneklik/modules/dashboard/views/home/pusdiklat/pusdiklat_home_view.dart';
import 'package:oneklik/modules/dev_settings/views/dev_view.dart';

class AppRoutes {
  static String authPath = '/auth';
  static String registerPath = '/register';

  static String dashboardPath = '/dashboard';
  static String homeListPath = '/home-list';
  static String detailDiklatPath = '/detail-diklat';
  static String pusdiklatHomePath = '/pusdiklat-home';
  static String pusdiklatDetailPath = '/pusdiklat-detail';

  static String devSettingsPath = '/dev-setting';

  static final pages = [
    //auth
    GetPage(name: authPath, page: () => LoginView(), binding: AuthBindings()),
    GetPage(name: registerPath, page: () => RegisterView(), binding: AuthBindings()),

    //dashboard
    GetPage(
      name: dashboardPath,
      page: () => DashboardView(),
      binding: DashboardBinding(),
    ),
    GetPage(name: homeListPath, page: () => HomeList(), binding: DashboardBinding()),
    GetPage(name: detailDiklatPath, page: () => DetailDiklatView(), binding: DashboardBinding()),
    GetPage(name: pusdiklatHomePath, page: () => PusdiklatHomeView(), binding: DashboardBinding()),
    GetPage(name: pusdiklatDetailPath, page: () => PusdiklatDetailView(), binding: DashboardBinding()),
    //dev settings
    GetPage(name: devSettingsPath, page: () => DevView()),
  ];
}
