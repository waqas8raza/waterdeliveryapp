import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:waterdeliveryapp/constants/constants.dart';
import 'package:waterdeliveryapp/utils/app_loader.dart';
import 'package:waterdeliveryapp/utils/font_family.dart';
import 'package:waterdeliveryapp/utils/input_validator.dart';
import 'package:waterdeliveryapp/widgets/buttons/primary_button.dart';
import 'package:waterdeliveryapp/widgets/text_fields/app_text_field.dart';
import 'services/category_service.dart';

class CategoryView extends StatelessWidget {
  CategoryView({super.key});

  final _formKey = GlobalKey<FormState>();
  final _categoryController = TextEditingController();
  final LoadingController _loader = Get.find<LoadingController>();
  final CategoryService _categoryService = CategoryService();
  final RxList<Map<String, String>> _categories = <Map<String, String>>[].obs;

  @override
  Widget build(BuildContext context) {
    final bool isDesktop = MediaQuery.of(context).size.width >= 600;

    // Fetch categories when the view is built
    _fetchCategories();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Manage Categories",
          style: TextStyle(
            fontFamily: AppFamily.poppinsRegular,
            color: AppColors.primaryColor,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Container(
            color: Colors.white,
            width: isDesktop ? 600 : double.infinity,
            padding: EdgeInsets.symmetric(
              horizontal: isDesktop ? 40 : 14.0,
              vertical: 20.0,
            ),
            child: Column(
              children: [
                // Add Category Section
                Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      AppTextField.basic(
                        controller: _categoryController,
                        heading: "Add New Category",
                        hintText: "Enter category name",
                        validator: (value) => AppValidator.validateField(value),
                      ),
                      const SizedBox(height: 20),
                      PrimaryButton(
                        size: const Size(double.infinity, 40),
                        text: _loader.isLoading.value ? '' : "Add Category",
                        onPressed: _loader.isLoading.value
                            ? null
                            : () async {
                                if (_formKey.currentState!.validate()) {
                                  await _categoryService.addCategory(
                                    _categoryController.text,
                                  );
                                  _categoryController.clear();
                                  _fetchCategories(); // Refresh categories
                                }
                              },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 30),
                // Category List Section
                const Text(
                  "Existing Categories",
                  style: TextStyle(
                    fontFamily: AppFamily.poppinsMedium,
                    fontSize: 18,
                    color: AppColors.primaryColor,
                  ),
                ),
                const SizedBox(height: 10),
                Obx(
                  () => _categories.isEmpty
                      ? const Text(
                          "No categories found",
                          style: TextStyle(
                            fontFamily: AppFamily.poppinsRegular,
                            fontSize: 14,
                            color: Colors.grey,
                          ),
                        )
                      : ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: _categories.length,
                          itemBuilder: (context, index) {
                            final category = _categories[index];
                            return ListTile(
                              title: Text(
                                category['name']!,
                                style: const TextStyle(
                                  fontFamily: AppFamily.poppinsRegular,
                                  fontSize: 14,
                                ),
                              ),
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    icon: const Icon(
                                      Icons.edit,
                                      color: AppColors.primaryColor,
                                    ),
                                    onPressed: () =>
                                        _showEditDialog(context, category),
                                  ),
                                  IconButton(
                                    icon: const Icon(
                                      Icons.delete,
                                      color: Colors.red,
                                    ),
                                    onPressed: () =>
                                        _showDeleteDialog(context, category),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Fetch categories from Firestore
  void _fetchCategories() async {
    final snapshot = await FirebaseFirestore.instance
        .collection('categories')
        .get();
    _categories.assignAll(
      snapshot.docs
          .map((doc) => {'id': doc.id, 'name': doc['name'] as String})
          .toList(),
    );
  }

  // Show dialog to edit a category
  void _showEditDialog(BuildContext context, Map<String, String> category) {
    final editController = TextEditingController(text: category['name']);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Edit Category"),
        content: AppTextField.basic(
          controller: editController,
          heading: "Category Name",
          hintText: "Enter new category name",
          validator: (value) => AppValidator.validateField(value),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          PrimaryButton(
            size: const Size(120, 40),
            text: "Update",
            onPressed: () async {
              if (editController.text.isNotEmpty) {
                await _categoryService.updateCategory(
                  category['id']!,
                  editController.text,
                );
                _fetchCategories(); // Refresh categories
                Navigator.pop(context);
              } else {
                Get.snackbar('Error', 'Category name cannot be empty');
              }
            },
          ),
        ],
      ),
    );
  }

  // Show dialog to confirm category deletion
  void _showDeleteDialog(BuildContext context, Map<String, String> category) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Delete Category"),
        content: Text("Are you sure you want to delete '${category['name']}'?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          PrimaryButton(
            size: const Size(120, 40),
            text: "Delete",
            onPressed: () async {
              await _categoryService.deleteCategory(category['id']!);
              _fetchCategories(); // Refresh categories
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }
}
