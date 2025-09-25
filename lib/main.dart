import 'dart:developer';
import 'dart:io';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:waterdeliveryapp/firebase_options.dart';
import 'package:waterdeliveryapp/modules/profile/controller/profile_controller.dart'
    show UserController;
import 'package:waterdeliveryapp/modules/profile/privacy_policy.dart';
import 'package:waterdeliveryapp/splash_view.dart';
import 'package:waterdeliveryapp/utils/dismiss_keyboard.dart';
import 'package:waterdeliveryapp/widgets/snackbar/app_snack_bar.dart';

import 'modules/admin/admin_view.dart';
import 'modules/admin/notifications/push_notification_service.dart';
import 'modules/admin/notifications/service/notification_cervice.dart';
import 'modules/profile/contact_us_view.dart';
import 'utils/app_loader.dart';
import 'utils/shared_pref.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SharedPrefService.getInstance();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  //  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  // String? token = await FirebaseMessaging.instance.getToken();

  // log(">>token $token");
  if (!kIsWeb && Platform.isAndroid) {
    // Android only
    await NotificationService().initNotification();
    await PushNotificationService.init("873857053510");
  }

  Get.put(LoadingController());
  Get.put(UserController());

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return DismissKeyboard(
      child: ScreenUtilInit(
        designSize: const Size(360, 690),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (_, child) => GetMaterialApp(
          title: 'DelivoPak',
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          ),
          scaffoldMessengerKey: AppSnackbar.scaffoldMessengerKey,
          debugShowCheckedModeBanner: false,
          initialRoute: '/',
          getPages: [
            GetPage(
              name: '/',
              page: () => kIsWeb ? AdminPanelView() : const SplashView(),
            ),
            GetPage(
              name: '/privacy-policy',
              page: () => const PrivacyPolicyView(),
            ),
            GetPage(name: '/contact-us', page: () => const ContactUsView()),
          ],
        ),
      ),
    );
  }
}
