import 'package:flutter/material.dart';
import 'package:ayush_s_application2/core/app_export.dart';

class Step1PageScreen extends StatelessWidget {
  const Step1PageScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    mediaQueryData = MediaQuery.of(context);
    return SafeArea(
      child: Scaffold(
        body: GestureDetector(
          onVerticalDragEnd: (details) {
            if (details.primaryVelocity! < 0) {
              Navigator.pushNamed(context, AppRoutes.step2PageScreen);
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
                  imagePath: ImageConstant.imgLightBulbCuate,
                  height: 350.adaptSize,
                  width: 350.adaptSize,
                ),
                SizedBox(height: 21.v),
                Text(
                  "Step - 1",
                  style: theme.textTheme.headlineLarge,
                ),
                SizedBox(height: 22.v),
                Container(
                  width: 319.h,
                  margin: EdgeInsets.symmetric(horizontal: 17.h),
                  child: Text(
                    "Firstly, Upload A Post With Your Problem And Receive Support From Fellow Users Of The App",
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: CustomTextStyles.bodyLargeGray40001,
                  ),
                ),
                Spacer(),
                CustomImageView(
                  imagePath: ImageConstant.imgFrame3,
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
