import 'package:cc_draw_ai/app/constant/app_asset.dart';
import 'package:cc_draw_ai/app/constant/color_constant.dart';
import 'package:cc_draw_ai/app/constant/string_constant.dart';
import 'package:cc_draw_ai/app/helper/extension_helper.dart';
import 'package:cc_draw_ai/app_routes/route_helper.dart';
import 'package:cc_draw_ai/screen/dashboard_module/home_module/home_screen.dart';
import 'package:cc_draw_ai/serialized/setting/setting_item.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

class HomeScreenHelper {
  List<SettingItemModel> staticDataModel = [];

  HomeScreenState? state;

  HomeScreenHelper(this.state) {
    staticDataModel = [
      // 🔹 More Apps (Developer App Store Page)
      SettingItemModel(
        image: AppAsset.icMoreApp,
        color: AppColorConstant.appChromeYellow,
        title: AppStringConstant.moreApp,
        onTap: () async {
          const url =
              'https://apps.apple.com/developer/a0bd24d8-a385-4ca1-86f4-9163d79cc31e';
          if (await canLaunchUrl(Uri.parse(url))) {
            await launchUrl(Uri.parse(url),
                mode: LaunchMode.externalApplication);
          } else {
            'Could not launch $url'.showError();
          }
        },
      ),

      // 🔹 Share App (App Store Link)
      SettingItemModel(
        image: AppAsset.icShare,
        color: AppColorConstant.appCarolinaBlue,
        title: AppStringConstant.shareApp,
        onTap: () async {
          const String appStoreUrl =
              'https://apps.apple.com/us/app/ar-drawing-trace-and-draw/id6751819597';
          await Share.share(appStoreUrl);
        },
      ),

      // 🔹 Rate Us (App Store Review Page)
      SettingItemModel(
        image: AppAsset.icRate,
        color: AppColorConstant.appYellow,
        title: AppStringConstant.rateUs,
        onTap: () async {
          const url =
              'https://apps.apple.com/us/app/ar-drawing-trace-and-draw/id6751819597?action=write-review';
          if (await canLaunchUrl(Uri.parse(url))) {
            await launchUrl(Uri.parse(url),
                mode: LaunchMode.externalApplication);
          } else {
            'Could not launch $url'.showError();
          }
        },
      ),

      // 🔹 Privacy Policy
      SettingItemModel(
        image: AppAsset.icPrivacy,
        color: AppColorConstant.appStrawberryPink,
        title: AppStringConstant.privacyPolicy,
        onTap: () => RouteHelper.instance
            .gotoWebView(appbarTitle: AppStringConstant.privacyPolicy),
      ),

      // 🔹 Terms & Conditions
      SettingItemModel(
        image: AppAsset.icTerms,
        color: AppColorConstant.appIrisBlue,
        title: AppStringConstant.termsAndConditions,
        onTap: () => RouteHelper.instance
            .gotoWebView(appbarTitle: AppStringConstant.termsAndConditions),
      ),
    ];
  }

  /// 🔹 Reusable share function
  static Future<void> shareApp() async {
    const String appStoreUrl = 'https://apps.apple.com/app/your-app-id';
    await Share.share(appStoreUrl);
  }
}
