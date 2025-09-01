import 'package:get/get.dart';

class HomeListController extends GetxController {

  final arguments = Get.arguments;
  RxString pageTitle = "".obs;
  RxBool isProgramTerkini = false.obs;

  @override
  void onInit() {

    if(arguments['pageTitle'] != null) {
      pageTitle.value = arguments['pageTitle'];
      pageTitle.value == 'Program Terkini' ? isProgramTerkini.value = true : isProgramTerkini.value = false;
    }
    super.onInit();
  }

}