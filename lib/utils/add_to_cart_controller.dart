import 'package:get/get.dart';
import '../utils/shared_pref.dart';
import 'app_toast.dart';

class AddToCartController extends GetxController {
  var savedItems = <String>{}.obs;
  var savedItemList = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadSavedItems();
  }

  Future<void> loadSavedItems() async {
    List<Map<String, dynamic>> items = await SharedPrefService.getItemList();
    savedItems.addAll(items.map((e) => e["id"].toString()));

    for (var item in items) {
      item["qty"] = item["qty"] ?? 1;
    }

    savedItemList.assignAll(items);
  }

  Future<void> toggleItem(
    String id,
    String resId,
    String name,
    double price,
    String description,
    String image,
    bool isGift,
  ) async {
    if (savedItems.contains(id)) {
      await SharedPrefService.removeItem(id);
      savedItems.remove(id);
      savedItemList.removeWhere((item) => item["id"] == id);
      showToast("Item removed");
    } else {
      Map<String, dynamic> newItem = {
        "pro_category": resId,
        "id": id,
        "name": name,
        "price": price,
        "description": description,
        "image": image,
        "qty": 1,
        "isGift": isGift,
      };

      await SharedPrefService.addItem(newItem);
      savedItems.add(id);
      savedItemList.add(newItem);
      showToast("Item added");
    }

    update();
  }

  Future<void> clearAllSavedItems() async {
    await SharedPrefService.clearItemList();
    savedItems.clear();
    savedItemList.clear();
    showToast("Cart cleared");
    update();
  }

  Future<void> updateQuantity(String id, int newQuantity) async {
    if (newQuantity < 1) return;

    await SharedPrefService.updateItemQty(id, newQuantity);
    final index = savedItemList.indexWhere((item) => item["id"] == id);
    if (index != -1) {
      savedItemList[index]["qty"] = newQuantity;
      savedItemList.refresh();
      showToast("Quantity updated");
      update();
    }
  }
}
