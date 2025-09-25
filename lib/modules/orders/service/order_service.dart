import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../utils/app_loader.dart';
import '../models/order_model.dart';

class OrderService {
  static final _firestore = FirebaseFirestore.instance;
  static final _auth = FirebaseAuth.instance;
  static final _loader = Get.find<LoadingController>();

  static CollectionReference get _orderRef => _firestore.collection('orders');

  static Future<void> createOrder(OrderModel order) async {
    try {
      _loader.show();
      await _orderRef.add(order.toJson());
      Get.back();
      Get.snackbar("Success", "Order placed successfully");
    } catch (e) {
      Get.snackbar("Error", "Failed to place order");
    } finally {
      _loader.hide();
    }
  }

  static Future<List<OrderModel>> getOrders({
    bool onlyCurrentUser = false,
    String status = 'Pending',
  }) async {
    try {
      QuerySnapshot snapshot;

      if (onlyCurrentUser) {
        final uid = _auth.currentUser?.uid;
        if (uid == null) throw Exception('User not logged in');
        snapshot = await _orderRef
            .where('userId', isEqualTo: uid)
            .where('status', isEqualTo: status)
            .get();
      } else {
        snapshot = await _orderRef.where('status', isEqualTo: status).get();
        log(">>$snapshot");
      }

      return snapshot.docs.map((doc) {
        return OrderModel.fromJson(doc.data() as Map<String, dynamic>, doc.id);
      }).toList();
    } catch (e) {
      log(">>$e");
      return [];
    }
  }

  static Future<bool> updateOrder(String orderId, String newStatus) async {
    try {
      // Query Firestore for the document where 'orderId' matches
      final querySnapshot = await _orderRef
          .where('orderId', isEqualTo: orderId)
          .limit(1)
          .get();

      if (querySnapshot.docs.isEmpty) {
        log("Order with orderId $orderId does not exist");
        return false;
      }

      // Get the actual Firestore doc ID
      final docId = querySnapshot.docs.first.id;

      // Update the order status
      await _orderRef.doc(docId).update({'status': newStatus});
      log("Order $orderId updated to status: $newStatus");

      return true;
    } catch (e) {
      log("Error updating order $orderId: $e");
      return false;
    }
  }

  static Future<bool> deleteOrder(String orderId) async {
    try {
      // Find the document by the 'orderId' field
      final querySnapshot = await _orderRef
          .where('orderId', isEqualTo: orderId)
          .limit(1)
          .get();

      if (querySnapshot.docs.isEmpty) {
        log("Order with orderId $orderId does not exist");
        return false;
      }

      // Get the Firestore doc ID
      final docId = querySnapshot.docs.first.id;

      // Delete the document
      await _orderRef.doc(docId).delete();
      log("Order $orderId deleted");

      return true;
    } catch (e) {
      log("Error deleting order $orderId: $e");
      return false;
    }
  }
}
