import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/get_state_manager.dart';

class HomeController extends GetxController {
  RxInt counter = 0.obs;

  void increment() {
    counter++;
  }

  void decrement() {
    counter--;

  }
}
