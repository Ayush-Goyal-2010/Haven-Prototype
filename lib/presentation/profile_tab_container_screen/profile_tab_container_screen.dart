import 'package:ayush_s_application2/core/app_export.dart';
import 'package:ayush_s_application2/presentation/profile_page/profile_page.dart';
import 'package:ayush_s_application2/widgets/app_bar/appbar_leading_image.dart';
import 'package:ayush_s_application2/widgets/app_bar/appbar_title.dart';
import 'package:ayush_s_application2/widgets/app_bar/appbar_trailing_image.dart';
import 'package:ayush_s_application2/widgets/app_bar/custom_app_bar.dart';
import 'package:ayush_s_application2/widgets/custom_bottom_bar.dart';
import 'package:flutter/material.dart';

class ProfileTabContainerScreen extends StatefulWidget {
  const ProfileTabContainerScreen({Key? key}) : super(key: key);

  @override
  ProfileTabContainerScreenState createState() =>
      ProfileTabContainerScreenState();
}

// ignore_for_file: must_be_immutable
class ProfileTabContainerScreenState extends State<ProfileTabContainerScreen>
    with TickerProviderStateMixin {
  late TabController tabviewController;

  GlobalKey<NavigatorState> navigatorKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    tabviewController = TabController(length: 3, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    mediaQueryData = MediaQuery.of(context);
    return SafeArea(
        child: Scaffold(
            appBar: _buildAppBar(context),
            body: SizedBox(
                width: mediaQueryData.size.width,
                child: SingleChildScrollView(
                    child: Column(children: [
                  Divider(),
                  SizedBox(height: 29.v),
                  SizedBox(
                      height: 696.v,
                      width: double.maxFinite,
                      child: Stack(alignment: Alignment.center, children: [
                        _buildNinety(context),
                        Align(
                            alignment: Alignment.center,
                            child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  CustomImageView(
                                      imagePath:
                                          ImageConstant.imgProfilePicture75x75,
                                      height: 75.adaptSize,
                                      width: 75.adaptSize,
                                      radius: BorderRadius.circular(37.h)),
                                  SizedBox(height: 16.v),
                                  Text("Ardito Saputra",
                                      style: CustomTextStyles
                                          .titleMediumSemiBold18),
                                  SizedBox(height: 13.v),
                                  SizedBox(
                                      width: 275.h,
                                      child: Text(
                                          "Aenean interdum risus nulla in purus convallis volutpat consectetur mi rhoncus eu lacinia est amet",
                                          maxLines: 3,
                                          overflow: TextOverflow.ellipsis,
                                          textAlign: TextAlign.center,
                                          style: CustomTextStyles
                                              .bodySmallGray800)),
                                  SizedBox(height: 29.v),
                                  Padding(
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 82.h),
                                      child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Column(children: [
                                              Text("58",
                                                  style: CustomTextStyles
                                                      .titleMediumSemiBold_1),
                                              SizedBox(height: 9.v),
                                              Text("Posts",
                                                  style: CustomTextStyles
                                                      .bodySmallGray800)
                                            ]),
                                            Spacer(flex: 50),
                                            Column(children: [
                                              Text("486",
                                                  style: CustomTextStyles
                                                      .titleMediumSemiBold_1),
                                              SizedBox(height: 9.v),
                                              Text("Follower",
                                                  style: CustomTextStyles
                                                      .bodySmallGray800)
                                            ]),
                                            Spacer(flex: 50),
                                            Column(children: [
                                              Text("397",
                                                  style: CustomTextStyles
                                                      .titleMediumSemiBold_1),
                                              SizedBox(height: 10.v),
                                              Text("Following",
                                                  style: CustomTextStyles
                                                      .bodySmallGray800)
                                            ])
                                          ])),
                                  SizedBox(height: 29.v),
                                  _buildTabview(context),
                                  _buildTabBarView(context)
                                ]))
                      ]))
                ]))),
            bottomNavigationBar: _buildBottomBar(context)));
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return CustomAppBar(
        leadingWidth: 40.h,
        leading: AppbarLeadingImage(
            imagePath: ImageConstant.imgDesign,
            margin: EdgeInsets.only(left: 20.h, top: 43.v, bottom: 33.v),
            onTap: () {
              onTapDesign(context);
            }),
        title:
            AppbarTitle(text: "Profile", margin: EdgeInsets.only(left: 20.h)),
        actions: [
          AppbarTrailingImage(
              imagePath: ImageConstant.img63SettingsCog,
              margin: EdgeInsets.fromLTRB(20.h, 36.v, 20.h, 26.v),
              onTap: () {
                onTapSettingsCog(context);
              })
        ]);
  }

  /// Section Widget
  Widget _buildNinety(BuildContext context) {
    return Align(
        alignment: Alignment.bottomCenter,
        child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [Divider(), SizedBox(height: 318.v), Divider()]));
  }

  /// Section Widget
  Widget _buildTabview(BuildContext context) {
    return Container(
        height: 48.v,
        width: 350.h,
        child: TabBar(
            controller: tabviewController,
            labelPadding: EdgeInsets.zero,
            labelColor: theme.colorScheme.onPrimaryContainer,
            labelStyle: TextStyle(
                fontSize: 16.fSize,
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w500),
            unselectedLabelColor: appTheme.gray40001,
            unselectedLabelStyle: TextStyle(
                fontSize: 16.fSize,
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w500),
            indicator: BoxDecoration(
                color: theme.colorScheme.primary,
                borderRadius: BorderRadius.circular(8.h)),
            tabs: [
              Tab(child: Text("Edit Profile")),
              Tab(child: Text("Donation")),
              Tab(child: Text("Case"))
            ]));
  }

  Widget _buildTabBarView(BuildContext context) {
    return SizedBox(
        height: 349.v,
        child: TabBarView(
            controller: tabviewController,
            children: [ProfilePage(), ProfilePage(), ProfilePage()]));
  }

  Widget _buildBottomBar(BuildContext context) {
    return CustomBottomBar(onChanged: (BottomBarEnum type) {});
  }

  onTapDesign(BuildContext context) {
    Navigator.pushNamed(context, AppRoutes.homeScreen);
  }

  onTapSettingsCog(BuildContext context) {
    Navigator.pushNamed(context, AppRoutes.settingsScreen);
  }
}
