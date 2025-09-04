import 'package:ayush_s_application2/core/app_export.dart';
import 'package:ayush_s_application2/presentation/chat_page/chat_page.dart';
import 'package:ayush_s_application2/presentation/fun_activities_page/fun_activities_page.dart';
import 'package:ayush_s_application2/widgets/custom_bottom_bar.dart';
import 'package:flutter/material.dart';

// ignore_for_file: must_be_immutable
class FunActivitiesContainerScreen extends StatelessWidget {
  FunActivitiesContainerScreen({Key? key}) : super(key: key);

  GlobalKey<NavigatorState> navigatorKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    mediaQueryData = MediaQuery.of(context);
    return SafeArea(
      child: Scaffold(
        body: Navigator(
          key: navigatorKey,
          initialRoute: AppRoutes.funActivitiesPage,
          onGenerateRoute: (routeSetting) => PageRouteBuilder(
            pageBuilder: (ctx, ani, ani1) => getCurrentPage(routeSetting.name!),
            transitionDuration: Duration(seconds: 0),
          ),
        ),
        bottomNavigationBar: _buildBottomBar(context),
      ),
    );
  }

  Widget getCurrentPage(String currentRoute) {
    switch (currentRoute) {
      case AppRoutes.funActivitiesPage:
        return FunActivitiesPage();
      case AppRoutes.chatPage:
        return ChatPage();
      default:
        return FunActivitiesPage();
    }
  }
}

Widget _buildBottomBar(BuildContext context) {
  return CustomBottomBar(onChanged: (BottomBarEnum type) {});
}
