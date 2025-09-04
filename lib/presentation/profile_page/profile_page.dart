import 'package:ayush_s_application2/core/app_export.dart';
import 'package:flutter/material.dart';

// ignore_for_file: must_be_immutable
class ProfilePage extends StatefulWidget {
  const ProfilePage({Key? key})
      : super(
          key: key,
        );

  @override
  ProfilePageState createState() => ProfilePageState();
}

class ProfilePageState extends State<ProfilePage>
    with AutomaticKeepAliveClientMixin<ProfilePage> {
  @override
  bool get wantKeepAlive => true;
  @override
  Widget build(BuildContext context) {
    super.build(context);
    mediaQueryData = MediaQuery.of(context);

    return SafeArea(
      child: Scaffold(
        body: _buildScrollView(context),
      ),
    );
  }

  Widget _buildScrollView(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          SizedBox(height: 60.v),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CustomImageView(
                      imagePath: ImageConstant.imgProfilePicture9,
                      height: 50.adaptSize,
                      width: 50.adaptSize,
                      radius: BorderRadius.circular(
                        25.h,
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(
                        left: 15.h,
                        top: 5.v,
                        bottom: 3.v,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Anonymous",
                            style: theme.textTheme.titleMedium,
                          ),
                          Text(
                            "Delhi, India",
                            style: CustomTextStyles.bodySmallGray40001_1,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20.v),
                Container(
                  width: 309.h,
                  margin: EdgeInsets.only(right: 65.h),
                  child: Text(
                    "Pharetra, risus erat nibh facilisis imperdiet in ut mauris non urna gravida nulla quam in",
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: CustomTextStyles.bodySmallGray800,
                  ),
                ),
                SizedBox(height: 18.v),
                CustomImageView(
                  imagePath: ImageConstant.imgRectangle2251x374,
                  height: 251.v,
                  width: 374.h,
                  radius: BorderRadius.circular(
                    5.h,
                  ),
                ),
                SizedBox(height: 20.v),
                Opacity(
                  opacity: 0.9,
                  child: CustomImageView(
                    imagePath: ImageConstant.imgConfetti,
                    height: 31.v,
                    width: 34.h,
                  ),
                ),
                SizedBox(height: 20.v),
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
                        "13.868",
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
                        "467",
                        style: theme.textTheme.bodySmall,
                      ),
                    ),
                    Spacer(),
                    Text(
                      "1.675",
                      style: theme.textTheme.bodySmall,
                    ),
                    CustomImageView(
                      imagePath: ImageConstant.imgDesignOnprimary18x18,
                      height: 18.adaptSize,
                      width: 18.adaptSize,
                      margin: EdgeInsets.only(left: 8.h),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
