import 'package:ayush_s_application2/core/app_export.dart';
import 'package:ayush_s_application2/global/common/toast.dart';
import 'package:ayush_s_application2/user_auth/firebase_auth_implementation/firebase_auth_services.dart';
import 'package:ayush_s_application2/widgets/custom_elevated_button.dart';
import 'package:ayush_s_application2/widgets/custom_text_form_field.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class LoginPageScreen extends StatefulWidget {
  LoginPageScreen({Key? key}) : super(key: key);

  @override
  _LoginPageScreenState createState() => _LoginPageScreenState();
}

class _LoginPageScreenState extends State<LoginPageScreen> {
  TextEditingController fullNameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final FirebaseAuthService _auth = FirebaseAuthService();

  @override
  Widget build(BuildContext context) {
    // ignore: unused_local_variable
    MediaQueryData mediaQueryData = MediaQuery.of(context);
    ThemeData theme = Theme.of(context);

    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        body: Center(
          child: Form(
            key: _formKey,
            child: Container(
              width: 375.h,
              padding: EdgeInsets.symmetric(horizontal: 39.h, vertical: 46.v),
              child: Column(
                children: [
                  SizedBox(
                    height: 270.v,
                    width: 248.h,
                    child: Stack(
                      alignment: Alignment.topLeft,
                      children: [
                        Align(
                          alignment: Alignment.bottomCenter,
                          child: Padding(
                            padding: EdgeInsets.only(bottom: 13.v),
                            child: Text(
                              "LOGIN",
                              style: theme.textTheme.displayMedium,
                            ),
                          ),
                        ),
                        CustomImageView(
                          imagePath: ImageConstant.imgBglogo1,
                          height: 189.v,
                          width: 165.h,
                          alignment: Alignment.topLeft,
                          margin: EdgeInsets.only(left: 36.h),
                        ),
                        Align(
                          alignment: Alignment.bottomCenter,
                          child: Text(
                            "Please login to your account",
                            textAlign: TextAlign.center,
                            style: CustomTextStyles.bodyLargeErrorContainer,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 34.v),
                  _buildFullName(context),
                  SizedBox(height: 18.v),
                  _buildEmail(context),
                  SizedBox(height: 18.v),
                  _buildPassword(context),
                  SizedBox(height: 6.v),
                  Align(
                    alignment: Alignment.centerRight,
                    child: GestureDetector(
                      onTap: () {
                        onTapTxtForgotPassword(context);
                      },
                      child: Text(
                        "Forgot Password?",
                        style: theme.textTheme.labelMedium,
                      ),
                    ),
                  ),
                  SizedBox(height: 15.v),
                  _buildLOGIN(context),
                  SizedBox(height: 5.v),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFullName(BuildContext context) {
    return CustomTextFormField(
      controller: fullNameController,
      hintText: "Full Name",
      hintStyle: CustomTextStyles.bodyMediumBlack900,
    );
  }

  Widget _buildEmail(BuildContext context) {
    return CustomTextFormField(
      controller: emailController,
      hintText: "Email Address",
      textInputType: TextInputType.emailAddress,
    );
  }

  Widget _buildPassword(BuildContext context) {
    return CustomTextFormField(
      controller: passwordController,
      hintText: "Password",
      textInputAction: TextInputAction.done,
      textInputType: TextInputType.visiblePassword,
      obscureText: true,
    );
  }

  Widget _buildLOGIN(BuildContext context) {
    return CustomElevatedButton(
      text: "LOGIN",
      onPressed: () {
        signIn(context);
      },
      onTap: () {
        onTapLOGIN(context);
      },
    );
  }

  void onTapTxtForgotPassword(BuildContext context) {
    Navigator.pushNamed(context, AppRoutes.forgotPageScreen);
  }

  void onTapLOGIN(BuildContext context) {
    Navigator.pushNamed(context, AppRoutes.step1PageScreen);
  }

  void signIn(BuildContext context) async {
    // ignore: unused_local_variable
    String username = fullNameController.text;
    String email = emailController.text;
    String password = passwordController.text;

    User? user = await _auth.signInWithEmailAndPassword(email, password);
    if (user != null) {
      showToast(message: "User is successfully signed in");
      Navigator.pushNamed(context, AppRoutes.step1PageScreen);
    } else {
      showToast(message: "some error occured");
    }
  }
}
