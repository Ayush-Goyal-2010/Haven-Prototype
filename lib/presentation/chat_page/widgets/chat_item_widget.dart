import 'package:ayush_s_application2/core/app_export.dart';
import 'package:flutter/material.dart';

// ignore: must_be_immutable
class ChatItemWidget extends StatelessWidget {
  const ChatItemWidget({Key? key})
      : super(
          key: key,
        );

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 6.h,
        vertical: 3.v,
      ),
      child: Row(
        children: [
          CustomImageView(
            imagePath: ImageConstant.imgProfilePicture4,
            height: 50.adaptSize,
            width: 50.adaptSize,
            radius: BorderRadius.circular(
              25.h,
            ),
            margin: EdgeInsets.only(bottom: 1.v),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(
                left: 15.h,
                bottom: 1.v,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Child Protection Services",
                    style: theme.textTheme.titleMedium,
                  ),
                  SizedBox(height: 5.v),
                  Text(
                    "Hello Ankur! To now continue with the pr.......",
                    style: CustomTextStyles.bodySmallGray800,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
