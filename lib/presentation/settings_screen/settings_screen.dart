import 'package:ayush_s_application2/core/app_export.dart';
import 'package:ayush_s_application2/widgets/app_bar/appbar_leading_image.dart';
import 'package:ayush_s_application2/widgets/app_bar/appbar_title.dart';
import 'package:ayush_s_application2/widgets/app_bar/custom_app_bar.dart';
import 'package:ayush_s_application2/widgets/custom_search_view.dart';
import 'package:flutter/material.dart';

// ignore_for_file: must_be_immutable
class SettingsScreen extends StatelessWidget {
  SettingsScreen({Key? key}) : super(key: key);

  TextEditingController searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    mediaQueryData = MediaQuery.of(context);
    return SafeArea(
        child: Scaffold(
            resizeToAvoidBottomInset: false,
            appBar: _buildAppBar(context),
            body: SizedBox(
                width: double.maxFinite,
                child: Column(children: [
                  Divider(),
                  SizedBox(height: 29.v),
                  _buildFiftyFive(context),
                  SizedBox(height: 25.v),
                  Divider(),
                  SizedBox(height: 17.v),
                  Padding(
                      padding: EdgeInsets.only(left: 20.h, right: 16.h),
                      child: CustomSearchView(
                          controller: searchController,
                          hintText: "Search for a setting..")),
                  SizedBox(height: 33.v),
                  Padding(
                      padding: EdgeInsets.only(left: 53.h, right: 46.h),
                      child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                                padding: EdgeInsets.only(bottom: 2.v),
                                child: _buildThree(context,
                                    image: ImageConstant
                                        .imgFreeAccount14393731214443)),
                            Container(
                                height: 25.v,
                                width: 139.h,
                                margin: EdgeInsets.only(left: 10.h, top: 4.v),
                                child: Stack(
                                    alignment: Alignment.bottomCenter,
                                    children: [
                                      Align(
                                          alignment: Alignment.bottomCenter,
                                          child: Text("Account and App ",
                                              style: theme.textTheme.bodyLarge))
                                    ])),
                            Spacer(),
                            Padding(
                                padding: EdgeInsets.only(top: 4.v, bottom: 7.v),
                                child: _buildSix(context))
                          ])),
                  SizedBox(height: 11.v),
                  _buildTen(context),
                  SizedBox(height: 13.v),
                  Padding(
                      padding: EdgeInsets.only(left: 53.h, right: 46.h),
                      child: _buildFiftySeven(context,
                          image:
                              ImageConstant.imgFreeAccount1439373121444328x28,
                          notification: "Privacy & Security")),
                  SizedBox(height: 12.v),
                  Divider(indent: 35.h, endIndent: 34.h),
                  SizedBox(height: 13.v),
                  Padding(
                      padding: EdgeInsets.only(left: 53.h, right: 46.h),
                      child: _buildFiftySeven(context,
                          image: ImageConstant.imgFreeAccount143937312144431,
                          notification: "Notification")),
                  SizedBox(height: 14.v),
                  Divider(indent: 35.h, endIndent: 34.h),
                  SizedBox(height: 13.v),
                  Padding(
                      padding: EdgeInsets.only(left: 53.h, right: 46.h),
                      child: _buildSixtySeven(context,
                          image: ImageConstant.imgFreeAccount143937312144432,
                          donations: "Case Progress")),
                  SizedBox(height: 11.v),
                  _buildTen(context),
                  SizedBox(height: 13.v),
                  Padding(
                      padding: EdgeInsets.only(left: 53.h, right: 46.h),
                      child: _buildFiftySeven(context,
                          image: ImageConstant.imgFreeAccount143937312144433,
                          notification: "Access Adult Zone")),
                  SizedBox(height: 13.v),
                  Divider(indent: 35.h, endIndent: 34.h),
                  SizedBox(height: 12.v),
                  Padding(
                      padding: EdgeInsets.symmetric(horizontal: 46.h),
                      child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SizedBox(
                                height: 34.adaptSize,
                                width: 34.adaptSize,
                                child: Stack(
                                    alignment: Alignment.center,
                                    children: [
                                      CustomImageView(
                                          imagePath: ImageConstant
                                              .imgFreeAccount14393731214443,
                                          height: 28.adaptSize,
                                          width: 28.adaptSize,
                                          alignment: Alignment.topRight,
                                          margin: EdgeInsets.only(top: 1.v)),
                                      CustomImageView(
                                          imagePath: ImageConstant
                                              .imgFreeAccount1439373121444334x34,
                                          height: 34.adaptSize,
                                          width: 34.adaptSize,
                                          alignment: Alignment.center)
                                    ])),
                            Padding(
                                padding: EdgeInsets.only(
                                    left: 10.h, top: 5.v, bottom: 4.v),
                                child: Text("Post Controls  ",
                                    style: theme.textTheme.bodyLarge)),
                            Spacer(),
                            Padding(
                                padding:
                                    EdgeInsets.only(top: 5.v, bottom: 10.v),
                                child: _buildSix(context))
                          ])),
                  SizedBox(height: 9.v),
                  _buildTen(context),
                  SizedBox(height: 13.v),
                  Padding(
                      padding: EdgeInsets.only(left: 53.h, right: 46.h),
                      child: _buildFiftySeven(context,
                          image: ImageConstant.imgFreeAccount143937312144434,
                          notification: "Parental Control")),
                  SizedBox(height: 13.v),
                  Divider(indent: 35.h, endIndent: 34.h),
                  SizedBox(height: 13.v),
                  Padding(
                      padding: EdgeInsets.only(left: 53.h, right: 46.h),
                      child: _buildSixtySeven(context,
                          image: ImageConstant.imgFreeAccount143937312144435,
                          donations: "Donations")),
                  SizedBox(height: 14.v),
                  _buildTen(context),
                  SizedBox(height: 13.v),
                  Padding(
                      padding: EdgeInsets.only(left: 53.h, right: 46.h),
                      child: _buildFiftySeven(context,
                          image: ImageConstant.imgFreeAccount143937312144436,
                          notification: "Help And Support")),
                  SizedBox(height: 5.v)
                ]))));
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
            AppbarTitle(text: "Settings", margin: EdgeInsets.only(left: 20.h)));
  }

  Widget _buildFiftyFive(BuildContext context) {
    return Align(
        alignment: Alignment.centerLeft,
        child: Padding(
            padding: EdgeInsets.only(left: 20.h, right: 46.h),
            child: Row(children: [
              CustomImageView(
                  imagePath: ImageConstant.imgProfilePicture94x94,
                  height: 94.adaptSize,
                  width: 94.adaptSize,
                  radius: BorderRadius.circular(47.h)),
              Container(
                  height: 64.v,
                  width: 235.h,
                  margin: EdgeInsets.only(left: 27.h, top: 18.v, bottom: 11.v),
                  child: Stack(alignment: Alignment.topLeft, children: [
                    Align(
                        alignment: Alignment.bottomCenter,
                        child: Padding(
                            padding: EdgeInsets.only(right: 28.h),
                            child: Text("Ardito Saputra",
                                style: theme.textTheme.headlineLarge))),
                    Align(
                        alignment: Alignment.topLeft,
                        child: Padding(
                            padding: EdgeInsets.only(left: 5.h),
                            child: Text("Hello,",
                                style: CustomTextStyles.titleMediumBlack900)))
                  ]))
            ])));
  }

  Widget _buildFiftySeven(
    BuildContext context, {
    required String image,
    required String notification,
  }) {
    return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomImageView(
              imagePath: image, height: 28.adaptSize, width: 28.adaptSize),
          Padding(
              padding: EdgeInsets.only(left: 10.h, top: 3.v),
              child: Text(notification,
                  style: theme.textTheme.bodyLarge!
                      .copyWith(color: appTheme.black900))),
          Spacer(),
          CustomImageView(
              imagePath: ImageConstant.img322131,
              height: 19.adaptSize,
              width: 19.adaptSize,
              margin: EdgeInsets.only(top: 4.v, bottom: 5.v))
        ]);
  }

  Widget _buildThree(
    BuildContext context, {
    required String image,
  }) {
    return SizedBox(
        height: 28.adaptSize,
        width: 28.adaptSize,
        child: Stack(alignment: Alignment.center, children: [
          CustomImageView(
              imagePath: ImageConstant.imgFreeAccount14393731214443,
              height: 28.adaptSize,
              width: 28.adaptSize,
              alignment: Alignment.center),
          CustomImageView(
              imagePath: image,
              height: 28.adaptSize,
              width: 28.adaptSize,
              alignment: Alignment.center)
        ]));
  }

  Widget _buildSix(BuildContext context) {
    return SizedBox(
        height: 19.adaptSize,
        width: 19.adaptSize,
        child: Stack(alignment: Alignment.center, children: [
          CustomImageView(
              imagePath: ImageConstant.img322131,
              height: 19.adaptSize,
              width: 19.adaptSize,
              alignment: Alignment.center),
          CustomImageView(
              imagePath: ImageConstant.img322131,
              height: 19.adaptSize,
              width: 19.adaptSize,
              alignment: Alignment.center)
        ]));
  }

  Widget _buildTen(BuildContext context) {
    return SizedBox(
        height: 1.v,
        width: 344.h,
        child: Stack(alignment: Alignment.center, children: [
          Align(
              alignment: Alignment.center,
              child: SizedBox(width: 344.h, child: Divider())),
          Align(
              alignment: Alignment.center,
              child: SizedBox(width: 344.h, child: Divider()))
        ]));
  }

  Widget _buildSixtySeven(
    BuildContext context, {
    required String image,
    required String donations,
  }) {
    return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
              height: 28.adaptSize,
              width: 28.adaptSize,
              child: Stack(alignment: Alignment.center, children: [
                CustomImageView(
                    imagePath: ImageConstant.imgFreeAccount14393731214443,
                    height: 28.adaptSize,
                    width: 28.adaptSize,
                    alignment: Alignment.center),
                CustomImageView(
                    imagePath: image,
                    height: 28.adaptSize,
                    width: 28.adaptSize,
                    alignment: Alignment.center)
              ])),
          Padding(
              padding: EdgeInsets.only(left: 10.h, top: 3.v),
              child: Text(donations,
                  style: theme.textTheme.bodyLarge!
                      .copyWith(color: appTheme.black900))),
          Spacer(),
          Container(
              height: 19.adaptSize,
              width: 19.adaptSize,
              margin: EdgeInsets.only(top: 4.v, bottom: 5.v),
              child: Stack(alignment: Alignment.center, children: [
                CustomImageView(
                    imagePath: ImageConstant.img322131,
                    height: 19.adaptSize,
                    width: 19.adaptSize,
                    alignment: Alignment.center),
                CustomImageView(
                    imagePath: ImageConstant.img322131,
                    height: 19.adaptSize,
                    width: 19.adaptSize,
                    alignment: Alignment.center)
              ]))
        ]);
  }

  onTapDesign(BuildContext context) {
    Navigator.pushNamed(context, AppRoutes.profileTabContainerScreen);
  }
}
