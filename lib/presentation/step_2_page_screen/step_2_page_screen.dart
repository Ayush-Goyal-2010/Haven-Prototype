import 'package:flutter/material.dart';
import 'package:ayush_s_application2/core/app_export.dart';

class Step2PageScreen extends StatelessWidget {
  const Step2PageScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    mediaQueryData = MediaQuery.of(context);

    return SafeArea(
      child: Scaffold(
        body: GestureDetector(
          onHorizontalDragEnd: (details) {
            if (details.primaryVelocity! > 0) {
              Navigator.pushNamed(context, AppRoutes.step1PageScreen);
            } else if (details.primaryVelocity! < 0) {
              Navigator.pushNamed(context, AppRoutes.step3PageScreen);
            }
          },
          child: Container(
            width: double.maxFinite,
            padding: EdgeInsets.symmetric(horizontal: 30.h),
            child: Column(
              children: [
                SizedBox(height: 30.v),
                Align(
                  alignment: Alignment.centerRight,
                  child: GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context, AppRoutes.step3PageScreen);
                    },
                    child: Text(
                      "Skip",
                      style: CustomTextStyles.bodySmallOnPrimary,
                    ),
                  ),
                ),
                SizedBox(height: 49.v),
                CustomImageView(
                  imagePath: ImageConstant.imgPleasantSurpriseCuate,
                  height: 350.adaptSize,
                  width: 350.adaptSize,
                ),
                SizedBox(height: 31.v),
                Text(
                  "Step - 2",
                  style: theme.textTheme.headlineLarge,
                ),
                SizedBox(height: 22.v),
                Container(
                  width: 296.h,
                  margin: EdgeInsets.symmetric(horizontal: 28.h),
                  child: Text(
                    "Then, Give Your Information To The Chatbot About Your Problem At Your Own Pace",
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: CustomTextStyles.bodyLargeGray40001,
                  ),
                ),
                Spacer(),
                CustomImageView(
                  imagePath: ImageConstant.imgFrame3Amber200,
                  height: 40.v,
                  width: 110.h,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
