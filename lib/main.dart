import 'package:cc_draw_ai/app/constant/app_asset.dart';
import 'package:cc_draw_ai/app/constant/color_constant.dart';
import 'package:cc_draw_ai/app/helper/app_enum.dart';
import 'package:cc_draw_ai/app/helper/extension_helper.dart';
import 'package:cc_draw_ai/app/localization/app_localization.dart';
import 'package:cc_draw_ai/app_routes/route_constant.dart';
import 'package:cc_draw_ai/firebase_api.dart';
import 'package:cc_draw_ai/firebase_options.dart';
import 'package:cc_draw_ai/service/referral_service.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 👇 Immediately launch the app
  runApp(const MyApp());

  // 👇 Run Firebase setup in the background after the app is visible
  initFirebaseServices();
}

Future<void> initFirebaseServices() async {
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    
    await FirebaseApi().initNotification();
    await SharedPreferences.getInstance();

    final referralService = ReferralService();

    // Step 1: Save user’s own referral data
    await referralService.saveReferralData();

    // ✅ Step 2: Handle incoming referral link (from Android intent)
    await referralService.handleInitialIntent(); // 👈 Add this line

  } catch (e) {
    print('🔥 Firebase Initialization Error: $e');
  }
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    'Current screen --> $runtimeType'.logs();
    return GetMaterialApp(
      title: 'AI Draw',
      debugShowCheckedModeBanner: false,
      translations: AppTranslations(),
      locale: Locale(LocalisationEnum.en.name),
      initialRoute: RouteConstant.initial,
      defaultTransition: Transition.fadeIn,
      getPages: GetPageRouteHelper.routes,
      theme: ThemeData(
        fontFamily: AppAsset.defaultFont,
        scaffoldBackgroundColor: AppColorConstant.appWhite,
      ),
      builder: (context, child) {
        child = MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(textScaler: const TextScaler.linear(1.0)),
          child: child ?? Container(),
        );
        return child;
      },
    );
  }
}
