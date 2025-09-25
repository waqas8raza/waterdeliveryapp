import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:waterdeliveryapp/constants/constants.dart';
import 'package:waterdeliveryapp/modules/auth/models/user_register_model.dart';
import 'package:waterdeliveryapp/modules/auth/service/auth_service.dart';
import 'package:waterdeliveryapp/utils/app_loader.dart';
import 'package:waterdeliveryapp/utils/font_family.dart';
import 'package:waterdeliveryapp/widgets/buttons/primary_button.dart';
import 'package:waterdeliveryapp/widgets/text_fields/app_text_field.dart';
import 'controller/profile_controller.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView>
    with SingleTickerProviderStateMixin {
  final loader = Get.find<LoadingController>();
  final userController = Get.find<UserController>();
  bool isEditing = false;
  final _formKey = GlobalKey<FormState>();
  String? _profileImageUrl;

  late TextEditingController _nameController;
  late TextEditingController _emailController;
  late TextEditingController _phoneController;
  late TextEditingController _addressController;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _emailController = TextEditingController();
    _phoneController = TextEditingController();
    _addressController = TextEditingController();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    );
    _initializeControllers();

    // log(">>${userController.user.value!.name}");
    _animationController.forward();
  }

  Future<void> _launchUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $url');
    }
  }

  void _initializeControllers() async {
    _nameController.text = userController.user.value?.name ?? "";
    _emailController.text = userController.user.value?.email ?? "";
    _phoneController.text = userController.user.value?.phone ?? "";
    _addressController.text = userController.user.value?.address ?? "";
  }

  Future<void> _updateUserData() async {
    if (_formKey.currentState!.validate()) {
      loader.show();
      try {
        await FirebaseFirestore.instance
            .collection('users')
            .doc(FirebaseAuth.instance.currentUser!.uid)
            .update({
              'name': _nameController.text.trim(),
              'email': _emailController.text.trim(),
              'phone': _phoneController.text.trim(),
              'address': _addressController.text.trim(),
            });

        final updatedUser = AppUser(
          userId: FirebaseAuth.instance.currentUser!.uid,
          name: _nameController.text.trim(),
          email: _emailController.text.trim(),
          phone: _phoneController.text.trim(),
          address: _addressController.text.trim(),
        );

        userController.updateUser(updatedUser); // Update UserController
        setState(() => isEditing = false);

        loader.hide();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Profile updated successfully'),
            backgroundColor: Colors.green,
            behavior: SnackBarBehavior.floating,
            margin: EdgeInsets.all(16.w),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.r),
            ),
          ),
        );
      } catch (e) {
        loader.hide();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error updating profile: $e'),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
            margin: EdgeInsets.all(16.w),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.r),
            ),
          ),
        );
      }
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // No parameters needed
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.primaryColor.withOpacity(0.9),
              AppColors.backgroundColor,
            ],
          ),
        ),
        child: SafeArea(
          child: Obx(() {
            final isLoading = userController.isLoading.value;
            final user = userController.user.value;

            if (isLoading) {
              return Center(
                child: CircularProgressIndicator(color: AppColors.buttonColor),
              );
            } else if (user == null) {
              return Center(
                child: Text(
                  'User not found',
                  style: TextStyle(
                    fontFamily: AppFamily.poppinsRegular,
                    fontSize: 16.sp,
                    color: AppColors.textColor,
                  ),
                ),
              );
            } else {
              return FadeTransition(
                opacity: _fadeAnimation,
                child: isEditing ? _buildEditForm() : _buildProfileDisplay(),
              );
            }
          }),
        ),
      ),
    );
  }

  Widget _buildProfileDisplay() {
    final user = userController.user.value!;
    return SingleChildScrollView(
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(24.w),
            decoration: BoxDecoration(
              color: AppColors.primaryColor,
              borderRadius: BorderRadius.vertical(
                bottom: Radius.circular(24.r),
              ),
            ),
            child: Column(
              children: [
                CircleAvatar(
                  radius: 60.r,
                  backgroundColor: Colors.white,

                  child: Text(
                    user.name.isNotEmpty ? user.name[0].toUpperCase() : 'U',
                    style: TextStyle(
                      fontSize: 48.sp,
                      color: Colors.grey,
                      fontFamily: AppFamily.poppinsSemiBold,
                    ),
                  ),
                ),
                SizedBox(height: 16.h),
                Text(
                  user.name,
                  style: TextStyle(
                    fontSize: 24.sp,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                    fontFamily: AppFamily.poppinsSemiBold,
                  ),
                ),
                SizedBox(height: 8.h),
                Text(
                  user.email,
                  style: TextStyle(
                    fontSize: 16.sp,
                    color: Colors.white70,
                    fontFamily: AppFamily.poppinsRegular,
                  ),
                ),
                SizedBox(height: 16.h),
                IconButton(
                  icon: Icon(Icons.edit, color: Colors.white, size: 24.sp),
                  onPressed: () => setState(() => isEditing = true),
                  tooltip: 'Edit Profile',
                ),
                TextButton.icon(
                  onPressed: () async {
                    await AuthService.logout();
                  },
                  label: Text(
                    "Logout",
                    style: TextStyle(
                      fontSize: 16.sp,
                      color: Colors.white70,
                      fontFamily: AppFamily.poppinsRegular,
                    ),
                  ),
                  icon: Icon(Icons.logout, color: Colors.white70),
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.all(20.w),
            child: Material(
              elevation: 8,
              borderRadius: BorderRadius.circular(16.r),
              child: Container(
                padding: EdgeInsets.all(20.w),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16.r),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildProfileItem(
                      icon: Icons.phone,
                      label: 'Phone',
                      value: user.phone,
                    ),
                    Divider(color: Colors.grey[200]),
                    _buildProfileItem(
                      icon: Icons.email,
                      label: 'Email',
                      value: user.email,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        TextButton.icon(
                          onPressed: () async {
                            return await _launchUrl(
                              "https://waterdelivery-cac14.web.app/#/contact-us",
                            );
                          },
                          label: Text(
                            "Contact_Us",

                            style: TextStyle(
                              decoration: TextDecoration.underline,
                              decorationColor: AppColors.button,
                              fontSize: 13.sp,
                              color: AppColors.primary,
                              fontFamily: AppFamily.poppinsRegular,
                            ),
                          ),
                        ),
                        TextButton.icon(
                          onPressed: () async {
                            return await _launchUrl(
                              "https://waterdelivery-cac14.web.app/#/privacy-policy",
                            );
                          },
                          label: Text(
                            "Privacy Policy",

                            style: TextStyle(
                              decoration: TextDecoration.underline,
                              decorationColor: AppColors.button,
                              fontSize: 13.sp,
                              color: AppColors.primary,
                              fontFamily: AppFamily.poppinsRegular,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileItem({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 12.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppColors.primaryColor, size: 24.sp),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: Colors.grey[600],
                    fontWeight: FontWeight.w500,
                    fontFamily: AppFamily.poppinsMedium,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  value.isEmpty ? 'Not provided' : value,
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w400,
                    fontFamily: AppFamily.poppinsRegular,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEditForm() {
    return Padding(
      padding: EdgeInsets.all(20.w),
      child: Material(
        elevation: 8,
        borderRadius: BorderRadius.circular(16.r),
        child: Container(
          padding: EdgeInsets.all(20.w),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16.r),
          ),
          child: Form(
            key: _formKey,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 50.r,
                    backgroundColor: Colors.grey[200],
                    backgroundImage:
                        _profileImageUrl != null && _profileImageUrl!.isNotEmpty
                        ? NetworkImage(_profileImageUrl!)
                        : null,
                    child: _profileImageUrl == null || _profileImageUrl!.isEmpty
                        ? Icon(Icons.person, size: 50.sp, color: Colors.grey)
                        : null,
                  ),
                  SizedBox(height: 24.h),
                  AppTextField.basic(
                    heading: "Name",
                    hintText: "Enter your name",
                    controller: _nameController,
                    validator: (value) =>
                        value!.trim().isEmpty ? 'Please enter your name' : null,
                  ),
                  SizedBox(height: 16.h),
                  AppTextField.email(
                    heading: "Email",
                    hintText: "Enter your email",
                    controller: _emailController,
                    validator: (value) {
                      if (value!.trim().isEmpty)
                        return 'Please enter your email';
                      if (!RegExp(
                        r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                      ).hasMatch(value.trim())) {
                        return 'Please enter a valid email';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16.h),
                  AppTextField.basic(
                    heading: "Phone",
                    hintText: "Enter your phone number",
                    controller: _phoneController,
                    keyboardType: TextInputType.phone,
                    validator: (value) => value!.trim().isEmpty
                        ? 'Please enter your phone number'
                        : null,
                  ),
                  SizedBox(height: 16.h),
                  AppTextField.basic(
                    heading: "Address",
                    hintText: "Enter your address",
                    controller: _addressController,
                    validator: (value) => value!.trim().isEmpty
                        ? 'Please enter your address'
                        : null,
                    maxLines: 3,
                  ),
                  SizedBox(height: 24.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      PrimaryButton(
                        size: Size(120.w, 38.h),
                        text: "Save Changes",
                        onPressed: _updateUserData,
                      ),
                      PrimaryButton(
                        size: Size(120.w, 38.h),
                        text: "Cancel",
                        onPressed: () => setState(() => isEditing = false),
                      ),
                    ],
                  ),
                  SizedBox(height: 24.h),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
