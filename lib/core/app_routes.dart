import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:oneklik/modules/auth/bindings.dart';
import 'package:oneklik/modules/auth/views/login_view.dart';
import 'package:oneklik/modules/dashboard/bindings.dart';
import 'package:oneklik/modules/dashboard/views/dashboard_view.dart';
import 'package:oneklik/modules/dashboard/views/home_list.dart';

class AppRoutes {
  static String authPath = '/auth';
  static String dashboardPath = '/dashboard';
  static String homeList = '/home-list';

  static final pages = [
    GetPage(name: authPath, page: () => LoginView(), binding: AuthBindings()),
    GetPage(
      name: dashboardPath,
      page: () => DashboardView(),
      binding: DashboardBinding(),
    ),
    GetPage(name: homeList, page: () => HomeList(), binding: DashboardBinding())
  ];
}
