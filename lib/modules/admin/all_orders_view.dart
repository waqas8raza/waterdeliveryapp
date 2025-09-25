import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:waterdeliveryapp/constants/constants.dart';
import 'package:waterdeliveryapp/utils/font_family.dart';
import 'package:waterdeliveryapp/widgets/buttons/primary_button.dart';
import 'package:waterdeliveryapp/widgets/headings/app_heading.dart';
import '../../utils/filter_image.dart';
import '../orders/models/order_model.dart';
import '../orders/models/product_model.dart';
import '../orders/service/add_product_service.dart';
import 'controllers/all_order_controller.dart';

class AllOrdersView extends StatelessWidget {
  const AllOrdersView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AllOrdersController());
    final theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isDesktop = constraints.maxWidth > 600;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(controller, isDesktop, theme),
                Expanded(
                  child: Obx(
                    () => Stack(
                      children: [
                        if (controller.isLoading.value)
                          const Center(
                            child: CircularProgressIndicator(
                              color: AppColors.primaryColor,
                            ),
                          )
                        else if (controller.orders.isEmpty)
                          Center(
                            child: Text(
                              'No orders found',
                              style: theme.textTheme.bodyLarge?.copyWith(
                                fontFamily: AppFamily.poppinsRegular,
                                fontSize: 16,
                                color: Colors.grey[800],
                              ),
                            ),
                          )
                        else
                          _buildOrdersTable(controller, isDesktop, theme),
                        if (controller.isDeleting.value) _buildLoadingOverlay(),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildHeader(
    AllOrdersController controller,
    bool isDesktop,
    ThemeData theme,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 20.0),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const AppHeading(text: "All Orders"),
                const SizedBox(height: 8),
                Obx(
                  () => Wrap(
                    spacing: 8,
                    children: ['Pending', 'Completed', 'Cancelled']
                        .map(
                          (status) => ChoiceChip(
                            label: Text(
                              status,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                fontFamily: AppFamily.poppinsRegular,
                                color: controller.selectedStatus.value == status
                                    ? Colors.white
                                    : Colors.grey[800],
                              ),
                            ),
                            selected: controller.selectedStatus.value == status,
                            onSelected: (selected) {
                              controller.changeStatusFilter(status);
                            },
                            selectedColor: _getStatusColor(status),
                            backgroundColor: Colors.grey[200],
                            labelPadding: const EdgeInsets.symmetric(
                              horizontal: 8,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                        )
                        .toList(),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          PrimaryButton(
            size: const Size(120, 40),
            text: 'Refresh',
            onPressed: controller.fetchOrders,
          ),
        ],
      ),
    );
  }

  Widget _buildOrdersTable(
    AllOrdersController controller,
    bool isDesktop,
    ThemeData theme,
  ) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        columnSpacing: isDesktop ? 40 : 20,
        columns: [
          DataColumn(
            label: Text(
              'Customer',
              style: theme.textTheme.titleSmall?.copyWith(
                fontFamily: AppFamily.poppinsSemiBold,
                color: Colors.grey[800],
              ),
            ),
          ),
          DataColumn(
            label: Text(
              'Qty',
              style: theme.textTheme.titleSmall?.copyWith(
                fontFamily: AppFamily.poppinsSemiBold,
                color: Colors.grey[800],
              ),
            ),
          ),
          DataColumn(
            label: Text(
              'Price',
              style: theme.textTheme.titleSmall?.copyWith(
                fontFamily: AppFamily.poppinsSemiBold,
                color: Colors.grey[800],
              ),
            ),
          ),
          DataColumn(
            label: Text(
              'Order ID',
              style: theme.textTheme.titleSmall?.copyWith(
                fontFamily: AppFamily.poppinsSemiBold,
                color: Colors.grey[800],
              ),
            ),
          ),
          DataColumn(
            label: Text(
              'Status',
              style: theme.textTheme.titleSmall?.copyWith(
                fontFamily: AppFamily.poppinsSemiBold,
                color: Colors.grey[800],
              ),
            ),
          ),
          DataColumn(
            label: Text(
              'Actions',
              style: theme.textTheme.titleSmall?.copyWith(
                fontFamily: AppFamily.poppinsSemiBold,
                color: Colors.grey[800],
              ),
            ),
          ),
        ],
        rows: controller.orders.map((order) {
          final totalQuantity = order.products.fold<int>(
            0,
            (sum, p) => sum + p.quantity,
          );
          return DataRow(
            cells: [
              DataCell(Text(order.user.name, style: _regularTextStyle(theme))),
              DataCell(
                Text(totalQuantity.toString(), style: _regularTextStyle(theme)),
              ),
              DataCell(
                Text(
                  'PKR ${order.price.toStringAsFixed(2)}',
                  style: _regularTextStyle(theme),
                ),
              ),
              DataCell(Text(order.orderId, style: _regularTextStyle(theme))),
              DataCell(
                DropdownButton<String>(
                  value: order.status,
                  items: ['Pending', 'Completed', 'Cancelled']
                      .map(
                        (status) => DropdownMenuItem(
                          value: status,
                          child: Text(
                            status,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              fontFamily: AppFamily.poppinsRegular,
                              color: Colors.grey[800],
                            ),
                          ),
                        ),
                      )
                      .toList(),
                  onChanged: (newStatus) {
                    if (newStatus != null && newStatus != order.status) {
                      controller.updateOrderStatus(order.orderId, newStatus);
                    }
                  },
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontFamily: AppFamily.poppinsRegular,
                    color: Colors.grey[800],
                  ),
                  dropdownColor: Colors.white,
                  underline: Container(
                    height: 2,
                    color: AppColors.primaryColor,
                  ),
                ),
              ),
              DataCell(
                PrimaryButton(
                  size: const Size(100, 36),
                  text: 'Details',
                  onPressed: () => Get.to(() => OrderDetailsView(order: order)),
                ),
              ),
            ],
          );
        }).toList(),
      ),
    );
  }

  Widget _buildLoadingOverlay() {
    return Container(
      color: Colors.black.withOpacity(0.3),
      child: const Center(
        child: CircularProgressIndicator(color: AppColors.primaryColor),
      ),
    );
  }

  Widget _buildStatusChip(String status, ThemeData theme) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            _getStatusColor(status),
            _getStatusColor(status).withOpacity(0.8),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Text(
        status,
        style: theme.textTheme.labelMedium?.copyWith(
          fontFamily: AppFamily.poppinsSemiBold,
          color: Colors.white,
        ),
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'pending':
        return Colors.orange;
      case 'completed':
        return Colors.green;
      case 'cancelled':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  TextStyle _regularTextStyle(ThemeData theme) {
    return theme.textTheme.bodyMedium?.copyWith(
          fontFamily: AppFamily.poppinsRegular,
          fontSize: 14,
          color: Colors.grey[800],
        ) ??
        const TextStyle(fontSize: 14);
  }
}

