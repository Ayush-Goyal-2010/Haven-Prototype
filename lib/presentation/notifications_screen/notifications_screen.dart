import 'package:ayush_s_application2/widgets/custom_bottom_bar.dart';

import '../notifications_screen/widgets/friendthree_item_widget.dart';
import '../notifications_screen/widgets/ninetynine_item_widget.dart';
import 'package:ayush_s_application2/core/app_export.dart';
import 'package:ayush_s_application2/widgets/app_bar/appbar_leading_image.dart';
import 'package:ayush_s_application2/widgets/app_bar/appbar_title.dart';
import 'package:ayush_s_application2/widgets/app_bar/custom_app_bar.dart';
import 'package:flutter/material.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    mediaQueryData = MediaQuery.of(context);

    return SafeArea(
      child: Scaffold(
        appBar: _buildAppBar(context),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Divider(),
              SizedBox(height: 21.v),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 18.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Today",
                      style: CustomTextStyles.titleMediumSemiBold18,
                    ),
                    SizedBox(height: 15.v),
                    _buildNinetyNine(context),
                    SizedBox(height: 42.v),
                    Text(
                      "Yesterday",
                      style: CustomTextStyles.titleMediumSemiBold18,
                    ),
                    SizedBox(height: 20.v),
                    _buildFrameThirtyFour(context),
                    SizedBox(height: 20.v),
                    _buildFrameThirtyFour1(context),
                    SizedBox(height: 42.v),
                    Text(
                      "10th December",
                      style: CustomTextStyles.titleMediumSemiBold18,
                    ),
                    SizedBox(height: 25.v),
                    _buildFrameThirtyFour(context),
                  ],
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: _buildBottomBar(context),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return CustomAppBar(
      leadingWidth: 40.h,
      leading: AppbarLeadingImage(
        imagePath: ImageConstant.imgDesign,
        onTap: () {
          onTapDesign(context);
        },
        margin: EdgeInsets.only(
          left: 20.h,
          top: 43.v,
          bottom: 33.v,
        ),
      ),
      title: AppbarTitle(
        text: "Notification",
        margin: EdgeInsets.only(left: 20.h),
      ),
    );
  }

  onTapDesign(BuildContext context) {
    Navigator.pushNamed(context, AppRoutes.homeScreen);
  }

  Widget _buildNinetyNine(BuildContext context) {
    return ListView.separated(
      physics: NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      separatorBuilder: (context, index) => SizedBox(height: 23.v),
      itemCount: 2,
      itemBuilder: (context, index) => NinetynineItemWidget(),
    );
  }

  Widget _buildFrameThirtyFour(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 6.h,
        vertical: 2.v,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: EdgeInsets.only(right: 12.h),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomImageView(
                  imagePath: ImageConstant.imgProfilePicture,
                  height: 50.adaptSize,
                  width: 50.adaptSize,
                  radius: BorderRadius.circular(
                    25.h,
                  ),
                  margin: EdgeInsets.only(bottom: 19.v),
                ),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(left: 15.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Friend 04",
                          style: theme.textTheme.titleMedium,
                        ),
                        SizedBox(height: 9.v),
                        SizedBox(
                          width: 299.h,
                          child: Text(
                            "Tempus in a facilisi dictum posuere fermentum, varius leo, sed enim ornare etiam",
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
          SizedBox(height: 19.v),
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
    );
  }
}

Widget _buildFrameThirtyFour1(BuildContext context) {
  return Container(
    padding: EdgeInsets.symmetric(
      horizontal: 6.h,
      vertical: 2.v,
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Padding(
          padding: EdgeInsets.only(right: 12.h),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomImageView(
                imagePath: ImageConstant.imgProfilePicture,
                height: 50.adaptSize,
                width: 50.adaptSize,
                radius: BorderRadius.circular(
                  25.h,
                ),
                margin: EdgeInsets.only(bottom: 19.v),
              ),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(left: 15.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Friend 04",
                        style: theme.textTheme.titleMedium,
                      ),
                      SizedBox(height: 9.v),
                      SizedBox(
                        width: 299.h,
                        child: Text(
                          "Tempus in a facilisi dictum posuere fermentum, varius leo, sed enim ornare etiam",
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
        SizedBox(height: 19.v),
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
  );
}

Widget _buildBottomBar(BuildContext context) {
  return CustomBottomBar(onChanged: (BottomBarEnum type) {});
}

Widget _buildFriendThree(BuildContext context) {
  return Padding(
    padding: EdgeInsets.symmetric(vertical: 20.v),
    child: ListView.separated(
      physics: NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      separatorBuilder: (
        context,
        index,
      ) {
        return Padding(
          padding: EdgeInsets.symmetric(vertical: 0.5.v),
          child: SizedBox(
            width: double.maxFinite,
            child: Divider(
              height: 1.v,
              thickness: 1.v,
              color: theme.colorScheme.secondaryContainer,
            ),
          ),
        );
      },
      itemCount: 2,
      itemBuilder: (context, index) => FriendthreeItemWidget(),
    ),
  );
}
