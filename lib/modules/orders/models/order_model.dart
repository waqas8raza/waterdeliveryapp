import '../../auth/models/user_register_model.dart';

class OrderModel {
  final String orderId;
  final String userId;
  final String status;
  final AppUser user;
  final String address; // ✅ single-line address
  final double price;
  final String deviceToken;
  final List<OrderProduct> products;

  OrderModel({
    required this.orderId,
    required this.status,
    required this.userId,
    required this.user,
    required this.address,
    required this.price,
    required this.deviceToken,
    required this.products,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json, String id) {
    return OrderModel(
      orderId: json['orderId'] ?? id,
      userId: json['userId'] ?? '',
      price: (json['price'] as num).toDouble(),
      status: json['status'] ?? 'pending',
      user: AppUser.fromJson(json['user'] ?? {},id:  json['user']?['userId'] ?? '',),
      address: json['address'] ?? '', // ✅ string only
      deviceToken: json['deviceToken'] ?? '',
      products: (json['products'] as List<dynamic>? ?? [])
          .map((item) => OrderProduct.fromJson(item))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'orderId': orderId,
      'status': status,
      'userId': userId,
      'price': price,
      'user': user.toJson(),
      'address': address, // ✅ string only
      'deviceToken': deviceToken,
      'products': products.map((p) => p.toJson()).toList(),
    };
  }

  OrderModel copyWith({
    String? orderId,
    String? status,
    String? userId,
    double? price,
    AppUser? user,
    String? address,
    String? deviceToken,
    List<OrderProduct>? products,
  }) {
    return OrderModel(
      orderId: orderId ?? this.orderId,
      status: status ?? this.status,
      price: price ?? this.price,
      userId: userId ?? this.userId,
      user: user ?? this.user,
      address: address ?? this.address,
      deviceToken: deviceToken ?? this.deviceToken,
      products: products ?? this.products,
    );
  }
}

class OrderProduct {
  final String productId;
  final int quantity;

  OrderProduct({required this.productId, required this.quantity});

  factory OrderProduct.fromJson(Map<String, dynamic> json) {
    return OrderProduct(
      productId: json['productId'] ?? '',
      quantity: json['quantity'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {'productId': productId, 'quantity': quantity};
  }
}