class OrderDetailsView extends StatelessWidget {
  final OrderModel order;

  const OrderDetailsView({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AllOrdersController>();
    final theme = Theme.of(context);
    final totalQuantity = order.products.fold<int>(
      0,
      (sum, p) => sum + p.quantity,
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Order Details',
          style: theme.textTheme.titleLarge?.copyWith(
            fontFamily: AppFamily.poppinsSemiBold,
            color: Colors.grey[800],
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 4,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.white, AppColors.primaryColor.withOpacity(0.1)],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Order ID and Status
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          Icon(
                            Icons.receipt_long,
                            color: AppColors.primaryColor,
                            size: 24,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Order ID: ${order.orderId}',
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontFamily: AppFamily.poppinsSemiBold,
                              color: AppColors.primaryColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                    _buildStatusChip(order.status, theme),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // User Details Section
            _buildSectionTitle('User Details', theme),
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildDetailRow(
                      Icons.person,
                      'Name',
                      order.user.name,
                      theme,
                    ),
                    const Divider(height: 16),
                    _buildDetailRow(
                      Icons.email,
                      'Email',
                      order.user.email,
                      theme,
                    ),
                    if (order.user.phone.isNotEmpty) ...[
                      const Divider(height: 16),
                      _buildDetailRow(
                        Icons.phone,
                        'Phone',
                        order.user.phone,
                        theme,
                      ),
                    ],
                    const Divider(height: 16),
                    _buildDetailRow(
                      Icons.email,
                      'Address',
                      order.address,
                      theme,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Products Section
            _buildSectionTitle('Products', theme),
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: order.products.length,
                  itemBuilder: (context, index) {
                    final orderProduct = order.products[index];
                    return FutureBuilder<Product?>(
                      future: ProductService.getProductById(
                        orderProduct.productId,
                      ),
                      builder: (context, snapshot) {
                        if (snapshot.connectionState ==
                            ConnectionState.waiting) {
                          return const Padding(
                            padding: EdgeInsets.symmetric(vertical: 8.0),
                            child: Center(
                              child: CircularProgressIndicator(
                                color: AppColors.primaryColor,
                              ),
                            ),
                          );
                        }
                        if (!snapshot.hasData || snapshot.hasError) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8.0),
                            child: Text(
                              "Product ID: ${orderProduct.productId}, Qty: ${orderProduct.quantity} (Not found)",
                              style: theme.textTheme.bodyMedium?.copyWith(
                                fontFamily: AppFamily.poppinsRegular,
                                color: Colors.red,
                              ),
                            ),
                          );
                        }
                        final product = snapshot.data!;
                          String image = product.image;
                        final imageUrl = getDriveImageUrl(image);
                        final proxyUrl =
                            "https://images.weserv.nl/?url=${Uri.encodeComponent(imageUrl)}";
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8.0),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: CachedNetworkImage(
                                  imageUrl: proxyUrl,
                                  width: 70,
                                  height: 70,
                                  fit: BoxFit.cover,
                                  placeholder: (context, url) =>
                                      const CircularProgressIndicator(
                                        color: AppColors.primaryColor,
                                      ),
                                  errorWidget: (context, url, error) =>
                                      const Icon(
                                        Icons.error,
                                        color: Colors.red,
                                        size: 70,
                                      ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      product.name,
                                      style: theme.textTheme.bodyLarge
                                          ?.copyWith(
                                            fontFamily:
                                                AppFamily.poppinsSemiBold,
                                            color: Colors.grey[800],
                                          ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      "Price: PKR ${product.price.toStringAsFixed(2)}",
                                      style: _regularTextStyle(theme),
                                    ),
                                    Text(
                                      "Category: ${product.category}",
                                      style: _regularTextStyle(theme),
                                    ),
                                    Text(
                                      "Qty: ${orderProduct.quantity}",
                                      style: _regularTextStyle(theme),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Summary Section
            _buildSectionTitle('Order Summary', theme),
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildDetailRow(
                      Icons.format_list_numbered,
                      'Total Quantity',
                      totalQuantity.toString(),
                      theme,
                    ),
                    const Divider(height: 16),
                    _buildDetailRow(
                      Icons.attach_money,
                      'Total Price',
                      'PKR ${order.price.toStringAsFixed(2)}',
                      theme,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Update Status Section
            _buildSectionTitle('Update Status', theme),
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Wrap(
                  spacing: 8,
                  children: ['Pending', 'Completed', 'Cancelled'].map((status) {
                    return ChoiceChip(
                      label: Text(
                        status,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontFamily: AppFamily.poppinsRegular,
                          color: order.status == status
                              ? Colors.white
                              : Colors.grey[800],
                        ),
                      ),
                      selected: order.status == status,
                      onSelected: (selected) {
                        if (selected && order.status != status) {
                          controller.updateOrderStatus(order.orderId, status);
                        }
                      },
                      selectedColor: _getStatusColor(status),
                      backgroundColor: Colors.grey[200],
                      labelPadding: const EdgeInsets.symmetric(horizontal: 8),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Delete Button
            Align(
              alignment: Alignment.centerRight,
              child: PrimaryButton(
                size: const Size(120, 40),
                text: 'Delete',
                onPressed: () => _showDeleteConfirmationDialog(
                  context,
                  controller,
                  order,
                  theme,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title, ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0, left: 4.0),
      child: Text(
        title,
        style: theme.textTheme.titleMedium?.copyWith(
          fontFamily: AppFamily.poppinsSemiBold,
          color: Colors.grey[900],
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildDetailRow(
    IconData icon,
    String label,
    String value,
    ThemeData theme,
  ) {
    return Row(
      children: [
        Icon(icon, color: AppColors.primaryColor, size: 20),
        const SizedBox(width: 8),
        Expanded(
          child: Text('$label: $value', style: _regularTextStyle(theme)),
        ),
      ],
    );
  }

  Widget _buildStatusChip(String status, ThemeData theme) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            _getStatusColor(status),
            _getStatusColor(status).withOpacity(0.8),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Text(
        status,
        style: theme.textTheme.labelMedium?.copyWith(
          fontFamily: AppFamily.poppinsSemiBold,
          color: Colors.white,
        ),
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'pending':
        return Colors.orange;
      case 'completed':
        return Colors.green;
      case 'cancelled':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  TextStyle _regularTextStyle(ThemeData theme) {
    return theme.textTheme.bodyMedium?.copyWith(
          fontFamily: AppFamily.poppinsRegular,
          fontSize: 14,
          color: Colors.grey[800],
        ) ??
        const TextStyle(fontSize: 14);
  }

  void _showDeleteConfirmationDialog(
    BuildContext context,
    AllOrdersController controller,
    OrderModel order,
    ThemeData theme,
  ) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        title: Row(
          children: [
            Icon(Icons.warning, color: Colors.red[600], size: 24),
            const SizedBox(width: 8),
            Text(
              'Confirm Delete',
              style: theme.textTheme.titleLarge?.copyWith(
                fontFamily: AppFamily.poppinsSemiBold,
                color: Colors.grey[800],
              ),
            ),
          ],
        ),
        content: Text(
          'Are you sure you want to delete Order ID: ${order.orderId}?',
          style: _regularTextStyle(theme),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text(
              'Cancel',
              style: theme.textTheme.bodyMedium?.copyWith(
                fontFamily: AppFamily.poppinsRegular,
                color: Colors.grey[600],
              ),
            ),
          ),
          PrimaryButton(
            size: const Size(120, 40),
            text: 'Delete',
            onPressed: () async {
              Get.back();
              controller.deleteOrder(order.orderId);
            },
          ),
        ],
      ),
    );
  }
}
