import 'package:ayush_s_application2/core/app_export.dart';
import 'package:ayush_s_application2/core/utils/image_constant.dart';
import 'package:ayush_s_application2/routes/app_routes.dart';
import 'package:ayush_s_application2/widgets/app_bar/appbar_leading_image.dart';
import 'package:ayush_s_application2/widgets/app_bar/appbar_title.dart';
import 'package:ayush_s_application2/widgets/app_bar/custom_app_bar.dart';
import 'package:ayush_s_application2/widgets/custom_elevated_button.dart';
import 'package:ayush_s_application2/widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';

enum ChatRole { user, bot }

class ChatMessage {
  final String content;
  final ChatRole role;

  ChatMessage({required this.content, required this.role});
}

class ChatPersonalScreen extends StatefulWidget {
  ChatPersonalScreen({Key? key}) : super(key: key);

  @override
  _ChatPersonalScreenState createState() => _ChatPersonalScreenState();
}

class _ChatPersonalScreenState extends State<ChatPersonalScreen> {
  TextEditingController designController = TextEditingController();
  List<ChatMessage> chatMessages = [];

  @override
  void initState() {
    super.initState();
    startHardcodedConversation();
  }

  void startHardcodedConversation() {
    ChatMessage initialBotMessage = ChatMessage(
      content:
          'Hey there, Welcome to Haven! I am your personal chatbot assistant to whom you can open up, talk to and launch an Investigation on the suspect. So to get started, do you want to get help in your case or are you a caregiver?',
      role: ChatRole.bot,
    );
    setState(() {
      chatMessages.add(initialBotMessage);
    });
  }

  void sendMessage(String message) {
    ChatMessage userMessage = ChatMessage(
      content: message,
      role: ChatRole.user,
    );
    setState(() {
      chatMessages.add(userMessage);
    });

    String botResponse = 'Got it! How can I assist you today?';
    ChatMessage botMessage = ChatMessage(
      content: botResponse,
      role: ChatRole.bot,
    );
    setState(() {
      chatMessages.add(botMessage);
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        appBar: _buildAppBar(context),
        body: Container(
          width: 375,
          padding: EdgeInsets.symmetric(horizontal: 9, vertical: 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildChatMessages(),
              _buildFrameFiftyNine(context),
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
          margin: EdgeInsets.only(left: 20.h, top: 43.v, bottom: 33.v),
          onTap: () {
            Navigator.pushNamed(context, AppRoutes.homeScreen);
          }),
      title: AppbarTitle(
          text: "Child Protection Services",
          margin: EdgeInsets.only(left: 20.h)),
    );
  }

  Widget _buildChatMessages() {
    return Expanded(
      child: ListView.builder(
        itemCount: chatMessages.length,
        itemBuilder: (context, index) {
          return _buildMessageBubble(chatMessages[index]);
        },
      ),
    );
  }

  Widget _buildMessageBubble(ChatMessage message) {
    return Align(
      alignment: message.role == ChatRole.user
          ? Alignment.centerRight
          : Alignment.centerLeft,
      child: Container(
        margin: EdgeInsets.all(8),
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color:
              message.role == ChatRole.user ? Colors.blue : Colors.yellow[300],
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          message.content,
          style: TextStyle(fontSize: 16, color: Colors.black),
        ),
      ),
    );
  }

  Widget _buildFrameFiftyNine(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 18.h, right: 18.h, bottom: 27.v),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            child: CustomTextFormField(
              controller: designController,
              hintText: "Type something here..",
              textInputAction: TextInputAction.done,
              suffix: Container(
                margin: EdgeInsets.fromLTRB(12.h, 9.v, 14.h, 9.v),
                child: CustomImageView(
                  imagePath: ImageConstant.imgDesignGray4000116x18,
                  height: 16.v,
                  width: 18.h,
                ),
              ),
              suffixConstraints: BoxConstraints(maxHeight: 36.v),
              contentPadding:
                  EdgeInsets.only(left: 14.h, top: 9.v, bottom: 9.v),
            ),
          ),
          CustomElevatedButton(
            height: 36.v,
            width: 49.h,
            text: "Send",
            margin: EdgeInsets.only(left: 3.h),
            buttonStyle: CustomButtonStyles.fillPrimary,
            buttonTextStyle: theme.textTheme.labelLarge!,
            onTap: () {},
          )
        ],
      ),
    );
  }

  Widget _buildTextInput() {
    return Padding(
      padding: EdgeInsets.only(left: 18, right: 18, bottom: 27),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            child: TextField(
              controller: designController,
              decoration: InputDecoration(
                hintText: "Type something here...",
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              sendMessage(designController.text);
              designController.clear();
            },
            child: Text("Send"),
          ),
        ],
      ),
    );
  }
}
