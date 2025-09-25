import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:waterdeliveryapp/utils/app_loader.dart';

class CategoryService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final LoadingController _loader = Get.find<LoadingController>();
  final String _collection = 'categories';

  // Add a new category
  Future<void> addCategory(String categoryName) async {
    try {
      _loader.show();
      await _firestore.collection(_collection).add({
        'name': categoryName,
        'createdAt': FieldValue.serverTimestamp(),
      });
      Get.snackbar('Success', 'Category added successfully');
    } catch (e) {
      Get.snackbar('Error', 'Failed to add category: $e');
    } finally {
      _loader.hide();
    }
  }

  // Get all categories
  Future<List<String>> getCategories() async {
    try {
      _loader.show();
      final snapshot = await _firestore.collection(_collection).get();
      return snapshot.docs.map((doc) => doc['name'] as String).toList();
    } catch (e) {
      Get.snackbar('Error', 'Failed to fetch categories: $e');
      return [];
    } finally {
      _loader.hide();
    }
  }

  // Update a category
  Future<void> updateCategory(String categoryId, String newName) async {
    try {
      _loader.show();
      await _firestore.collection(_collection).doc(categoryId).update({
        'name': newName,
        'updatedAt': FieldValue.serverTimestamp(),
      });
      Get.snackbar('Success', 'Category updated successfully');
    } catch (e) {
      Get.snackbar('Error', 'Failed to update category: $e');
    } finally {
      _loader.hide();
    }
  }

  // Delete a category
  Future<void> deleteCategory(String categoryId) async {
    try {
      _loader.show();
      await _firestore.collection(_collection).doc(categoryId).delete();
      Get.snackbar('Success', 'Category deleted successfully');
    } catch (e) {
      Get.snackbar('Error', 'Failed to delete category: $e');
    } finally {
      _loader.hide();
    }
  }
}
