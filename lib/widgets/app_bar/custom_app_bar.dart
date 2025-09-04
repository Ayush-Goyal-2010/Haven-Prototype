import 'package:ayush_s_application2/core/app_export.dart';
import 'package:flutter/material.dart';

// ignore: must_be_immutable
class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  CustomAppBar({
    Key? key,
    this.height,
    this.styleType,
    this.leadingWidth,
    this.leading,
    this.title,
    this.centerTitle,
    this.actions,
  }) : super(
          key: key,
        );

  final double? height;

  final Style? styleType;

  final double? leadingWidth;

  final Widget? leading;

  final Widget? title;

  final bool? centerTitle;

  final List<Widget>? actions;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      elevation: 0,
      toolbarHeight: height ?? 86.v,
      automaticallyImplyLeading: false,
      backgroundColor: Colors.transparent,
      flexibleSpace: _getStyle(),
      leadingWidth: leadingWidth ?? 0,
      leading: leading,
      title: title,
      titleSpacing: 0,
      centerTitle: centerTitle ?? false,
      actions: actions,
    );
  }

  @override
  Size get preferredSize => Size(
        mediaQueryData.size.width,
        height ?? 86.v,
      );
  _getStyle() {
    switch (styleType) {
      case Style.bgFill_1:
        return Container(
          height: 1.v,
          width: 375.h,
          margin: EdgeInsets.only(
            top: 51.629997.v,
            bottom: 3.3700027.v,
          ),
          decoration: BoxDecoration(
            color: theme.colorScheme.secondaryContainer,
          ),
        );
      case Style.bgFill_2:
        return Container(
          height: 1.v,
          width: 309.h,
          margin: EdgeInsets.only(
            left: 66.h,
            top: 63.77.v,
          ),
          decoration: BoxDecoration(
            color: theme.colorScheme.secondaryContainer,
          ),
        );
      case Style.bgFill:
        return Container(
          height: 1.v,
          width: 375.h,
          margin: EdgeInsets.only(
            top: 78.06.v,
            right: 1.h,
          ),
          decoration: BoxDecoration(
            color: theme.colorScheme.secondaryContainer,
          ),
        );
      default:
        return null;
    }
  }
}

enum Style {
  bgFill_1,
  bgFill_2,
  bgFill,
}
