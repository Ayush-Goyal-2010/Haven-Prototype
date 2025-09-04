// ignore_for_file: must_be_immutable

import 'package:ayush_s_application2/core/app_export.dart';
import 'package:ayush_s_application2/widgets/app_bar/appbar_subtitle.dart';
import 'package:ayush_s_application2/widgets/app_bar/custom_app_bar.dart';
import 'package:ayush_s_application2/widgets/custom_bottom_bar.dart';
import 'package:flutter/material.dart';

void main() => runApp(HomeScreen());

class HomeScreen extends StatelessWidget {
  HomeScreen({Key? key}) : super(key: key);

  GlobalKey<NavigatorState> navigatorKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    mediaQueryData = MediaQuery.of(context);
    return SafeArea(
      child: Scaffold(
        appBar: _buildAppBar(context),
        body: SizedBox(
          width: 376.h,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              SizedBox(height: 14.v),
              SizedBox(
                height: 650.v,
                width: 375.h,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Align(
                      alignment: Alignment.topCenter,
                      child: Padding(
                        padding: EdgeInsets.only(top: 96.v),
                      ),
                    ),
                    Align(
                      alignment: Alignment.center,
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 18.h),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildFrameFifteen(context),
                            SizedBox(height: 10.v),
                            Container(
                              margin: EdgeInsets.only(right: 23.h),
                              child: Text(
                                "Once upon a time, in a quiet little village, there lived a brave little girl named Lily. Lily had big, bright eyes and a smile that could light up the darkest of rooms. One day when she was returning home from school a man started following her and offered her a chocolate. Being a little girls she happily took it, but then that man started touching her private parts. Although she didn't know much, she still felt that it was wrong. After coming back home she thought about it and then finally decided to tell her mom about it. As soon as she told her mom she felt as if a burden had been lifted off her shoulders and now she had also learnt about the difference between a safe touch and bad touch.",
                                maxLines: 19,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.black,
                                  fontWeight: FontWeight.w300,
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ),
                            SizedBox(height: 1.v),
                            CustomImageView(
                              imagePath: ImageConstant.imgRectangle2,
                              height: 250.v,
                              width: 365.h,
                              radius: BorderRadius.circular(4.h),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Spacer(),
              _buildThirtyThree(context),
            ],
          ),
        ),
        bottomNavigationBar: _buildBottomBar(context),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return CustomAppBar(
      height: 78.v,
      centerTitle: true,
      title: Padding(
        padding: EdgeInsets.only(top: 27.v),
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 18.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AppbarSubtitle(
                    text: "Haven",
                    fontStyle: TextStyle(
                      fontSize:
                          24, // Adjust the font size as per your requirement
                    ),
                  ),
                  Row(
                    children: [
                      _buildAppBarIcon(
                        imagePath: ImageConstant.imgImage2,
                        onTap: () {
                          Navigator.pushNamed(context, AppRoutes.chatPage);
                        },
                      ),
                      _buildAppBarIcon(
                        imagePath: ImageConstant.imgSearch,
                        onTap: () {
                          // Do nothing when the second icon is clicked
                        },
                      ),
                      _buildAppBarIcon(
                        imagePath: ImageConstant.imgDesignOnerrorcontainer,
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            AppRoutes.notificationsScreen,
                          );
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 5.v),
            SizedBox(width: 375.h),
          ],
        ),
      ),
      styleType: Style.bgFill,
    );
  }

  Widget _buildFrameFifteen(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(right: 29.h),
      child: Row(
        children: [
          CustomImageView(
            imagePath: ImageConstant.imgRectangle2,
            height: 56.adaptSize,
            width: 56.adaptSize,
            radius: BorderRadius.circular(
              25.h,
            ),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(left: 13.h, top: 4.v),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Brave Little Lily: A Story of Courage",
                    style: TextStyle(
                        fontSize: 13,
                        color: Colors.black,
                        fontWeight: FontWeight.w400),
                    selectionColor: Colors.black,
                  ),
                  Text("New Delhi, India",
                      style: CustomTextStyles.bodySmallGray40001),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildThirtyThree(BuildContext context) {
    return Container(
      height: 77.v,
      width: 375.h,
      padding: EdgeInsets.symmetric(vertical: 15.v),
      child: Stack(
        alignment: Alignment.centerRight,
        children: [
          Align(
            alignment: Alignment.bottomCenter,
            child: SizedBox(width: 375.h, child: Divider()),
          ),
        ],
      ),
    );
  }

  Widget _buildAppBarIcon({
    required String imagePath,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 8.h),
        child: CustomImageView(
          imagePath: imagePath,
          height: 22.v,
          width: 22.h,
          color: appTheme.gray40001,
        ),
      ),
    );
  }

  Widget _buildBottomBar(BuildContext context) {
    return CustomBottomBar(onChanged: (BottomBarEnum type) {});
  }
}
