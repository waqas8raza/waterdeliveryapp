import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

abstract class SharedPrefKey {
  static const String phone = 'phone';
  static const String isVerified = 'isVerified';
  static const String lat = 'lat';
  static const String userId = 'userId';
  static const String city = 'city';
  static const String lon = 'lon';
  static const String userName = 'userName';
  static const String resId = 'resId';
  static const String userToken = 'userToken';
  static const String hotelLon = 'hotelLon';
  static const String hotelLat = 'hotelLat';
  static const String favoriteList = 'favoriteItems';
  static const String selectedAddressIndex = 'selectedAddressIndex';
}

class SharedPrefService {
  static const String keyPrefix = 'water_delivery';
  static SharedPrefService? _instance;
  static SharedPreferences? _pref;

  SharedPrefService._internal();

  static Future<void> _init() async {
    _pref ??= await SharedPreferences.getInstance();
  }

  static Future<SharedPrefService> getInstance() async {
    if (_instance == null) {
      _instance = SharedPrefService._internal();
      await _init();
    }
    return _instance!;
  }

  static Future<void> saveString(String key, String value) async {
    await _init();
    await _pref!.setString(keyPrefix + key, value.toString());
  }

  static Future<String?> getString(String key) async {
    await _init();
    return _pref!.getString(keyPrefix + key.toString());
  }

  static Future<void> saveInt(String key, int value) async {
    await _init();
    await _pref!.setInt(keyPrefix + key, value);
  }

  static Future<int?> getInt(String key) async {
    await _init();
    return _pref!.getInt(keyPrefix + key);
  }

  static Future<void> removeKey(String key) async {
    await _init();
    await _pref!.remove(keyPrefix + key);
  }

  static Future<void> clearAll() async {
    await _init();
    await _pref!.clear();
  }

  static Future<void> addItem(Map<String, dynamic> item) async {
    List<Map<String, dynamic>> items = await getItemList();
    items.add(item);
    await saveItemList(items);
  }

  static Future<bool> isItemSaved(String itemId) async {
    List<Map<String, dynamic>> items = await getItemList();
    return items.any((element) => element["id"] == itemId);
  }

  static Future<void> updateItemQty(String id, int qty) async {
    List<Map<String, dynamic>> items = await getItemList();
    for (var item in items) {
      if (item["id"] == id) {
        item["qty"] = qty;
        break;
      }
    }
    await saveItemList(items);
  }

  static Future<void> saveItemList(List<Map<String, dynamic>> items) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("cartItems", jsonEncode(items));
  }

  static Future<List<Map<String, dynamic>>> getItemList() async {
    final prefs = await SharedPreferences.getInstance();
    String? jsonString = prefs.getString("cartItems");
    if (jsonString == null) return [];
    return List<Map<String, dynamic>>.from(jsonDecode(jsonString));
  }

  static Future<void> removeItem(String id) async {
    List<Map<String, dynamic>> items = await getItemList();
    items.removeWhere((item) => item["id"] == id);
    await saveItemList(items);
  }

  static Future<void> updateItem(Map<String, dynamic> item) async {
    List<Map<String, dynamic>> items = await getItemList();
    final index = items.indexWhere((i) => i["id"] == item["id"]);
    if (index != -1) {
      items[index] = item;
      await saveItemList(items);
    }
  }

  static Future<void> clearString(String key) async {
    await _init();
    await _pref!.remove(keyPrefix + key);
  }

  static Future<void> clearItemList() async {
    await _init();
    await _pref!.remove("cartItems");
  }
}
