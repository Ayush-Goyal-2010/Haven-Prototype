import 'package:ayush_s_application2/core/app_export.dart';
import 'package:flutter/material.dart';

import 'package:url_launcher/url_launcher.dart';

// ignore: must_be_immutable
class FortysixItemWidget extends StatelessWidget {
  const FortysixItemWidget({Key? key})
      : super(
          key: key,
        );

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
        onTap: () {
          launch("https://i.simmer.io/@Anirudh/gotg");
        },
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomImageView(
              imagePath: ImageConstant.omniMan,
              height: 45.adaptSize,
              width: 45.adaptSize,
              radius: BorderRadius.circular(100),
              margin: EdgeInsets.only(bottom: 19.v),
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.only(left: 13.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Guardian Of The Globe",
                      style: theme.textTheme.titleMedium,
                    ),
                    SizedBox(height: 6.v),
                    SizedBox(
                      width: 268.h,
                      child: Text(
                        "Embark on the journey by meeting your companion, Beacon The Bear. Learn about Haven.",
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                            fontSize: 10,
                            color: Colors.black,
                            fontWeight: FontWeight.w400),
                      ),
                    ),
                    SizedBox(height: 6.v),
                  ],
                ),
              ),
            ),
          ],
        ));
  }
}
