import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:waterdeliveryapp/constants/constants.dart';
import 'package:waterdeliveryapp/modules/auth/models/user_register_model.dart';
import 'package:waterdeliveryapp/modules/profile/controller/profile_controller.dart';
import 'package:waterdeliveryapp/utils/font_family.dart';
import 'package:waterdeliveryapp/widgets/buttons/primary_button.dart';
import 'package:waterdeliveryapp/widgets/headings/app_heading.dart';
import 'package:waterdeliveryapp/widgets/profile_app_bar.dart';
import 'package:waterdeliveryapp/modules/orders/models/product_model.dart';
import 'package:waterdeliveryapp/modules/orders/service/add_product_service.dart';

import '../../utils/add_to_cart_controller.dart';
import '../../utils/filter_image.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  @override
  Widget build(BuildContext context) {
    final AddToCartController cartController = Get.put(AddToCartController());
    final ProductController productController = Get.put(ProductController());
    final UserController userController = Get.put(UserController());

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: ProfileAppBar(),
      body: Obx(
        () => productController.isLoading.value
            ? const Center(
                child: CircularProgressIndicator(color: AppColors.primaryColor),
              )
            : productController.errorMessage.value.isNotEmpty
            ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      productController.errorMessage.value,
                      style: const TextStyle(
                        fontSize: 16,
                        fontFamily: AppFamily.poppinsRegular,
                        color: Colors.red,
                      ),
                    ),
                    const SizedBox(height: 10),
                    PrimaryButton(
                      size: const Size(150, 40),
                      text: "Retry",
                      onPressed: () => productController.fetchProducts(),
                    ),
                  ],
                ),
              )
            : SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14.0,
                    vertical: 10.0,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const AppHeading(text: "Featured Products"),
                      const SizedBox(height: 10),
                      _buildCarousel(productController, cartController),
                      const SizedBox(height: 20),
                      const AppHeading(text: "Shop Products"),
                      const SizedBox(height: 10),
                      _buildProductGrid(productController, cartController),
                    ],
                  ),
                ),
              ),
      ),
    );
  }

  Widget _buildCarousel(
    ProductController productController,
    AddToCartController cartController,
  ) {
    final featuredProducts = productController.products.take(3).toList();
    final UserController userController = Get.put(UserController());
    return Column(
      children: [
        CarouselSlider(
          options: CarouselOptions(
            height: 200,
            autoPlay: true,
            enlargeCenterPage: true,
            aspectRatio: 16 / 9,
            autoPlayInterval: const Duration(seconds: 3),
            viewportFraction: 0.85,
            onPageChanged: (index, reason) {
              productController.currentCarouselIndex.value = index;
            },
          ),
          items: featuredProducts.isEmpty
              ? [
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 5.0),
                    child: const Center(
                      child: Text(
                        "No featured products available",
                        style: TextStyle(
                          fontSize: 16,
                          fontFamily: AppFamily.poppinsRegular,
                        ),
                      ),
                    ),
                  ),
                ]
              : featuredProducts.map((product) {
                  return Builder(
                    builder: (BuildContext context) {
                      return Container(
                        margin: const EdgeInsets.symmetric(horizontal: 5.0),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.2),
                              spreadRadius: 2,
                              blurRadius: 5,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Stack(
                            children: [
                              CachedNetworkImage(
                                imageUrl: getDriveImageUrl(product.image),
                                fit: BoxFit.contain,

                                width: double.infinity,
                                height: double.infinity,
                                placeholder: (context, url) => const Center(
                                  child: CircularProgressIndicator(
                                    color: AppColors.primaryColor,
                                  ),
                                ),
                                errorWidget: (context, url, error) =>
                                    const Icon(Icons.error, color: Colors.red),
                              ),
                              Positioned(
                                bottom: 0,
                                left: 0,
                                right: 0,
                                child: Container(
                                  padding: const EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [
                                        Colors.black.withOpacity(0.7),
                                        Colors.transparent,
                                      ],
                                      begin: Alignment.bottomCenter,
                                      end: Alignment.topCenter,
                                    ),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        product.name,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                          fontFamily: AppFamily.poppinsSemiBold,
                                        ),
                                      ),
                                      const SizedBox(height: 5),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                }).toList(),
          //  carouselController: productController.carouselController,
        ),
        const SizedBox(height: 10),
        Obx(
          () => Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: featuredProducts.asMap().entries.map((entry) {
              return GestureDetector(
                // onTap: () =>
                //     productController.carouselController.jumpToPage(entry.key),
                child: Container(
                  width: 8.0,
                  height: 8.0,
                  margin: const EdgeInsets.symmetric(horizontal: 4.0),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color:
                        productController.currentCarouselIndex.value ==
                            entry.key
                        ? AppColors.primaryColor
                        : Colors.grey.withOpacity(0.5),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 10),

        userController.user.value?.isClaimed == true
            ? SizedBox.shrink()
            : Obx(() {
                final gift = productController.giftProduct.value;
                if (gift != null) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const AppHeading(text: "Special Gift"),
                      const SizedBox(height: 10),
                      _buildGiftCard(gift, cartController),
                    ],
                  );
                }

                return const SizedBox(); // empty if no gift
              }),
      ],
    );
  }

  Widget _buildProductGrid(
    ProductController productController,
    AddToCartController cartController,
  ) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 0.7,
      ),
      itemCount: productController.products.length,
      itemBuilder: (context, index) {
        final product = productController.products[index];
        return Obx(
          () => GestureDetector(
            // onTap: () {
            //   Get.to(() => GasgoOrderView());
            // },
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.2),
                    spreadRadius: 2,
                    blurRadius: 5,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(12),
                    ),
                    child: CachedNetworkImage(
                      imageUrl: getDriveImageUrl(product.image),
                      height: 120,
                      width: double.infinity,
                      fit: BoxFit.contain,
                      placeholder: (context, url) => const Center(
                        child: CircularProgressIndicator(
                          color: AppColors.primaryColor,
                        ),
                      ),
                      errorWidget: (context, url, error) =>
                          const Icon(Icons.error, color: Colors.red),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          product.name,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            fontFamily: AppFamily.poppinsSemiBold,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),

                        SizedBox(
                          height: 30,
                          child: Text(
                            product.description,

                            style: TextStyle(
                              fontSize: 10,
                              overflow: TextOverflow.ellipsis,

                              fontFamily: AppFamily.poppinsSemiBold,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          "Rs. ${product.price.toStringAsFixed(1)}",
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.primaryColor,
                            fontFamily: AppFamily.poppinsRegular,
                          ),
                        ),
                        const SizedBox(height: 8),
                        PrimaryButton(
                          size: const Size(double.infinity, 30),
                          text: cartController.savedItems.contains(product.id)
                              ? "Remove from Cart"
                              : "Add to Cart",
                          onPressed: () {
                            cartController.toggleItem(
                              product.id,
                              product
                                  .category, // res_id not available in Product class
                              product.name,
                              product.price,
                              product.description,
                              product.image,
                              false,
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

Widget _buildGiftCard(Product gift, AddToCartController cartController) {
  final UserController userController = Get.put(UserController());
  return Container(
    margin: const EdgeInsets.only(bottom: 20),
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      boxShadow: [
        BoxShadow(
          color: Colors.grey.withOpacity(0.2),
          blurRadius: 5,
          offset: const Offset(0, 3),
        ),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CachedNetworkImage(
          imageUrl: getDriveImageUrl(gift.image),
          height: 150,
          width: double.infinity,
          fit: BoxFit.contain,
        ),
        const SizedBox(height: 10),
        Text(
          "🎁 Free Gift Just for You!",
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        Text(
          gift.name,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),
        Text(
          gift.description,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontSize: 12),
        ),
        const SizedBox(height: 8),
        PrimaryButton(
          size: const Size(double.infinity, 40),
          text: "Claim Gift",
          onPressed: () {
            cartController
                .toggleItem(
                  gift.id,
                  gift.category,
                  gift.name,
                  0,
                  gift.description,
                  gift.image,
                  true,
                )
                .then((value) async {
                  await userController.updateIsClaimed(true);
                });
          },
        ),
      ],
    ),
  );
}

class ProductController extends GetxController {
  final RxInt currentCarouselIndex = 0.obs;
  final CarouselController carouselController = CarouselController();
  final RxList<Product> products = <Product>[].obs;
  final RxBool isLoading = true.obs;
  final RxString errorMessage = ''.obs;

  // Gift product (only one)
  final Rx<Product?> giftProduct = Rx<Product?>(null);

  @override
  void onInit() {
    super.onInit();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      fetchProducts();
      fetchGiftProduct();
    });
  }

  Future<void> fetchProducts() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final fetchedProducts = await ProductService.getProducts();

      // ✅ Filter only where isGift == false
      final filteredProducts = fetchedProducts
          .where((p) => p.isGift == false)
          .toList();

      products.assignAll(filteredProducts);
    } catch (e) {
      errorMessage.value = "Failed to load products: $e";
    } finally {
      isLoading.value = false;
    }
  }


  Future<void> fetchGiftProduct() async {
    try {
      final fetchedGift = await ProductService.getGiftProduct();
      giftProduct.value = fetchedGift;
    } catch (e) {
      debugPrint("Error fetching gift product: $e");
    }
  }
}
