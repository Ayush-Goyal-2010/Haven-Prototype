// ignore_for_file: must_be_immutable

import 'package:ayush_s_application2/core/app_export.dart';
import 'package:flutter/material.dart';

class CustomBottomBar extends StatefulWidget {
  CustomBottomBar({this.onChanged});

  Function(BottomBarEnum)? onChanged;

  @override
  CustomBottomBarState createState() => CustomBottomBarState();
}

class CustomBottomBarState extends State<CustomBottomBar> {
  int selectedIndex = 0;

  List<BottomMenuModel> bottomMenuList = [
    BottomMenuModel(
      icon: ImageConstant.imgDesignOnprimary16x16,
      activeIcon: ImageConstant.imgDesignOnprimary16x16,
      type: BottomBarEnum.Designonprimary16x16,
    ),
    BottomMenuModel(
      icon: ImageConstant.imgDesignGray4000115x16,
      activeIcon: ImageConstant.imgDesignGray4000115x16,
      type: BottomBarEnum.Designgray4000115x16,
    ),
    BottomMenuModel(
      icon: ImageConstant.imgConfetti,
      activeIcon: ImageConstant.imgConfetti,
      type: BottomBarEnum.Designgray4000117x17,
    ),
    BottomMenuModel(
      icon: ImageConstant.imgDesignGray4000118x18,
      activeIcon: ImageConstant.imgDesignGray4000118x18,
      type: BottomBarEnum.Designgray4000118x18,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 77.v,
      child: BottomNavigationBar(
        backgroundColor: Colors.transparent,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        selectedFontSize: 0,
        elevation: 0,
        currentIndex: selectedIndex,
        type: BottomNavigationBarType.fixed,
        items: List.generate(bottomMenuList.length, (index) {
          return BottomNavigationBarItem(
            icon: SizedBox(
              height: 21.v,
              width: 21.h,
              child: Stack(
                children: [
                  CustomImageView(
                    imagePath: bottomMenuList[index].icon,
                    height: index == 2 ? 500.v : 21.v,
                    width: index == 2 ? 500.h : 21.h,
                    color: appTheme.gray40001,
                  ),
                  if (index == selectedIndex)
                    Positioned.fill(
                      child: Opacity(
                        opacity: 0.4,
                        child: Container(color: Colors.black),
                      ),
                    ),
                ],
              ),
            ),
            activeIcon: CustomImageView(
              imagePath: bottomMenuList[index].activeIcon,
              height: 21.v,
              width: 21.h,
              color: theme.colorScheme.onPrimary,
            ),
            label: '',
          );
        }),
        onTap: (index) {
          selectedIndex = index;
          widget.onChanged?.call(bottomMenuList[index].type);
          navigateToScreen(bottomMenuList[index].type, context);
          setState(() {});
        },
      ),
    );
  }
}

enum BottomBarEnum {
  Designonprimary16x16,
  Designgray4000115x16,
  Designgray4000118x18,
  Designgray4000117x17,
}

class BottomMenuModel {
  BottomMenuModel({
    required this.icon,
    required this.activeIcon,
    required this.type,
  });

  String icon;
  String activeIcon;
  BottomBarEnum type;
}

class DefaultWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.all(10),
      child: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Please replace the respective Widget here',
              style: TextStyle(
                fontSize: 18,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

void navigateToScreen(BottomBarEnum type, BuildContext context) {
  switch (type) {
    case BottomBarEnum.Designonprimary16x16:
      Navigator.pushReplacementNamed(context, AppRoutes.homeScreen);
      break;
    case BottomBarEnum.Designgray4000115x16:
      Navigator.pushReplacementNamed(context, AppRoutes.postScreen);
      break;
    case BottomBarEnum.Designgray4000117x17:
      Navigator.pushReplacementNamed(
          context, AppRoutes.funActivitiesContainerScreen);
      break;
    case BottomBarEnum.Designgray4000118x18:
      Navigator.pushReplacementNamed(
          context, AppRoutes.profileTabContainerScreen);
      break;
  }
}
