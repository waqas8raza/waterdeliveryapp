import 'package:flutter/material.dart';
import 'package:waterdeliveryapp/constants/app_images.dart';
import 'package:waterdeliveryapp/constants/constants.dart';

class AppAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final List<Widget>? actions;
  final bool? showNotificationIcon;
  final bool? showLogoutIcon;
  final bool? transparentAppBar;
  final bool showPop;
  final bool centerTitle;

  const AppAppBar({
    super.key,
    this.title,
    this.actions,
    this.showNotificationIcon = false,
    this.showLogoutIcon = false,
    this.showPop = true,
    this.centerTitle = true,
    this.transparentAppBar = false,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 10,
      shadowColor: Colors.white,
      shape: const ContinuousRectangleBorder(),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: Colors.white),
          boxShadow: const [
            BoxShadow(
              color: Colors.white,

              offset: Offset(0, 0), // Adjust shadow position
            ),
          ],
        ),
        child: AppBar(
          backgroundColor: Colors.white,
          elevation: 0, // Remove default AppBar elevation
          centerTitle: centerTitle,
          leading: showPop
              ? GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Image.asset(
                    AppImages.appLogo,
                    height: 18.67,
                    width: 10.79,
                  ),
                )
              : null,
          actions: <Widget>[
            if (showNotificationIcon ?? false)
              IconButton(
                icon: const Icon(Icons.notifications),
                onPressed: () {},
              ),
            if (showLogoutIcon ?? false)
              IconButton(
                icon: const Icon(Icons.logout_outlined),
                onPressed: () {},
              ),
            ...?actions,
          ],
          title: Text(
            "$title",
            style: const TextStyle(
              fontSize: 14,
              color: AppColors.textColor,
              fontWeight: FontWeight.w600,
              fontFamily: "Poppins-Regular",
            ),
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
