import 'package:get/get.dart';
import 'package:oneklik/app_controller.dart';

class HomeListController extends GetxController {

  final AppController appController = Get.find<AppController>();

  final arguments = Get.arguments;
  RxString pageTitle = "".obs;
  RxBool isProgramTerkini = false.obs;

  @override
  void onInit() {

    if(arguments['pageTitle'] != null) {
      pageTitle.value = arguments['pageTitle'];
      pageTitle.value == 'Program Terkini' || pageTitle.value.contains("Program") ? isProgramTerkini.value = true : isProgramTerkini.value = false;
    }
    super.onInit();
  }

}