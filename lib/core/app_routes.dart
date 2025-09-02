import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:oneklik/modules/auth/bindings.dart';
import 'package:oneklik/modules/auth/views/login_view.dart';
import 'package:oneklik/modules/dashboard/bindings.dart';
import 'package:oneklik/modules/dashboard/views/dashboard_view.dart';
import 'package:oneklik/modules/dashboard/views/home/detail_diklat_view.dart';
import 'package:oneklik/modules/dashboard/views/home/home_list.dart';
import 'package:oneklik/modules/dev_settings/views/dev_view.dart';

class AppRoutes {
  static String authPath = '/auth';

  static String dashboardPath = '/dashboard';
  static String homeListPath = '/home-list';
  static String detailDiklatPath = '/detail-diklat';

  static String devSettingsPath = '/dev-setting';

  static final pages = [
    //auth
    GetPage(name: authPath, page: () => LoginView(), binding: AuthBindings()),

    //dashboard
    GetPage(
      name: dashboardPath,
      page: () => DashboardView(),
      binding: DashboardBinding(),
    ),
    GetPage(name: homeListPath, page: () => HomeList(), binding: DashboardBinding()),
    GetPage(name: detailDiklatPath, page: () => DetailDiklatView(), binding: DashboardBinding()),

    //dev settings
    GetPage(name: devSettingsPath, page: () => DevView()),
  ];
}
