import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class CylinderController extends GetxController {
  RxList<double> cylinderCapacities = <double>[].obs;

  void addCapacity(double value) {
    if (value > 0) {
      cylinderCapacities.add(value);
    }
  }

  void clear() {
    cylinderCapacities.clear();
  }
}
