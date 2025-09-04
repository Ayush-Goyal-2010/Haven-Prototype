import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:ayush_s_application2/core/app_export.dart';

class WelcomePageScreen extends StatelessWidget {
  const WelcomePageScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    mediaQueryData = MediaQuery.of(context);

    return Center(
      child: SafeArea(
        child: Scaffold(
          body: SingleChildScrollView(
            child: Center(
              child: Padding(
                padding: EdgeInsets.only(
                  top: 10.v,
                  right: 10.h,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      height: 560.v,
                      width: 360.h,
                      child: Stack(
                        alignment: Alignment.bottomCenter,
                        children: [
                          CustomImageView(
                            imagePath: ImageConstant.img1000F58225879,
                            height: 522.v,
                            width: 435.h,
                            alignment: Alignment.topCenter,
                          ),
                          Align(
                            alignment: Alignment.bottomCenter,
                            child: SizedBox(
                              width: 200.h,
                              child: Padding(
                                padding: EdgeInsets.only(top: 100.0),
                                child: Text(
                                  "Welcome to\nHaven",
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  textAlign: TextAlign.center,
                                  style: theme.textTheme.headlineMedium,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 20.v),
                    Align(
                      alignment: Alignment.center,
                      child: SizedBox(
                        height: 40.v,
                        width: 211.h,
                        child: Stack(
                          alignment: Alignment.topCenter,
                          children: [
                            Align(
                              alignment: Alignment.bottomCenter,
                              child: RichText(
                                text: TextSpan(
                                  children: [
                                    TextSpan(
                                      text: "Coming Back? Go and",
                                      style: CustomTextStyles.bodyMediumGray400,
                                    ),
                                    TextSpan(text: " "),
                                    TextSpan(
                                      text: "Log In ",
                                      style: CustomTextStyles.bodyMediumCyan700,
                                      recognizer: TapGestureRecognizer()
                                        ..onTap = () {
                                          onTapTxtLogin(context);
                                        },
                                    ),
                                  ],
                                ),
                                textAlign: TextAlign.left,
                              ),
                            ),
                            Align(
                              alignment: Alignment.topCenter,
                              child: GestureDetector(
                                onTap: () {
                                  onTapTxtLogin(context);
                                },
                                child: RichText(
                                  text: TextSpan(
                                    children: [
                                      TextSpan(
                                        text: "First Time? Go and ",
                                        style: CustomTextStyles
                                            .bodyMediumGray40001,
                                      ),
                                      TextSpan(
                                        text: "Sign Up\n",
                                        style: CustomTextStyles
                                            .bodyMediumCyan70001,
                                        recognizer: TapGestureRecognizer()
                                          ..onTap = () {
                                            onTapTxtSignUp(context);
                                          },
                                      ),
                                    ],
                                  ),
                                  textAlign: TextAlign.left,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 5.v),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  onTapTxtSignUp(BuildContext context) {
    Navigator.pushNamed(context, AppRoutes.signUpPageScreen);
  }

  onTapTxtLogin(BuildContext context) {
    Navigator.pushNamed(context, AppRoutes.loginPageScreen);
  }
}
