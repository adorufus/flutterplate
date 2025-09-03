import 'package:get/get.dart';

class PusdiklatHomeController extends GetxController {

  final arguments = Get.arguments;
  RxString pageTitle = "".obs;
  RxString image = "".obs;
  
  @override
  void onInit() {
    if(arguments['pageTitle'] != null) {
      pageTitle.value = arguments['pageTitle'];
    }
    if(arguments['image'] != null) {
      image.value = arguments['image'];
    }
    super.onInit();
  }
} 