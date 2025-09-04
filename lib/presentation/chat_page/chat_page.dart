import '../chat_page/widgets/chat_item_widget.dart';
import 'package:ayush_s_application2/core/app_export.dart';
import 'package:ayush_s_application2/widgets/app_bar/appbar_title.dart';
import 'package:ayush_s_application2/widgets/app_bar/appbar_title_image.dart';
import 'package:ayush_s_application2/widgets/app_bar/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

// ignore_for_file: must_be_immutable
class ChatPage extends StatelessWidget {
  const ChatPage({Key? key})
      : super(
          key: key,
        );

  void main() async {
    var headers = {
      'Accept-Encoding': 'gzip, deflate',
      'Connection': 'keep-alive',
      'Content-Type': 'application/json',
      'User-Agent': 'python-requests/2.28.1',
      'accept': 'application/json',
      'token': 'c205d72a-2e9c-490d-bb73-517989a3e5dd',
    };

    var data =
        '{"question": "How to develop these skills?", "chat_history": []}';

    var url = Uri.parse('https://api.botsonic.ai/v1/botsonic/generate');
    var res = await http.post(url, headers: headers, body: data);
    if (res.statusCode != 200)
      throw Exception('http.post error: statusCode= ${res.statusCode}');
    print(res.body);
  }

  @override
  Widget build(BuildContext context) {
    mediaQueryData = MediaQuery.of(context);

    return SafeArea(
      child: Scaffold(
        appBar: _buildAppBar(context),
        body: SizedBox(
          width: double.maxFinite,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 18.v),
              _buildChat(context),
              Spacer(),
              Divider(),
            ],
          ),
        ),
      ),
    );
  }

  /// Section Widget
  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return CustomAppBar(
      height: 87.v,
      centerTitle: true,
      title: Column(
        children: [
          Padding(
            padding: EdgeInsets.only(
              left: 20.h,
              right: 242.h,
            ),
            child: Row(
              children: [
                AppbarTitleImage(
                  imagePath: ImageConstant.imgDesign,
                  onTap: () {
                    onTapDesign(context);
                  },
                  margin: EdgeInsets.only(
                    top: 10.v,
                    bottom: 16.v,
                  ),
                ),
                AppbarTitle(
                  text: "Message",
                  margin: EdgeInsets.only(left: 20.h),
                ),
              ],
            ),
          ),
          SizedBox(height: 17.v),
          Align(
            alignment: Alignment.centerLeft,
            child: SizedBox(
              width: double.maxFinite,
              child: Divider(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChat(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 20.h,
        right: 43.h,
      ),
      child: ListView.separated(
        physics: NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        separatorBuilder: (
          context,
          index,
        ) {
          return SizedBox(
            height: 11.v,
          );
        },
        itemCount: 5,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              onTapChatItem(context);
            },
            child: ChatItemWidget(),
          );
        },
      ),
    );
  }

  void onTapChatItem(BuildContext context) {
    Navigator.pushNamed(context, AppRoutes.chatPersonalScreen);
  }

  onTapDesign(BuildContext context) {
    Navigator.pushNamed(context, AppRoutes.homeScreen);
  }
}
