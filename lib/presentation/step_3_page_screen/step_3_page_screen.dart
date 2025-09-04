import 'package:flutter/material.dart';
import 'package:ayush_s_application2/core/app_export.dart';
import 'package:ayush_s_application2/widgets/custom_elevated_button.dart';

class Step3PageScreen extends StatelessWidget {
  const Step3PageScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    mediaQueryData = MediaQuery.of(context);

    return SafeArea(
      child: Scaffold(
        body: Container(
          width: double.maxFinite,
          padding: EdgeInsets.symmetric(horizontal: 32.h),
          child: Column(
            children: [
              SizedBox(height: 98.v),
              CustomImageView(
                imagePath: ImageConstant.imgFindingBrilliant,
                height: 350.adaptSize,
                width: 350.adaptSize,
              ),
              SizedBox(height: 31.v),
              Text(
                "Step - 3",
                style: theme.textTheme.headlineLarge,
              ),
              SizedBox(height: 22.v),
              Container(
                width: 310.h,
                margin: EdgeInsets.only(
                  left: 20.h,
                  right: 19.h,
                ),
                child: Text(
                  "Launch A Secret Investigation And Get Help In Your Case!",
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: CustomTextStyles.bodyLargeGray40001,
                ),
              ),
              Spacer(),
              CustomElevatedButton(
                height: 55.v,
                text: "Get Started",
                margin: EdgeInsets.only(
                  left: 18.h,
                  right: 17.h,
                ),
                buttonStyle: CustomButtonStyles.fillPrimary,
                buttonTextStyle:
                    CustomTextStyles.titleMediumOnPrimaryContainer18_1,
                onPressed: () {
                  // Navigate to HomeScreen using named route
                  Navigator.pushReplacementNamed(context, AppRoutes.homeScreen);
                  print("Step-3 Works");
                },
                onTap: () {},
              ),
              CustomImageView(
                imagePath: ImageConstant.imgFrame3Amber20070x110,
                height: 70.v,
                width: 110.h,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
