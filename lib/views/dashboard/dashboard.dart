import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:learnershub/views/dashboard/account/account.dart';
import 'package:learnershub/views/dashboard/feed/feeds.dart';

import '../../../components/constants.dart';
import 'home/home.dart';
import 'mycourse/mycourse.dart';

class dashboard extends StatefulWidget {
  const dashboard({super.key});

  @override
  _IndexPageState createState() => _IndexPageState();
}

class _IndexPageState extends State<dashboard> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  int tmp = 0;
  int _selectedIndex = 0;

  base() async {
    setState(() {
      tmp = GetStorage().read('home_index').toString() == 'null' ? 0 : int.parse(GetStorage().read('home_index').toString());
    });
    setState(() {
      _selectedIndex = tmp;
    });
  }

  Future<void> _onItemTapped(int index) async {
    setState(() {
      _selectedIndex = index;
      GetStorage().write('home_index', _selectedIndex);
    });
  }

  final tabs = [
    Home(),
    MyCourseScreen(),
    feed(),
    account(),
  ];

  @override
  void initState() {
    base();
    super.initState();
  }

  final List<Map<String, dynamic>> navItems = [
    {'icon': 'assets/icons/home.png', 'icon2': 'assets/icons/home_fill.png', 'label': 'Home'},
    {'icon': 'assets/icons/mycourse.png', 'icon2': 'assets/icons/mycourse_fill.png', 'label': 'My Course'},
    {'icon': 'assets/icons/feed.png', 'icon2': 'assets/icons/feed_fill.png', 'label': 'Feed'},
    {'icon': 'assets/icons/profile.png', 'icon2': 'assets/icons/profile_fill.png', 'label': 'Profile'},
  ];

  // final List<Color> gradientColors = [buttonbgColor1, buttonbgColor2];

  @override
  Widget build(BuildContext context) {
    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

    return WillPopScope(
      onWillPop: () {
        return empty();
      },
      child: SafeArea(
        top: false,
        child: Scaffold(
          key: _scaffoldKey,
          extendBody: true,
          backgroundColor: Colors.white,
          body: Container(child: tabs[_selectedIndex]),
          bottomNavigationBar: Container(
            margin: EdgeInsets.only(bottom: 10, left: 12, right: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              // color: Color(0xffF1F1F1),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), spreadRadius: 2, blurRadius: 4, offset: Offset(0, 3))],
              borderRadius: BorderRadius.all(
                // topLeft: Radius.circular(25),
                Radius.circular(30),
              ),
            ),
            child: Container(
              height: 70,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(
                  // topLeft: Radius.circular(25),
                  Radius.circular(30),
                ),
                color: Colors.white30,
              ),
              child: Row(
                children: List.generate(navItems.length, (index) {
                  final isSelected = _selectedIndex == index;
                  return Expanded(
                    child: InkWell(
                      onTap: () => setState(() => _selectedIndex = index),
                      child: Container(
                        padding: EdgeInsets.symmetric(vertical: 12),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              padding: EdgeInsets.all(isSelected ? 10 : 6),
                              decoration: BoxDecoration(
                                color: isSelected ? textwhiteColor : Colors.transparent,
                                boxShadow: isSelected ? [BoxShadow(color: Colors.black.withOpacity(0.1), spreadRadius: 0, blurRadius: 10, offset: Offset(0, -2))] : [],
                                borderRadius: BorderRadius.circular(100),
                              ),
                              child: Image.asset(
                                isSelected ? navItems[index]['icon2'] : navItems[index]['icon'],
                                width: 25,
                                height: 25,
                                // color: isSelected
                                //     ? Colors.transparent
                                //     : textblackColor, // Gray for unselected
                              ),
                            ),
                            // SizedBox(height: 4),
                            // Text(
                            //   navItems[index]['label'].toString(),
                            //   style: TextStyle(
                            //     color: isSelected
                            //         ? Color(0xff1B4A73)
                            //         : Color(0xff9CA3AF),
                            //     fontWeight: isSelected
                            //         ? FontWeight.w600
                            //         : FontWeight.w500,
                            //     fontSize: 11,
                            //   ),
                            // ),
                          ],
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),
        ),
      ),
    );
  }

  empty() {}
}
