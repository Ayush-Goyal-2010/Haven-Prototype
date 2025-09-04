import 'package:ayush_s_application2/core/app_export.dart';
import 'package:ayush_s_application2/widgets/custom_elevated_button.dart';
import 'package:ayush_s_application2/widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';

// ignore: must_be_immutable
class VerifyPageScreen extends StatelessWidget {
  VerifyPageScreen({Key? key}) : super(key: key);

  TextEditingController codeController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    mediaQueryData = MediaQuery.of(context);
    ThemeData theme = Theme.of(context);

    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        body: Center(
          child: Container(
            width: 375.h,
            padding: EdgeInsets.symmetric(horizontal: 39.h, vertical: 46.v),
            child: Column(
              children: [
                SizedBox(
                  height: 263.v,
                  width: 237.h,
                  child: Stack(
                    alignment: Alignment.topLeft,
                    children: [
                      Align(
                        alignment: Alignment.bottomLeft,
                        child: Padding(
                          padding: EdgeInsets.only(left: 22.h, bottom: 9.v),
                          child: Text(
                            "VERIFY",
                            style: theme.textTheme.displayMedium,
                          ),
                        ),
                      ),
                      CustomImageView(
                        imagePath: ImageConstant.imgBglogo1,
                        height: 189.v,
                        width: 165.h,
                        alignment: Alignment.topLeft,
                        margin: EdgeInsets.only(left: 28.h),
                      ),
                      Align(
                        alignment: Alignment.bottomCenter,
                        child: Text(
                          "Please Enter The Code Sent",
                          textAlign: TextAlign.center,
                          style: CustomTextStyles.bodyLargeErrorContainer,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 41.v),
                CustomTextFormField(
                  controller: codeController,
                  hintText: "Code",
                  hintStyle: CustomTextStyles.bodyMediumBlack900,
                  textInputAction: TextInputAction.done,
                ),
                SizedBox(height: 15.v),
                CustomElevatedButton(
                  text: "LOGIN",
                  onPressed: () {
                    onTapLOGIN(context);
                  },
                  onTap: () {},
                ),
                SizedBox(height: 5.v),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void onTapLOGIN(BuildContext context) {
    Navigator.pushNamed(context, AppRoutes.step1PageScreen);
  }
}
