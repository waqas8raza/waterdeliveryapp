import 'package:get/get.dart';
import '../model/address_model.dart';
import '../services/address_service.dart';

class AddressController extends GetxController {
  var addresses = <AddressModel>[].obs;
  var isLoading = false.obs;

  var selectedAddress = "".obs;

  @override
  void onInit() {
    super.onInit();
    AddressService.streamAddresses().listen((data) {
      addresses.value = data;
      if (data.isNotEmpty && selectedAddress.value.isEmpty) {
        selectedAddress.value = data.first.address; 
      }
    });
  }

  void selectAddress(String address) {
    selectedAddress.value = address;
  }
  Future<void> addAddress(String address) async {
    await AddressService.addAddress(address);
  }

  Future<void> updateAddress(String id, String newAddress) async {
    await AddressService.updateAddress(id, newAddress);
  }

  Future<void> deleteAddress(String id) async {
    await AddressService.deleteAddress(id);
  }
}
