import 'package:ayush_s_application2/core/app_export.dart';
import 'package:ayush_s_application2/presentation/fun_activities_page/widgets/fortysix_item_widget.dart';
import 'package:ayush_s_application2/widgets/app_bar/appbar_leading_image.dart';
import 'package:ayush_s_application2/widgets/app_bar/appbar_title.dart';
import 'package:ayush_s_application2/widgets/app_bar/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:grouped_list/grouped_list.dart';

// ignore_for_file: must_be_immutable
class FunActivitiesPage extends StatelessWidget {
  FunActivitiesPage({Key? key}) : super(key: key);

  List fortysixItemList = [
    {'id': 1, 'groupBy': "Trending this week"},
    {'id': 2, 'groupBy': "Trending this week"},
    {'id': 3, 'groupBy': "Top games this  month"},
    {'id': 4, 'groupBy': "Top games this  month"},
    {'id': 5, 'groupBy': "Continue Playing"},
    {'id': 6, 'groupBy': "Continue Playing"}
  ];

  @override
  Widget build(BuildContext context) {
    mediaQueryData = MediaQuery.of(context);
    return SafeArea(
      child: Scaffold(
        body: Container(
          width: mediaQueryData.size.width,
          height: mediaQueryData.size.height,
          decoration: AppDecoration.fillOnPrimaryContainer,
          child: Column(
            children: [
              _buildAppBar(context),
              Expanded(
                child: Stack(
                  alignment: Alignment.bottomCenter,
                  children: [
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: SizedBox(
                          width: mediaQueryData.size.width, child: Divider()),
                    ),
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: SizedBox(
                        height: mediaQueryData.size.height * 0.76,
                        width: mediaQueryData.size.width * 0.99,
                        child: Stack(
                          alignment: Alignment.bottomCenter,
                          children: [
                            _buildFortySix(context),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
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
          print("Redirected");
        },
        margin: EdgeInsets.only(
          left: 20.h,
          top: 43.v,
          bottom: 33.v,
        ),
      ),
      title: AppbarTitle(
        text: "Fun Activites",
        margin: EdgeInsets.only(left: 20.h),
      ),
    );
  }

  Widget _buildFortySix(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: Padding(
        padding: EdgeInsets.only(
          left: mediaQueryData.size.width * 0.037,
          right: mediaQueryData.size.width * 0.037,
          top: mediaQueryData.size.height *
              0.0000000000000000000000000000000000000000001,
        ),
        child: GroupedListView<dynamic, String>(
          shrinkWrap: true,
          stickyHeaderBackgroundColor: const Color.fromARGB(0, 7, 7, 7),
          elements: fortysixItemList,
          groupBy: (element) => element['groupBy'],
          sort: false,
          groupSeparatorBuilder: (String value) {
            return Padding(
              padding: EdgeInsets.only(
                top: mediaQueryData.size.height *
                    0.000000000000000000000000000000000001,
                bottom: mediaQueryData.size.height * 0.02,
              ),
              child: Text(
                value,
                style: CustomTextStyles.titleMediumSemiBold.copyWith(
                  color: theme.colorScheme.onPrimary,
                  fontSize: 16.0, // Adjust the font size as needed
                ),
              ),
            );
          },
          itemBuilder: (context, model) {
            // Check if the item has 'paddingTop' and apply padding
            return Padding(
              padding: EdgeInsets.only(
                bottom: (model['id'] == 2 || model['id'] == 4) ? 20.0 : 0.0,
              ),
              child: FortysixItemWidget(),
            );
          },
          separator: SizedBox(height: mediaQueryData.size.height * 0.025),
        ),
      ),
    );
  }

  Widget _buildTen(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        height: mediaQueryData.size.height * 0.103,
        width: mediaQueryData.size.width * 0.992,
        margin: EdgeInsets.only(bottom: mediaQueryData.size.height * 0.019),
        padding:
            EdgeInsets.symmetric(vertical: mediaQueryData.size.height * 0.029),
        child: Stack(
          alignment: Alignment.centerRight,
          children: [
            CustomImageView(
              imagePath: ImageConstant.imgFrame1,
              height: mediaQueryData.size.height * 0.024,
              width: mediaQueryData.size.width * 0.992,
              alignment: Alignment.center,
            ),
            Opacity(
              opacity: 0.9,
              child: CustomImageView(
                imagePath: ImageConstant.imgScreenshot20231027,
                height: mediaQueryData.size.height * 0.032,
                width: mediaQueryData.size.width * 0.036,
                alignment: Alignment.centerRight,
                margin:
                    EdgeInsets.only(right: mediaQueryData.size.width * 0.334),
              ),
            ),
          ],
        ),
      ),
    );
  }

  onTapDesign(BuildContext context) {
    print("Passed");
    Navigator.pushNamed(context, AppRoutes.homeScreen);
  }
}
