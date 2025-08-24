import 'dart:ui';
import 'package:cc_draw_ai/app/constant/app_asset.dart';
import 'package:cc_draw_ai/app/constant/color_constant.dart';
import 'package:cc_draw_ai/app/constant/string_constant.dart';
import 'package:cc_draw_ai/app/helper/extension_helper.dart';
import 'package:cc_draw_ai/app/utills/dimension.dart';
import 'package:cc_draw_ai/app/widgets/app_app_bar.dart';
import 'package:cc_draw_ai/app/widgets/app_button.dart';
import 'package:cc_draw_ai/app/widgets/app_image_asset.dart';
import 'package:cc_draw_ai/app/widgets/app_text.dart';
import 'package:cc_draw_ai/app_routes/route_helper.dart';
import 'package:cc_draw_ai/controller/home_controller.dart';
import 'package:cc_draw_ai/screen/dashboard_module/home_module/home_screen_helper.dart';
import 'package:cc_draw_ai/service/referral_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => HomeScreenState();
}

class HomeScreenState extends State<HomeScreen> {
  HomeScreenHelper? homeScreenHelper;
  HomeController? homeController;

  @override
  void initState() {
    super.initState();
    _checkFirstTimeUser();
  }

  Future<bool> _isReferralComplete() async {
    // Call your ReferralService here
    return await ReferralService()
        .hasCompletedReferrals(); // assuming this exists
  }

