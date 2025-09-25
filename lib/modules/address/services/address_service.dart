import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../model/address_model.dart';

class AddressService {
  static final _firestore = FirebaseFirestore.instance;
  static final _auth = FirebaseAuth.instance;

  /// Add new address for current user
  static Future<void> addAddress(String address) async {
    final user = _auth.currentUser;
    if (user == null) throw Exception("No logged in user");

    final newDoc = _firestore
        .collection('users')
        .doc(user.uid)
        .collection('addresses')
        .doc();

    final addressModel = AddressModel(
      addressId: newDoc.id,
      userId: user.uid,
      address: address,
    );

    await newDoc.set(addressModel.toJson());
  }

  /// Get all addresses for current user
  static Future<List<AddressModel>> getAddresses() async {
    final user = _auth.currentUser;
    if (user == null) throw Exception("No logged in user");

    final snapshot = await _firestore
        .collection('users')
        .doc(user.uid)
        .collection('addresses')
        .get();

    return snapshot.docs
        .map((doc) => AddressModel.fromJson(doc.data(), doc.id))
        .toList();
  }

  /// Stream addresses for real-time updates
  static Stream<List<AddressModel>> streamAddresses() {
    final user = _auth.currentUser;
    if (user == null) throw Exception("No logged in user");

    return _firestore
        .collection('users')
        .doc(user.uid)
        .collection('addresses')
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => AddressModel.fromJson(doc.data(), doc.id))
              .toList(),
        );
  }

  /// Update address
  static Future<void> updateAddress(String addressId, String newAddress) async {
    final user = _auth.currentUser;
    if (user == null) throw Exception("No logged in user");

    await _firestore
        .collection('users')
        .doc(user.uid)
        .collection('addresses')
        .doc(addressId)
        .update({'address': newAddress});
  }

  /// Delete address
  static Future<void> deleteAddress(String addressId) async {
    final user = _auth.currentUser;
    if (user == null) throw Exception("No logged in user");

    await _firestore
        .collection('users')
        .doc(user.uid)
        .collection('addresses')
        .doc(addressId)
        .delete();
  }
}
