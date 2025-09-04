import 'package:ayush_s_application2/presentation/chat_page/chat_page.dart';
import 'package:flutter/material.dart';
import 'package:ayush_s_application2/presentation/fun_activities_container_screen/fun_activities_container_screen.dart';
import 'package:ayush_s_application2/presentation/step_1_page_screen/step_1_page_screen.dart';
import 'package:ayush_s_application2/presentation/step_2_page_screen/step_2_page_screen.dart';
import 'package:ayush_s_application2/presentation/step_3_page_screen/step_3_page_screen.dart';
import 'package:ayush_s_application2/presentation/home_screen/home_screen.dart';
import 'package:ayush_s_application2/presentation/welcome_page_screen/welcome_page_screen.dart';
import 'package:ayush_s_application2/presentation/login_page_screen/login_page_screen.dart';
import 'package:ayush_s_application2/presentation/sign_up_page_screen/sign_up_page_screen.dart';
import 'package:ayush_s_application2/presentation/post_screen/post_screen.dart';
import 'package:ayush_s_application2/presentation/forgot_page_screen/forgot_page_screen.dart';
import 'package:ayush_s_application2/presentation/verify_page_screen/verify_page_screen.dart';
import 'package:ayush_s_application2/presentation/notifications_screen/notifications_screen.dart';
import 'package:ayush_s_application2/presentation/chat_personal_screen/chat_personal_screen.dart';
import 'package:ayush_s_application2/presentation/profile_tab_container_screen/profile_tab_container_screen.dart';
import 'package:ayush_s_application2/presentation/settings_screen/settings_screen.dart';
import 'package:ayush_s_application2/presentation/app_navigation_screen/app_navigation_screen.dart';

class AppRoutes {
  static const String welcomePageScreen = '/welcome_page_screen';

  static const String funActivitiesPage = '/fun_activities_page';

  static const String funActivitiesContainerScreen =
      '/fun_activities_container_screen';

  static const String step1PageScreen = '/step_1_page_screen';

  static const String step2PageScreen = '/step_2_page_screen';

  static const String step3PageScreen = '/step_3_page_screen';

  static const String homeScreen = '/home_screen';

  static const String loginPageScreen = '/login_page_screen';

  static const String signUpPageScreen = '/sign_up_page_screen';

  static const String postScreen = '/post_screen';

  static const String forgotPageScreen = '/forgot_page_screen';

  static const String verifyPageScreen = '/verify_page_screen';

  static const String notificationsScreen = '/notifications_screen';

  static const String chatPage = '/chat_page';

  static const String chatPersonalScreen = '/chat_personal_screen';

  static const String profilePage = '/profile_page';

  static const String profileTabContainerScreen =
      '/profile_tab_container_screen';

  static const String settingsScreen = '/settings_screen';

  static const String appNavigationScreen = '/app_navigation_screen';

  static Map<String, WidgetBuilder> routes = {
    welcomePageScreen: (context) => WelcomePageScreen(),
    funActivitiesContainerScreen: (context) => FunActivitiesContainerScreen(),
    step1PageScreen: (context) => Step1PageScreen(),
    step2PageScreen: (context) => Step2PageScreen(),
    step3PageScreen: (context) => Step3PageScreen(),
    homeScreen: (context) => HomeScreen(),
    loginPageScreen: (context) => LoginPageScreen(),
    signUpPageScreen: (context) => SignUpPageScreen(),
    postScreen: (context) => PostScreen(),
    forgotPageScreen: (context) => ForgotPageScreen(),
    verifyPageScreen: (context) => VerifyPageScreen(),
    notificationsScreen: (context) => NotificationsScreen(),
    chatPage: (context) => ChatPage(),
    chatPersonalScreen: (context) => ChatPersonalScreen(),
    profileTabContainerScreen: (context) => ProfileTabContainerScreen(),
    settingsScreen: (context) => SettingsScreen(),
    appNavigationScreen: (context) => AppNavigationScreen()
  };
}
