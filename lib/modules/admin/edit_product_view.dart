import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../widgets/app_app_bar.dart';
import '../../widgets/buttons/primary_button.dart';
import '../../widgets/text_fields/app_text_field.dart';
import '../orders/models/product_model.dart';
import '../orders/service/add_product_service.dart';

class EditProductView extends StatefulWidget {
  final Product product;
  const EditProductView({super.key, required this.product});

  @override
  State<EditProductView> createState() => _EditProductViewState();
}

class _EditProductViewState extends State<EditProductView> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _descController;
  late TextEditingController _priceController;
  late TextEditingController _imageController;
  late TextEditingController _categoryController;
  late bool _isGift;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.product.name);
    _descController = TextEditingController(text: widget.product.description);
    _priceController = TextEditingController(
      text: widget.product.price.toString(),
    );
    _imageController = TextEditingController(text: widget.product.image);
    _categoryController = TextEditingController(text: widget.product.category);
    _isGift = widget.product.isGift;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppAppBar(title: "Edit Product"),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              AppTextField.basic(
                controller: _nameController,
                heading: "Product Name",
                hintText: "Enter product name",
              ),
              const SizedBox(height: 12),
              AppTextField.basic(
                controller: _descController,
                heading: "Description",
                hintText: "Enter description",
                maxLines: 3,
              ),
              const SizedBox(height: 12),
              AppTextField.basic(
                controller: _priceController,
                heading: "Price",
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 12),
              AppTextField.basic(
                controller: _imageController,
                heading: "Image URL",
              ),
              const SizedBox(height: 12),
              AppTextField.basic(
                controller: _categoryController,
                heading: "Category",
              ),
              const SizedBox(height: 12),
              CheckboxListTile(
                title: const Text("Is Gift Item?"),
                value: _isGift,
                onChanged: (val) {
                  setState(() {
                    _isGift = val ?? false;
                  });
                },
              ),
              const SizedBox(height: 20),
              PrimaryButton(
                size: const Size(double.infinity, 40),
                text: "Update Product",
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    final updatedProduct = widget.product.copyWith(
                      name: _nameController.text,
                      description: _descController.text,
                      price: double.tryParse(_priceController.text),
                      image: _imageController.text,
                      category: _categoryController.text,
                      isGift: _isGift,
                    );
                    await ProductService.updateProduct(updatedProduct);
                   
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
