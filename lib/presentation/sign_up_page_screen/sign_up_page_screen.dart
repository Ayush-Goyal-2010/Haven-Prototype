import 'package:ayush_s_application2/core/app_export.dart';
import 'package:ayush_s_application2/global/common/toast.dart';
import 'package:ayush_s_application2/user_auth/firebase_auth_implementation/firebase_auth_services.dart';
import 'package:ayush_s_application2/widgets/custom_elevated_button.dart';
import 'package:ayush_s_application2/widgets/custom_text_form_field.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class SignUpPageScreen extends StatefulWidget {
  SignUpPageScreen({Key? key}) : super(key: key);

  @override
  _SignUpPageScreenState createState() => _SignUpPageScreenState();
}

class _SignUpPageScreenState extends State<SignUpPageScreen> {
  String? email;
  TextEditingController fullNameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final FirebaseAuthService _auth = FirebaseAuthService();

  void signUp(BuildContext context) async {
    // ignore: unused_local_variable
    String username = fullNameController.text;
    String email = emailController.text;
    String password = passwordController.text;
    String confirmPassword = confirmPasswordController.text;

    User? user = await _auth.signUpWithEmailAndPassword(email, password);
    if (confirmPassword == password) {
      if (user != null) {
        showToast(message: "User is successfully created");
        Navigator.pushNamed(context, AppRoutes.step1PageScreen);
      } else {
        showToast(message: "Some error happend");
      }
    } else {
      print("Please Enter The Same Password On both fields");
    }
  }

  Widget _buildFullName() {
    return CustomTextFormField(
      controller: fullNameController,
      hintText: "Full Name",
      hintStyle: CustomTextStyles.bodyMediumBlack900,
    );
  }

  Widget _buildEmail() {
    return CustomTextFormField(
      controller: emailController,
      hintText: "Email Address",
      textInputType: TextInputType.emailAddress,
    );
  }

  Widget _buildPassword() {
    return CustomTextFormField(
      controller: passwordController,
      hintText: "Password",
      textInputType: TextInputType.visiblePassword,
      obscureText: true,
    );
  }

  Widget _buildConfirmPassword() {
    return CustomTextFormField(
      controller: confirmPasswordController,
      hintText: "Confirm Password",
      textInputAction: TextInputAction.done,
      textInputType: TextInputType.visiblePassword,
      obscureText: true,
    );
  }

  Widget _buildSignUpButton(BuildContext context) {
    return CustomElevatedButton(
      text: "SIGN UP",
      buttonTextStyle: CustomTextStyles.titleMediumWhiteA700,
      onPressed: () => signUp(context),
      onTap: () {
        onTapSignUp(context);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    mediaQueryData = MediaQuery.of(context);

    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        body: Center(
          child: Form(
            key: _formKey,
            child: Container(
              width: 375.h,
              padding: EdgeInsets.symmetric(horizontal: 38.h, vertical: 15.v),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Container(
                      height: 303.v,
                      width: 273.h,
                      margin: EdgeInsets.only(left: 4.h),
                      child: Stack(
                        alignment: Alignment.bottomCenter,
                        children: [
                          Align(
                            alignment: Alignment.bottomCenter,
                            child: Padding(
                              padding: EdgeInsets.only(bottom: 15.v),
                              child: Text(
                                "SIGN UP",
                                style: theme.textTheme.displayMedium,
                              ),
                            ),
                          ),
                          Align(
                            alignment: Alignment.bottomCenter,
                            child: Text(
                              "Please fill the details to Sign Up",
                              textAlign: TextAlign.center,
                              style: CustomTextStyles.bodyLargeErrorContainer,
                            ),
                          ),
                          Align(
                            alignment: Alignment.topCenter,
                            child: SizedBox(
                              height: 254.v,
                              width: 215.h,
                              child: Stack(
                                alignment: Alignment.centerLeft,
                                children: [
                                  CustomImageView(
                                    imagePath: ImageConstant.imgWhatsappImage,
                                    height: 254.v,
                                    width: 215.h,
                                    alignment: Alignment.center,
                                  ),
                                  CustomImageView(
                                    imagePath: ImageConstant.imgBglogo1,
                                    height: 189.v,
                                    width: 165.h,
                                    alignment: Alignment.centerLeft,
                                    margin: EdgeInsets.only(left: 15.h),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 34.v),
                  _buildFullName(),
                  SizedBox(height: 18.v),
                  _buildEmail(),
                  SizedBox(height: 18.v),
                  _buildPassword(),
                  SizedBox(height: 18.v),
                  _buildConfirmPassword(),
                  SizedBox(height: 9.v),
                  Align(
                    alignment: Alignment.centerRight,
                    child: GestureDetector(
                      onTap: () => onTapTxtConfirmation(context),
                      child: Padding(
                        padding: EdgeInsets.only(right: 3.h),
                        child: Text(
                          "Already Have An Account? Login Now",
                          style: theme.textTheme.labelMedium,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 15.v),
                  _buildSignUpButton(context),
                  SizedBox(height: 5.v),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void onTapTxtConfirmation(BuildContext context) {
    Navigator.pushNamed(context, AppRoutes.loginPageScreen);
  }

  void onTapSignUp(BuildContext context) {
    Navigator.pushNamed(context, AppRoutes.step1PageScreen);
  }
}
