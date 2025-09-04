import 'package:ayush_s_application2/core/app_export.dart';
import 'package:ayush_s_application2/widgets/custom_elevated_button.dart';
import 'package:ayush_s_application2/widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';

// ignore: must_be_immutable
class ForgotPageScreen extends StatelessWidget {
  ForgotPageScreen({Key? key}) : super(key: key);

  TextEditingController fullNameController = TextEditingController();

  GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    mediaQueryData = MediaQuery.of(context);
    ThemeData theme = Theme.of(context);

    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        body: Center(
          child: Form(
            key: _formKey,
            child: Container(
              width: 375.h,
              padding: EdgeInsets.symmetric(horizontal: 20.h, vertical: 46.v),
              child: Column(
                children: [
                  _buildEightyFive(context),
                  SizedBox(height: 42.v),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 19.h),
                    child: CustomTextFormField(
                      controller: fullNameController,
                      hintText: "Full Name",
                      hintStyle: CustomTextStyles.bodyMediumBlack900,
                      textInputAction: TextInputAction.done,
                    ),
                  ),
                  SizedBox(height: 18.v),
                  SizedBox(
                    height: 49.v,
                    width: 296.h,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Padding(
                            padding: EdgeInsets.only(left: 16.h),
                            child: Text(
                              "Email Address",
                              style: theme.textTheme.bodyMedium,
                            ),
                          ),
                        ),
                        Align(
                          alignment: Alignment.center,
                          child: Container(
                            height: 49.v,
                            width: 296.h,
                            decoration: BoxDecoration(
                              color: appTheme.blueGray1007c,
                              borderRadius: BorderRadius.circular(15.h),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 7.v),
                  Align(
                    alignment: Alignment.centerRight,
                    child: GestureDetector(
                      onTap: () {
                        onTapTxtGetBackToLogin(context);
                      },
                      child: Padding(
                        padding: EdgeInsets.only(right: 19.h),
                        child: Text(
                          "Get Back To Login",
                          style: theme.textTheme.labelMedium,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 16.v),
                  CustomElevatedButton(
                    text: "SEND CODE",
                    margin: EdgeInsets.symmetric(horizontal: 19.h),
                    onPressed: () {
                      onTapSENDCODE(context);
                    },
                    onTap: () {},
                  ),
                  SizedBox(height: 5.v),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEightyFive(BuildContext context) {
    return SizedBox(
      height: 262.v,
      width: 332.h,
      child: Stack(
        alignment: Alignment.topLeft,
        children: [
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: EdgeInsets.only(bottom: 10.v),
              child: Text(
                "FORGOT ?",
                style: theme.textTheme.displayMedium,
              ),
            ),
          ),
          CustomImageView(
            imagePath: ImageConstant.imgBglogo1,
            height: 189.v,
            width: 165.h,
            alignment: Alignment.topLeft,
            margin: EdgeInsets.only(left: 77.h),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Text(
              "Please Enter Your Email and Full Name",
              textAlign: TextAlign.center,
              style: CustomTextStyles.bodyLargeErrorContainer,
            ),
          ),
        ],
      ),
    );
  }

  void onTapTxtGetBackToLogin(BuildContext context) {
    Navigator.pushNamed(context, AppRoutes.loginPageScreen);
  }

  void onTapSENDCODE(BuildContext context) {
    Navigator.pushNamed(context, AppRoutes.verifyPageScreen);
  }
}
