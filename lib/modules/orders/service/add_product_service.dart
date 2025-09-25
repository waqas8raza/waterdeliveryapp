import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:waterdeliveryapp/utils/app_loader.dart';

import '../models/product_model.dart';

class ProductService {
  static final _firestore = FirebaseFirestore.instance;
  static final _loader = Get.find<LoadingController>();
  static CollectionReference get _productRef =>
      _firestore.collection('products');

  // Create Product
  static Future<void> createProduct(Product product) async {
    try {
      _loader.show();
      await _productRef.doc(product.id).set(product.toJson());
      Get.snackbar("Success", "Product added successfully");
    } catch (e) {
      Get.snackbar("Error", "Failed to add product: $e");
    } finally {
      _loader.hide();
    }
  }

  // Update Product
  static Future<void> updateProduct(Product product) async {
    try {
      _loader.show();
      await _productRef.doc(product.id).update(product.toJson());
      Get.back();
      Get.snackbar("Success", "Product updated successfully");
    } catch (e) {
      Get.snackbar("Error", "Failed to update product: $e");
    } finally {
      _loader.hide();
    }
  }

  // Delete Product
  static Future<void> deleteProduct(String id) async {
    try {
      _loader.show();
      await _productRef.doc(id).delete();
      Get.snackbar("Success", "Product deleted successfully");
    } catch (e) {
      Get.snackbar("Error", "Failed to delete product: $e");
    } finally {
      _loader.hide();
    }
  }

  static Future<List<Product>> getProducts() async {
    try {
      _loader.show();
      final snapshot = await _productRef
          .orderBy('createdAt', descending: true)
         // .where('isGift', isEqualTo: false) // 👈 newest first
          .get();

      return snapshot.docs
          .map((doc) => Product.fromJson(doc.data() as Map<String, dynamic>))
          .toList();
    } catch (e) {
      print("Error fetching products: $e");
      return [];
    } finally {
      _loader.hide();
    }
  }

  // Get All Products (real-time)
  static Stream<List<Product>> getProductsStream() {
    return _productRef.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return Product.fromJson(doc.data() as Map<String, dynamic>);
      }).toList();
    });
  }

  // Get Single Product
  static Future<Product?> getProductById(String id) async {
    try {
      _loader.show();
      final doc = await _productRef.doc(id).get();
      if (!doc.exists) {
        Get.snackbar("Error", "Product with ID $id not found");
        return null;
      }
      return Product.fromJson(doc.data() as Map<String, dynamic>);
    } catch (e) {
      Get.snackbar("Error", "Failed to fetch product: $e");
      return null;
    } finally {
      _loader.hide();
    }
  }

  static Future<Product?> getGiftProduct() async {
    try {
      final snapshot = await _productRef
          .where("isGift", isEqualTo: true)
          .limit(1)
          .get();
      if (snapshot.docs.isEmpty) return null;
      return Product.fromJson(
        snapshot.docs.first.data() as Map<String, dynamic>,
      );
    } catch (e) {
      log("Error fetching gift product: $e");
      return null;
    }
  }
}
