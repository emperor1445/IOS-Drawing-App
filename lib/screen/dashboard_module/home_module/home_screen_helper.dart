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
      SettingItemModel(
        image: AppAsset.icMoreApp,
        color: AppColorConstant.appChromeYellow,
        title: AppStringConstant.moreApp,
        onTap: () async {
          const url = 'https://play.google.com/store/apps/dev?id=6152631053281890644&hl=en'; // Placeholder URL
          if (await canLaunchUrl(Uri.parse(url))) {
            await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
          } else {
            'Could not launch $url'.showError();
          }
        },
      ),
      SettingItemModel(
        image: AppAsset.icShare,
        color: AppColorConstant.appCarolinaBlue,
        title: AppStringConstant.shareApp,
        onTap: () async {
          const String playStoreUrl = 'https://play.google.com/store/apps/details?id=com.ar.drawing.sketch.paint.anime.art.trace&hl=en';
          await Share.share(playStoreUrl);
        },
    ),
      SettingItemModel(
        image: AppAsset.icRate,
        color: AppColorConstant.appYellow,
        title: AppStringConstant.rateUs,
        onTap: () async {
          const url = 'https://play.google.com/store/apps/details?id=com.ar.drawing.sketch.paint.anime.art.trace&hl=en';
          if (await canLaunchUrl(Uri.parse(url))) {
            await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
          } else {
            'Could not launch $url'.showError();
          }
        },
      ),
      SettingItemModel(
        image: AppAsset.icPrivacy,
        color: AppColorConstant.appStrawberryPink,
        title: AppStringConstant.privacyPolicy,
        onTap: () => RouteHelper.instance.gotoWebView(appbarTitle: AppStringConstant.privacyPolicy),
      ),

      SettingItemModel(
        image: AppAsset.icRefer,
        color: AppColorConstant.appStrawberryPink,
        title: AppStringConstant.refer,
        onTap: () => RouteHelper.instance.gotoReferralScreen(),
      ),

      SettingItemModel(
        image: AppAsset.icTerms,
        color: AppColorConstant.appIrisBlue,
        title: AppStringConstant.termsAndConditions,
        onTap: () => RouteHelper.instance.gotoWebView(appbarTitle: AppStringConstant.termsAndConditions),
      ),
    ];
  }
}
