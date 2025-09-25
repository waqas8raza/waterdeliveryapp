class AddressModel {
  final String addressId;
  final String userId;
  final String address;

  AddressModel({
    required this.addressId,
    required this.userId,
    required this.address,
  });

  factory AddressModel.fromJson(Map<String, dynamic> json, String id) {
    return AddressModel(
      addressId: id,
      userId: json['userId'] ?? '',
      address: json['address'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {'addressId': addressId, 'userId': userId, 'address': address};
  }
}
