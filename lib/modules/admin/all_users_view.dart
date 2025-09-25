import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../profile/controller/profile_controller.dart';

class AllUsersView extends StatelessWidget {
  AllUsersView({super.key});
  final UserController controller = Get.put(UserController());

  @override
  Widget build(BuildContext context) {
    controller.fetchAllUsers();

    return Scaffold(
      appBar: AppBar(title: Text("All Users")),
      body: Obx(() {
        if (controller.isUsersLoading.value) {
          return Center(child: CircularProgressIndicator());
        }

        if (controller.allUsers.isEmpty) {
          return Center(child: Text("No users found"));
        }

        return ListView.builder(
          itemCount: controller.allUsers.length,
          itemBuilder: (context, index) {
            final user = controller.allUsers[index];
            return ListTile(
              title: Text(user.name),
              subtitle: Text(user.email),
              trailing: user.status == "block"
                  ? ElevatedButton(
                      onPressed: () => controller.unblockUser(user.userId),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                      ),
                      child: Text("Unblock"),
                    )
                  : ElevatedButton(
                      onPressed: () => controller.blockUser(user.userId),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                      ),
                      child: Text("Block"),
                    ),
            );
          },
        );
      }),
    );
  }
}
