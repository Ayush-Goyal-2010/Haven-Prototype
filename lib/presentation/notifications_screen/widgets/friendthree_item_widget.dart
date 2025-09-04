import 'package:ayush_s_application2/core/app_export.dart';
import 'package:flutter/material.dart';

// ignore: must_be_immutable
class FriendthreeItemWidget extends StatelessWidget {
  const FriendthreeItemWidget({Key? key})
      : super(
          key: key,
        );

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: 6.h,
          vertical: 3.v,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: EdgeInsets.only(right: 7.h),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomImageView(
                    imagePath: ImageConstant.imgProfilePicture2,
                    height: 50.adaptSize,
                    width: 50.adaptSize,
                    radius: BorderRadius.circular(
                      25.h,
                    ),
                    margin: EdgeInsets.only(bottom: 20.v),
                  ),
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(left: 15.h),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Friend 03",
                            style: theme.textTheme.titleMedium,
                          ),
                          SizedBox(height: 9.v),
                          SizedBox(
                            width: 303.h,
                            child: Text(
                              "Nibh in faucibus quis mauris etiam mi imperdiet fames magnis erat egestas egestas",
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: CustomTextStyles.bodySmallGray800,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 17.v),
            Row(
              children: [
                CustomImageView(
                  imagePath: ImageConstant.imgNavLike,
                  height: 18.adaptSize,
                  width: 18.adaptSize,
                ),
                Padding(
                  padding: EdgeInsets.only(left: 8.h),
                  child: Text(
                    "Like",
                    style: theme.textTheme.bodySmall,
                  ),
                ),
                CustomImageView(
                  imagePath: ImageConstant.imgNavComment,
                  height: 17.v,
                  width: 20.h,
                  margin: EdgeInsets.only(left: 25.h),
                ),
                Padding(
                  padding: EdgeInsets.only(left: 8.h),
                  child: Text(
                    "Comment",
                    style: theme.textTheme.bodySmall,
                  ),
                ),
              ],
            ),
            SizedBox(height: 4.v),
          ],
        ),
      ),
    );
  }
}
