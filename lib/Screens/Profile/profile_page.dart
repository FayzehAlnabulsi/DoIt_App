import 'package:flutter/material.dart';
import 'package:do_it/Constants/app_colors.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:do_it/CustomWidgets/app_text_field.dart';
import 'package:do_it/CustomWidgets/app_text.dart';
import 'package:do_it/CustomWidgets/app_button.dart';
import 'package:do_it/Screens/Auth/signup.dart';
import 'package:do_it/Screens/Auth/forgot_password.dart';
import 'package:do_it/Screens/home/navigaton_bar.dart';
import '../../provider/provider_class.dart';
import 'package:provider/provider.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.backgroundColorMain,
      body: Container(
        margin: EdgeInsets.all(20),
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        child: Column(
          spacing: 10,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 40,
              backgroundColor: AppColor.primaryColor,
              child: AppText(
                text: "U",
                color: AppColor.white,
                fontWeight: FontWeight.w700,
                useSize: true,
                fontSize: 35,
              ),
            ),
            Padding(
              padding: EdgeInsets.only(top: 5),
              child: AppText(
                text: "User Name",
                color: AppColor.primaryColor,
                fontWeight: FontWeight.w700,
                useSize: true,
                fontSize: 18,
              ),
            ),
            AppText(
              text: "UserAgmail.com",
              color: AppColor.textColor,
              fontWeight: FontWeight.w400,
              useSize: true,
              fontSize: 12,
            ),
            Container(
              margin: EdgeInsets.symmetric(vertical: 10),
              padding: EdgeInsets.symmetric(horizontal: 15, vertical: 5),
              decoration: BoxDecoration(
                color: AppColor.backgroundColorMain,
                borderRadius: BorderRadius.circular(50),
                boxShadow: [
                  BoxShadow(
                    color: AppColor.lightGrey.withOpacity(.50),
                    blurRadius: 10,
                  ),
                ],
              ),
              child: AppText(
                text: "Edit Profile",
                color: AppColor.textColor,
                fontSize: 11,
                useSize: true,
              ),
            ),
            Container(
              width: double.infinity,
              margin: EdgeInsets.symmetric(vertical: 10),
              padding: EdgeInsets.symmetric(horizontal: 15, vertical: 5),
              decoration: BoxDecoration(
                color: AppColor.backgroundColorMain,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColor.lightGrey.withOpacity(.28)),
              ),
              child: Column(
                children: [
                  rowTab(
                    name: "Notification",
                    icon: Icon(
                      Icons.notifications_outlined,
                      color: AppColor.textColor,
                    ),
                    extraIcon: Consumer<ProviderClass>(
                      builder: (BuildContext _, value, Widget? child) {
                        return Switch(
                          value: value.enableNotification,
                          onChanged: (v) {
                            value.changeReceiveNotifications(value: v?? false);
                          },
                          activeTrackColor: AppColor.secondaryColor,
                        );
                      },
                    ),
                  ),
                  rowTab(
                    name: "Language",
                    icon: Icon(
                      Icons.language_outlined,
                      color: AppColor.textColor,
                    ),
                  ),
                  rowTab(
                    name: "Appearance ",
                    icon: Icon(
                      Icons.nightlight_outlined,
                      color: AppColor.textColor,
                    ),
                  ),
                  rowTab(
                    name: "Help & Support",
                    icon: Icon(Icons.help_outline, color: AppColor.textColor),
                  ),
                  rowTab(
                    name: "About Do it",
                    icon: Icon(Icons.error_outline, color: AppColor.textColor),
                    lastOne: true,
                  ),
                ],
              ),
            ),
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 15, vertical: 12),
              decoration: BoxDecoration(
                color: AppColor.backgroundColorMain,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColor.lightGrey.withOpacity(.28)),
              ),
              child: Row(
                spacing: 10,
                children: [
                  SvgPicture.asset(
                    "assets/svg/logout_icon.svg",
                    color: AppColor.highPriority,
                  ),
                  AppText(
                    text: "Log out",
                    color: AppColor.highPriority,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    useSize: true,
                  ),
                ],
              ),
            ),
            Spacer(flex: 2),
          ],
        ),
      ),
    );
  }

  Widget rowTab({
    required String name,
    required Widget icon,
    Widget? extraIcon,
    bool lastOne = false,
  }) {
    return Column(
      spacing: 5,
      children: [
        SizedBox(),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              spacing: 10,
              children: [
                icon,
                AppText(
                  text: name,
                  color: AppColor.textColor,
                  fontWeight: FontWeight.w700,
                ),
              ],
            ),
            extraIcon ??
                Icon(
                  Icons.arrow_forward_ios,
                  color: AppColor.lightGrey,
                  size: 16,
                ),
          ],
        ),
        lastOne
            ? SizedBox()
            : Divider(color: AppColor.lightGrey.withOpacity(.28)),
      ],
    );
  }
}
