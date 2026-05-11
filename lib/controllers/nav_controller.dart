import 'package:get/get.dart';

class NavController extends GetxController {
  final RxInt selectedIndex = 1.obs;

  void changeTab(int index) {
    selectedIndex.value = index;
  }
}
