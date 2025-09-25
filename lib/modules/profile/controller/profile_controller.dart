import 'package:get/get.dart';
import 'package:waterdeliveryapp/modules/auth/models/user_register_model.dart';
import 'package:waterdeliveryapp/modules/auth/service/auth_service.dart';
import 'package:firebase_auth/firebase_auth.dart';

class UserController extends GetxController {
  final Rx<AppUser?> user = Rx<AppUser?>(null);
  final RxBool isLoading = true.obs;
  final RxList<AppUser> allUsers = <AppUser>[].obs; // store all users
  final RxBool isUsersLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    FirebaseAuth.instance.authStateChanges().listen((firebaseUser) {
      if (firebaseUser != null) {
        fetchUserData();
      } else {
        user.value = null;
      }
    });
  }

  Future<void> fetchUserData() async {
    final userId = AuthService.getCurrentUser()!.uid;
    isLoading.value = true;
    try {
      final fetchedUser = await AuthService.getUserData(userId);
      user.value = fetchedUser;
    } catch (e) {
      user.value = null;
    } finally {
      isLoading.value = false;
    }
  }

  void updateUser(AppUser newUser) {
    user.value = newUser;
  }

   Future<void> fetchAllUsers() async {
    isUsersLoading.value = true;
    try {
      final users = await AuthService.getAllUsers();
      allUsers.assignAll(users);
    } finally {
      isUsersLoading.value = false;
    }
  }

  Future<void> blockUser(String userId) async {
    await AuthService.blockUser(userId);
    await fetchAllUsers(); // refresh
  }

  Future<void> unblockUser(String userId) async {
    await AuthService.unblockUser(userId);
    await fetchAllUsers(); // refresh
  }

  Future<void> updateIsClaimed(bool value) async {
    try {
      final currentUser = AuthService.getCurrentUser();
      if (currentUser == null) return;

      // Update in Firestore
      await AuthService.updateUserField(currentUser.uid, {"isClaimed": value});

      // Update locally too
      if (user.value != null) {
        user.value = user.value!.copyWith(isClaimed: value);
      }
    } catch (e) {
      print("Error updating isClaimed: $e");
    }
  }

}
