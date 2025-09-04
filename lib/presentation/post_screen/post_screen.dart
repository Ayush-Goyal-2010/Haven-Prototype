import 'package:ayush_s_application2/core/app_export.dart';
import 'package:ayush_s_application2/widgets/app_bar/appbar_leading_image.dart';
import 'package:ayush_s_application2/widgets/app_bar/appbar_title.dart';
import 'package:ayush_s_application2/widgets/app_bar/custom_app_bar.dart';
import 'package:ayush_s_application2/widgets/custom_bottom_bar.dart';
import 'package:ayush_s_application2/widgets/custom_elevated_button.dart';
import 'package:ayush_s_application2/widgets/custom_text_form_field.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

// ignore_for_file: must_be_immutable
class PostScreen extends StatelessWidget {
  PostScreen({Key? key}) : super(key: key);

  TextEditingController twentyEightController = TextEditingController();

  GlobalKey<NavigatorState> navigatorKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    mediaQueryData = MediaQuery.of(context);
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        appBar: _buildAppBar(context),
        body: SizedBox(
          width: mediaQueryData.size.width,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 13.v),
              Padding(
                padding: EdgeInsets.only(left: 18.h),
                child: Row(
                  children: [
                    CustomImageView(
                      imagePath: ImageConstant.imgBadges,
                      height: 54.adaptSize,
                      width: 54.adaptSize,
                    ),
                    Padding(
                      padding:
                          EdgeInsets.only(left: 13.h, top: 5.v, bottom: 2.v),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Ardito Saputra",
                              style: theme.textTheme.titleMedium),
                          Text("Manchester, UK",
                              style: CustomTextStyles.bodyMediumGray40001),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20.v),
              Padding(
                padding: EdgeInsets.only(left: 18.h),
                child: Text(
                  "Add Picture / Video / Audio Recording",
                  style: TextStyle(
                      fontSize: 13.5,
                      color: Colors.black,
                      fontWeight: FontWeight.w500),
                ),
              ),
              SizedBox(height: 8.v),
              CustomImageView(
                imagePath: ImageConstant.imgGroup3,
                height: 65.v,
                width: 129.h,
                margin: EdgeInsets.only(left: 18.h),
              ),
              SizedBox(height: 18.v),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 18.h),
                child: CustomTextFormField(
                  controller: twentyEightController,
                  hintText: "Type something here..",
                  textInputAction: TextInputAction.done,
                  alignment: Alignment.center,
                  maxLines: 12,
                ),
              ),
              Spacer(),
              CustomElevatedButton(
                text: "Posting Now",
                margin: EdgeInsets.only(left: 45.h, right: 44.h),
                buttonStyle: CustomButtonStyles.fillPrimary,
                buttonTextStyle:
                    CustomTextStyles.titleMediumOnPrimaryContainer_1,
                alignment: Alignment.center,
                onTap: () {
                  () async {
                    String postText = twentyEightController.text.trim();
                    if (postText.isEmpty) return;

                    await FirebaseFirestore.instance.collection('posts').add({
                      'text': postText,
                      'timestamp': FieldValue.serverTimestamp(),
                      'userId':
                          FirebaseAuth.instance.currentUser?.uid ?? "anonymous",
                    });

                    twentyEightController.clear();
                    Navigator.pushNamed(context, AppRoutes.homeScreen);
                  }();
                },
              ),
              SizedBox(height: 27.v),
            ],
          ),
        ),
        bottomNavigationBar: _buildBottomBar(context),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return CustomAppBar(
      leadingWidth: 40.h,
      leading: AppbarLeadingImage(
          imagePath: ImageConstant.imgDesign,
          margin: EdgeInsets.only(left: 20.h, top: 43.v, bottom: 33.v),
          onTap: () {
            onTapNavigateToHome(context);
          }),
      title: AppbarTitle(
          text: "Create a New Post", margin: EdgeInsets.only(left: 20.h)),
    );
  }

  Widget _buildLineOne(BuildContext context) {
    return SizedBox(
      height: 77.v,
      width: 375.h,
      child: Stack(alignment: Alignment.center, children: [
        Align(
          alignment: Alignment.topCenter,
          child: SizedBox(width: 375.h, child: Divider()),
        ),
        Align(
          alignment: Alignment.center,
          child: Container(
            height: 77.v,
            width: 375.h,
            padding: EdgeInsets.symmetric(vertical: 21.v),
            child: Stack(alignment: Alignment.bottomRight, children: [
              CustomImageView(
                imagePath: ImageConstant.imgFrame1Gray40001,
                height: 18.v,
                width: 375.h,
                alignment: Alignment.center,
              ),
              Opacity(
                opacity: 0.9,
                child: CustomImageView(
                  imagePath: ImageConstant.imgConfetti,
                  height: 31.v,
                  width: 34.h,
                  alignment: Alignment.bottomRight,
                  margin: EdgeInsets.only(right: 126.h),
                  onTap: () {
                    onTapImgScreenshot(context);
                  },
                ),
              ),
            ]),
          ),
        ),
      ]),
    );
  }

  onTapSettingsCog(BuildContext context) {
    Navigator.pushNamed(context, AppRoutes.settingsScreen);
  }

  onTapNavigateToHome(BuildContext context) {
    Navigator.pushNamed(context, AppRoutes.homeScreen);
  }

  Widget _buildBottomBar(BuildContext context) {
    return CustomBottomBar(onChanged: (BottomBarEnum type) {});
  }

  onTapCreateNewPost(BuildContext context) {
    Navigator.pushNamed(context, AppRoutes.homeScreen);
  }

  onTapImgScreenshot(BuildContext context) {
    Navigator.pushNamed(context, AppRoutes.funActivitiesContainerScreen);
  }
}
