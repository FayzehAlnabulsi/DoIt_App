import 'package:flutter/material.dart';
import 'package:do_it/Constants/app_colors.dart';
import 'package:do_it/CustomWidgets/app_text.dart';
import 'package:do_it/Screens/Profile/profile_page.dart';
import 'package:do_it/Screens/home/home_page.dart';
import 'package:do_it/Screens/Calendar/calendar_page.dart';
import 'package:do_it/Screens/Projects/projects_list.dart';

class AppNavigationBar extends StatefulWidget {
  const AppNavigationBar({super.key});

  @override
  State<AppNavigationBar> createState() => _AppNavigationBarState();
}

class _AppNavigationBarState extends State<AppNavigationBar> {
  int _tabIndex = 0;

  final PageController pageController = PageController(initialPage: 0);

  List<String> names = ["Home", "Projects", "", "Calendar", "Profile"];

  void changeTab(int index) {
    setState(() {
      _tabIndex = index;
    });

    pageController.jumpToPage(index);
  }

  Widget navItem(IconData icon, String title, int index) {
    final selected = _tabIndex == index;

    return Expanded(
      child: GestureDetector(
        onTap: () => changeTab(index),
        child: Column(
          spacing: 5,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 25,
              color: selected ? AppColor.primaryColor : AppColor.darkGray,
            ),
            AppText(
              text: title,
              useSize: true,
              fontSize: 11,
              color: selected ? AppColor.primaryColor : AppColor.darkGray,
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      appBar: _tabIndex == 0? null:AppBar(
        backgroundColor: AppColor.backgroundColorMain,
        leading: SizedBox(),
        title: AppText(
          text: names[_tabIndex > 1 ? _tabIndex + 1 : _tabIndex],
          fontWeight: FontWeight.bold,
          color: AppColor.intro3,
        ),
        centerTitle: true,
      ),
      body: PageView(
        controller: pageController,
        onPageChanged: (index) {
          setState(() {
            _tabIndex = index;
          });
        },
        children: [
          HomePage(),
          ProjectsPage(),
          CalendarPage(),
          ProfilePage(),
        ],
      ),
      bottomNavigationBar: SizedBox(
        height: 90,
        child: Stack(
          alignment: Alignment.topCenter,
          clipBehavior: Clip.none,
          children: [
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                height: 70,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.30),
                      blurRadius: 10,
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    navItem(Icons.home_outlined, names[0], 0),
                    navItem(Icons.file_copy, names[1], 1),
                    const SizedBox(width: 65),
                    navItem(Icons.calendar_month, names[3], 2),
                    navItem(Icons.person_outline, names[4], 3),
                  ],
                ),
              ),
            ),

            Positioned(
              top: -10,
              child: GestureDetector(
                onTap: () {
                  // Center button action
                },
                child: Container(
                  width: 70,
                  height: 70,
                  decoration: BoxDecoration(
                    color: Colors.transparent,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.transparent, width: 5),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.10),
                        blurRadius: 8,
                      ),
                    ],
                  ),
                  child: Container(
                    width: 65,
                    height: 65,
                    decoration: BoxDecoration(
                      color: AppColor.primaryColor,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.transparent, width: 5),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.15),
                          blurRadius: 8,
                        ),
                      ],
                    ),
                    child: const Icon(Icons.add, color: Colors.white, size: 30),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