    void _showReferralDialog({bool show = true}) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: EdgeInsets.zero,
          child: Stack(
            alignment: Alignment.center,
            children: [
              BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 5.0, sigmaY: 5.0),
                child: Container(
                  color: Colors.black.withOpacity(0.5),
                  width: double.infinity,
                  height: double.infinity,
                ),
              ),
              Center(
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Lottie.asset(
                        'assets/json/gift.json',
                        width: 150,
                        height: 150,
                        fit: BoxFit.fill,
                      ),
                      const SizedBox(height: 20),
                      Text(
                        "Unlock more lessons by inviting a friend!",
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.redAccent,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 30, vertical: 15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10.0),
                          ),
                        ),
                        onPressed: () {
                          Navigator.of(context).pop();
                          RouteHelper.instance.gotoReferralScreen();
                        },
                        child: Text(
                          "Refer Now",
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orangeAccent,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 30, vertical: 15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10.0),
                          ),
                        ),
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                        child: Text(
                          "Maybe Later",
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }


  Future<void> _checkFirstTimeUser() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    bool hasSeenDialog = prefs.getBool('hasSeenReferralDialog') ?? false;

    if (!hasSeenDialog) {
      Future.delayed(Duration(milliseconds: 500), () {
        _showReferralDialog();
      });
      await prefs.setBool('hasSeenReferralDialog', true);
    }
  }


  @override
  Widget build(BuildContext context) {
    'Current screen --> $runtimeType'.logs();
    homeScreenHelper ?? (homeScreenHelper = HomeScreenHelper(this));
    return GetBuilder(
        init: HomeController(),
        builder: (HomeController controller) {
          homeController = controller;
          return Scaffold(
            key: controller.scaffoldKey,
            appBar: AppAppBar(
              isDrawer: true,
              appBarColor: AppColorConstant.appWhite,
              appbarTitle: AppStringConstant.arDrawing,
              prefixIcon: AppAsset.icDrawer,
              titleColor: AppColorConstant.appBlack,
              suffixIcon: AppAsset.icQuestion,
              onPrefixTap: () {
                controller.scaffoldKey.currentState?.openDrawer();
              },
              onSuffixTap: () => RouteHelper.instance.gotoHowToUseScreen(),
            ),
            drawer: buildDrawer(context),
            body: SingleChildScrollView(
              child: Column(
                children: [
                  startDrawingView(),
                  Padding(
                    padding: const EdgeInsets.only(
                        top: DimensPadding.paddingNormal,
                        right: DimensPadding.paddingNormal,
                        left: DimensPadding.paddingNormal),
                    child: Row(
                      children: [
                        buildOptions(
                            onTap: () =>
                                RouteHelper.instance.gotoTextSketchScreen(),
                            background: AppAsset.textSketchBackGround,
                            foreground: AppAsset.textSketchForeground,
                            title: AppStringConstant.textToSketch),
                        SizedBox(width: Dimens.heightVerySmall),
                        buildOptions(
                            onTap: () =>
                                RouteHelper.instance.gotoPhotoSketchScreen(),
                            background: AppAsset.photoSketchBackGround,
                            foreground: AppAsset.photoSketchForeground,
                            title: AppStringConstant.photoToSketch),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        vertical: DimensPadding.paddingNormal,
                        horizontal: DimensPadding.paddingNormal),
                    child: Row(
                      children: [
                        buildOptions(
                            onTap: () =>
                                RouteHelper.instance.gotoCreationScreen(),
                            background: AppAsset.creationBackGround,
                            foreground: AppAsset.creationForeground,
                            title: AppStringConstant.creation),
                        SizedBox(width: Dimens.heightVerySmall),
                        buildOptions(
                            onTap: () =>
                                RouteHelper.instance.gotoFavoriteScreen(),
                            background: AppAsset.favoriteBackGround,
                            foreground: AppAsset.favoriteForeground,
                            title: AppStringConstant.favorite),
                      ],
                    ),
                  ),
                  buildCategoryView(
                      homeController?.imagesMap['aesthetics'], 'Aesthetics',
                      isRefer: false),
                  buildCategoryView(
                      homeController?.imagesMap['animals'], 'Animals'),
                  buildCategoryView(
                      homeController?.imagesMap['anime'], 'Anime'),
                  buildCategoryView(homeController?.imagesMap['cars'], 'Cars'),
                  buildCategoryView(
                      homeController?.imagesMap['bakery'], 'Bakery'),
                  buildCategoryView(
                      homeController?.imagesMap['flower'], 'Flowers'),
                  buildCategoryView(
                      homeController?.imagesMap['fruit'], 'Fruit'),
                  buildCategoryView(
                      homeController?.imagesMap['space'], 'Space'),
                  buildCategoryView(
                      homeController?.imagesMap['vegetable'], 'Vegetable'),
                ],
              ),
            ),
          );
        });
  }

  Widget buildDrawer(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width,
      child: Drawer(
        child: Column(
          children: [
            AppAppBar(
              appbarTitle: AppStringConstant.setting,
            ),
            Column(
              children: [
                Stack(
                  children: [
                    AppImageAsset(image: AppAsset.settingBackground),
                    Positioned.fill(
                      child: Align(
                        alignment: Alignment.center,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              margin: EdgeInsets.only(
                                  top: DimensPadding.paddingSmall),
                              width: MediaQuery.of(context).size.width * 0.30,
                              child: AppImageAsset(
                                image: AppAsset.photoSketchForeground,
                              ),
                            ),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  AppText(
                                    AppStringConstant.arDraw,
                                    color: AppColorConstant.appWhite,
                                    fontWeight: FontWeight.w600,
                                  ),
                                  SizedBox(height: Dimens.heightTiny),
                                  AppText(
                                    AppStringConstant.arDrawSettingDescription,
                                    color: AppColorConstant.appWhite,
                                    fontSize: Dimens.textSizeSmall,
                                    maxLines: 2,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                )
              ],
            ).paddingSymmetric(horizontal: DimensPadding.paddingExtraNormal),
            SizedBox(height: Dimens.heightExtraSmall),
            Column(
              children: List.generate(
                homeScreenHelper!.staticDataModel.length,
                (index) {
                  return Column(
                    children: [
                      SizedBox(
                        height: Dimens.heightExtraSmall,
                      ),
                      GestureDetector(
                        onTap: homeScreenHelper!.staticDataModel[index].onTap,
                        child: Row(
                          children: [
                            Container(
                              height: Dimens.heightSmallExtraMedium,
                              width: Dimens.heightSmallExtraMedium,
                              padding: EdgeInsets.all(
                                  DimensPadding.paddingExtraNormal),
                              decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: homeScreenHelper
                                      ?.staticDataModel[index].color
                                      .withOpacity(0.1)),
                              child: AppImageAsset(
                                image: homeScreenHelper!
                                    .staticDataModel[index].image,
                                height: 20,
                              ),
                            ),
                            AppText(
                              homeScreenHelper!.staticDataModel[index].title,
                              fontWeight: FontWeight.w500,
                              fontSize: Dimens.textSizeExtraMedium,
                            ).paddingOnly(left: DimensPadding.paddingNormal),
                            Spacer(),
                            Container(
                              height: 40,
                              width: 40,
                              padding:
                                  EdgeInsets.all(DimensPadding.paddingNormal),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(
                                      Dimens.mediumBorderRadius),
                                  color: AppColorConstant.appLightGrey
                                      .withOpacity(0.5)),
                              child:
                                  AppImageAsset(image: AppAsset.icSettingNext),
                            )
                          ],
                        ),
                      ),
                      SizedBox(
                        height: Dimens.heightExtraSmall,
                      ),
                      if (index != homeScreenHelper!.staticDataModel.length - 1)
                        Divider(color: AppColorConstant.appLightGrey)
                    ],
                  ).paddingSymmetric(
                      horizontal: DimensPadding.paddingExtraNormal);
                },
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget startDrawingView() {
    return InkWell(
      onTap: () => RouteHelper.instance.gotoDrawingScreen(),
      child: Padding(
        padding:
            const EdgeInsets.symmetric(horizontal: DimensPadding.paddingNormal),
        child: Stack(
          children: [
            AppImageAsset(image: AppAsset.startDrawBackGround),
            Positioned.fill(
              child: Align(
                alignment: Alignment.center,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: MediaQuery.of(context).size.width * 0.33,
                    ),
                    Expanded(
                      flex: 3,
                      child: Padding(
                        padding: EdgeInsets.only(
                            top: Dimens.heightTiny,
                            left: Dimens.widthSmall,
                            right: Dimens.widthSmall),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            AppText(
                              AppStringConstant.startDrawing,
                              color: AppColorConstant.appWhite,
                              fontWeight: FontWeight.w600,
                            ),
                            SizedBox(height: Dimens.heightTiny),
                            AppText(
                              AppStringConstant.startDrawingJourney,
                              color: AppColorConstant.appWhite,
                              fontSize: Dimens.textSizeExtraSmall,
                              maxLines: 2,
                            ),
                            SizedBox(height: Dimens.heightExtraSmall),
                            AppButton(
                              title: AppStringConstant.letsGo,
                              color: AppColorConstant.appWhite,
                              titleColor: AppColorConstant.appBlack,
                              fontSize: Dimens.textSizeExtraSmall,
                              height: Dimens.heightSmall,
                              width: Dimens.widthLarge,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildOptions(
      {required VoidCallback? onTap,
      required String background,
      required String foreground,
      required String title}) {
    return Expanded(
        child: InkWell(
            onTap: onTap,
            child: Stack(
              children: [
                AppImageAsset(image: background),
                Positioned(
                  top: 0,
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              (title == AppStringConstant.creation ||
                                      title == AppStringConstant.favorite)
                                  ? AppImageAsset(image: foreground)
                                  : AppImageAsset(
                                      image: foreground,
                                      width: Dimens.widthLarge,
                                      fit: BoxFit.cover,
                                    ),
                              AppImageAsset(image: AppAsset.icNext)
                            ],
                          ),
                        ),
                        SizedBox(height: Dimens.heightExtraSmall),
                        AppText(
                          title,
                          color: AppColorConstant.appWhite,
                        )
                      ],
                    ),
                  ),
                )
              ],
            )));
  }

Widget buildCategoryView(List<String>? imagesMap, String title, {bool isRefer = true}) {
  return FutureBuilder<bool>(
    future: _isReferralComplete(), // Check referral status asynchronously
    builder: (context, snapshot) {
      bool isReferralComplete = snapshot.data ?? false;

      return Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(
                horizontal: DimensPadding.paddingNormal),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                AppText(
                  title,
                  fontWeight: FontWeight.w600,
                  fontSize: Dimens.textSizeMedium,
                ),
                Row(
                  children: [
                    // Show lock only for non-free categories if referral is not complete
                    if (title.toLowerCase() != 'aesthetics' && !isReferralComplete)
                      Padding(
                        padding: const EdgeInsets.only(right: 8.0),
                        child: Icon(Icons.lock, color: AppColorConstant.appGrey),
                      ),
                    InkWell(
                      onTap: () {
                        if (title.toLowerCase() != 'aesthetics' && isRefer && !isReferralComplete) {
                          _showReferralDialog(show: false); // Show referral dialog
                        } else {
                          RouteHelper.instance.gotoCategoryScreen(imagesMap, title);
                        }
                      },
                      child: AppText(AppStringConstant.viewAll,
                          fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: Dimens.heightExtraSmall),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: List.generate(
                5,
                (index) => Padding(
                  padding: EdgeInsets.only(
                    right: DimensPadding.paddingMedium,
                    left: index == 0 ? DimensPadding.paddingNormal : 0,
                  ),
                  child: InkWell(
                    onTap: () {
                      if (title.toLowerCase() == 'aesthetics') {
                        // Aesthetics category: All lessons are free
                        RouteHelper.instance.gotoPreviewScreen(
                          imagePath: imagesMap![index],
                          isImage: false,
                          isText: false,
                        );
                      } else {
                        // Other categories: Locked unless referrals are complete
                        if (isReferralComplete) {
                          RouteHelper.instance.gotoPreviewScreen(
                            imagePath: imagesMap![index],
                            isImage: false,
                            isText: false,
                          );
                        } else {
                          _showReferralDialog(show: false);
                        }
                      }
                    },
                    child: Container(
                      height: Dimens.heightVeryLarge,
                      width: Dimens.WidthVeryLarge,
                      decoration: BoxDecoration(
                        borderRadius:
                            BorderRadius.circular(Dimens.mediumBorderRadius),
                        border: Border.all(color: AppColorConstant.appGrey),
                      ),
                      child: ClipRRect(
                        borderRadius:
                            BorderRadius.circular(Dimens.mediumBorderRadius),
                        child: AppImageAsset(
                          fit: BoxFit.fill,
                          image: imagesMap?[index] ?? "",
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: Dimens.heightMediumSmall),
        ],
      );
    },
  );
}
}