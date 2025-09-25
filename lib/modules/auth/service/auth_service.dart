import 'dart:developer';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:waterdeliveryapp/modules/profile/controller/profile_controller.dart';
import '../../../utils/app_loader.dart';
import '../models/user_register_model.dart';

class AuthService {
  static final FirebaseAuth _auth = FirebaseAuth.instance;
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  static final UserController userController=UserController();

  static final loader = Get.find<LoadingController>();

static Future<UserCredential?> signInWithGoogle() async {
    try {
      final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
      if (googleUser == null) return null;

      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final userCredential = await _auth.signInWithCredential(credential);

      final user = userCredential.user;
      if (user != null) {
        final userDoc = _firestore.collection('users').doc(user.uid);
        final snapshot = await userDoc.get();

        if (!snapshot.exists) {
          final appUser = AppUser(
            userId: user.uid,
            name: user.displayName ?? '',
            email: user.email ?? '',
            phone: user.phoneNumber ?? '',
            address: '',
            status: 'active',
            isClaimed: false
          );
          await userDoc.set(appUser.toJson());
        }

        // ✅ Force controller to fetch fresh data immediately
        final userController = Get.find<UserController>();
        await userController.fetchUserData();
      }

      return userCredential;
    } catch (e) {
      return null;
    }
  }

  static Future<void> registerUser({
    required AppUser user,
    required String password,
  }) async {
    try {
      loader.show();

      UserCredential userCredential = await _auth
          .createUserWithEmailAndPassword(
            email: user.email,
            password: password,
          );

      final userWithUid = AppUser(
        userId: userCredential.user!.uid,
        name: user.name,
        email: user.email,
        phone: user.phone,
        address: user.address,
      );

      await _firestore
          .collection('users')
          .doc(userWithUid.userId)
          .set(userWithUid.toJson());

      loader.hide();

      // showCompletedDialog(
      //   title: "Registration Successful",
      //   content: "You’ve successfully registered. Welcome!",
      // );
    } on FirebaseAuthException catch (e) {
      loader.hide();
      Get.snackbar('Auth Error', e.message ?? 'Something went wrong');
    } catch (e) {
      loader.hide();
      Get.snackbar('Error', 'Unexpected error occurred');
    }
  }

  // Login user
  static Future<void> loginUser({
    required String email,
    required String password,
  }) async {
    try {
      loader.show();

      await _auth.signInWithEmailAndPassword(email: email, password: password);

      loader.hide();

      //  showCompletedDialog(title: "Login Successful", content: "Welcome back!");
    } on FirebaseAuthException catch (e) {
      loader.hide();
      Get.snackbar('Login Error', e.message ?? 'Something went wrong');
    } catch (e) {
      loader.hide();
      Get.snackbar('Error', 'Unexpected error occurred');
    }
  }

  // Logout user
  static Future<void> logout() async {
    await _auth.signOut();
    await GoogleSignIn().signOut();
  }

  // Get current user
  static User? getCurrentUser() {
    return _auth.currentUser;
  }

  // Get user data from Firestore
  static Future<AppUser?> getUserData(String userId) async {
    try {
      DocumentSnapshot doc = await _firestore
          .collection('users')
          .doc(userId)
          .get();
      if (doc.exists) {
        return AppUser.fromJson(doc.data() as Map<String, dynamic>,id:  doc.id);
      }
      return null;
    } catch (e) {
      log(">>$e");
      return null;
    }
  }

  static Future<List<AppUser>> getAllUsers() async {
    try {
      QuerySnapshot snapshot = await _firestore.collection('users').get();
      return snapshot.docs.map((doc) {
        return AppUser.fromJson(doc.data() as Map<String, dynamic>,id:  doc.id);
      }).toList();
    } catch (e) {
      log("Error fetching users: $e");
      return [];
    }
  }

static Future<void> blockUser(String userId) async {
    try {
      await _firestore.collection('users').doc(userId).update({
        'status': 'block',
      });
    } catch (e) {
      log("Error blocking user: $e");
    }
  }

  static Future<void> unblockUser(String userId) async {
    try {
      await _firestore.collection('users').doc(userId).update({
        'status': 'active',
      });
    } catch (e) {
      log("Error unblocking user: $e");
    }
  }
static Future<void> updateUserField(
    String userId,
    Map<String, dynamic> data,
  ) async {
    await FirebaseFirestore.instance
        .collection("users")
        .doc(userId)
        .update(data);
  }

}
