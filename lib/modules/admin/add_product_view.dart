import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:uuid/uuid.dart';
import 'package:waterdeliveryapp/constants/app_images.dart';
import 'package:waterdeliveryapp/constants/constants.dart';
import 'package:waterdeliveryapp/utils/app_loader.dart';
import 'package:waterdeliveryapp/utils/font_family.dart';
import 'package:waterdeliveryapp/utils/input_validator.dart';
import 'package:waterdeliveryapp/widgets/app_app_bar.dart';
import 'package:waterdeliveryapp/widgets/buttons/primary_button.dart';
import 'package:waterdeliveryapp/widgets/text_fields/app_text_field.dart';
import '../orders/models/product_model.dart';
import '../orders/service/add_product_service.dart';
import 'services/category_service.dart';

class AddProductView extends StatelessWidget {
  AddProductView({super.key});

  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _priceController = TextEditingController();
  final _imageController = TextEditingController();
  final _categoryController = TextEditingController();
  final RxString _selectedCategory = ''.obs;
  final LoadingController _loader = Get.find<LoadingController>();
  final CategoryService _categoryService = CategoryService();
  final RxList<Map<String, String>> _categories = <Map<String, String>>[].obs;
  final RxBool _isGift = false.obs;

  @override
  Widget build(BuildContext context) {
    final bool isDesktop = MediaQuery.of(context).size.width >= 600;

    // Fetch categories when the view is built
    _fetchCategories();

    return Scaffold(
      appBar: const AppAppBar(title: "Add Product"),
      body: SingleChildScrollView(
        child: Center(
          child: Container(
            color: Colors.white,
            width: isDesktop ? 600 : double.infinity,
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: isDesktop ? 40 : 14.0,
                vertical: 20.0,
              ),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    Image.asset(AppImages.appLogo, height: 150.h, width: 150.w),
                    const SizedBox(height: 20),
                    AppTextField.basic(
                      controller: _nameController,
                      heading: "Product Name",
                      hintText: "Enter product name",
                      validator: (value) => AppValidator.validateField(value),
                    ),
                    const SizedBox(height: 20),
                    AppTextField.basic(
                      controller: _descriptionController,
                      heading: "Description",
                      hintText: "Enter product description",
                      maxLines: 3,
                      validator: (value) => AppValidator.validateField(value),
                    ),
                    const SizedBox(height: 20),
                    AppTextField.basic(
                      controller: _priceController,
                      heading: "Price",
                      hintText: "Enter product price",
                      keyboardType: TextInputType.number,
                      validator: (value) => AppValidator.validateField(value),
                    ),
                    const SizedBox(height: 20),
                    AppTextField.basic(
                      controller: _imageController,
                      heading: "Image URL",
                      hintText:
                          "Enter image URL (e.g., https://example.com/image.jpg)",
                      keyboardType: TextInputType.url,
                      validator: (value) => AppValidator.validateField(value),
                    ),
                    const SizedBox(height: 20),
                    Obx(
                      () => DropdownButtonFormField<String>(
                        decoration: InputDecoration(
                          labelText: "Category",
                          labelStyle: const TextStyle(
                            fontFamily: AppFamily.poppinsRegular,
                            color: AppColors.primaryColor,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        value: _selectedCategory.value.isNotEmpty
                            ? _selectedCategory.value
                            : null,
                        items: _categories.map((category) {
                          return DropdownMenuItem<String>(
                            value: category['id'],
                            child: Text(
                              category['name']!,
                              style: const TextStyle(
                                fontFamily: AppFamily.poppinsRegular,
                                fontSize: 14,
                              ),
                            ),
                          );
                        }).toList(),
                        onChanged: (value) {
                          if (value != null) {
                            _selectedCategory.value = value;
                          }
                        },
                        validator: (value) =>
                            value == null ? "Please select a category" : null,
                      ),
                    ),
                    Obx(
                      () => CheckboxListTile(
                        title: const Text("Is Gift Product?"),
                        value: _isGift.value,
                        onChanged: (val) {
                          _isGift.value = val ?? false;
                        },
                      ),
                    ),

                    const SizedBox(height: 30),
                    PrimaryButton(
                      size: const Size(double.infinity, 40),
                      text: _loader.isLoading.value ? '' : "Add Product",
                      onPressed: _loader.isLoading.value
                          ? null
                          : () async {
                              if (_formKey.currentState!.validate()) {
                                final product = Product(
                                  id: const Uuid().v4(),
                                  name: _nameController.text,
                                  description: _descriptionController.text,
                                  image: _imageController.text,
                                  price: double.parse(_priceController.text),
                                  category: _categories.firstWhere(
                                    (cat) =>
                                        cat['id'] == _selectedCategory.value,
                                  )['name']!,
                                  isGift: _isGift.value,
                                  createdAt: DateTime.now(),
                                );
                                await ProductService.createProduct(product);
                                _formKey.currentState!.reset();
                                _nameController.clear();
                                _descriptionController.clear();
                                _imageController.clear();
                                _categoryController.clear();
                                _selectedCategory.value = '';
                              }
                            },
                    ),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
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
    if (_categories.isNotEmpty && _selectedCategory.value.isEmpty) {
      _selectedCategory.value = _categories.first['id']!;
    }
  }
}
