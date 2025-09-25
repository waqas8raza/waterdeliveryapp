class AppUser {
  final String userId;
  final String name;
  final String email;
  final String status;
  final bool isClaimed;
  final String phone;
  final String address;

  AppUser({
    required this.userId,
    required this.name,
    required this.email,
    this.status = "active",
    this.isClaimed = false,
    required this.phone,
    required this.address,
  });

  /// Factory constructor to build `AppUser` from Firestore/JSON
  factory AppUser.fromJson(Map<String, dynamic> json, {required String id}) {
    return AppUser(
      userId: id,
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      status: json['status'] ?? 'active',
      isClaimed: json['isClaimed'] is bool ? json['isClaimed'] : false,
      phone: json['phone'] ?? '',
      address: json['address'] ?? '',
    );
  }

  /// Convert to Map for Firestore/REST APIs
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'status': status,
      'isClaimed': isClaimed,
      'phone': phone,
      'address': address,
    };
  }

  /// Create a copy with updated fields (useful for immutability)
  AppUser copyWith({
    String? userId,
    String? name,
    String? email,
    String? status,
    bool? isClaimed,
    String? phone,
    String? address,
  }) {
    return AppUser(
      userId: userId ?? this.userId,
      name: name ?? this.name,
      email: email ?? this.email,
      status: status ?? this.status,
      isClaimed: isClaimed ?? this.isClaimed,
      phone: phone ?? this.phone,
      address: address ?? this.address,
    );
  }
}
