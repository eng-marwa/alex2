import 'package:alex2/pages/page1.dart';
import 'package:alex2/pages/page2.dart';
import 'package:alex2/pages/page3.dart';
import 'package:alex2/ui_model/nav_item.dart';
import 'package:flutter/material.dart';

class AppUiConstants {
  AppUiConstants._();

  static List<NavItem> navItems = [
    NavItem(
      title: 'Home',
      icon: Icon(Icons.home),
      activeIcon: Icon(Icons.home, color: Colors.indigo),
      page: Page1(),
    ),
    NavItem(
      activeIcon: Icon(Icons.notifications, color: Colors.indigo),
      title: 'Notifications',
      icon: Badge(
        backgroundColor: Colors.red,
        label: Text('3'),
        textColor: Colors.white,
        child: Icon(Icons.notifications),
      ),
      page: Page2(),
    ),
    NavItem(
      title: 'Profile',
      icon: Icon(Icons.person),
      activeIcon: Icon(Icons.person, color: Colors.indigo),
      page: Page3(),
    ),
  ];

  static List<NavItem> newNavItems = [
    NavItem(
      title: 'Home',
      icon: Icon(Icons.home),
      activeIcon: Icon(Icons.home, color: Colors.indigo),
      page: Page1(),
    ),
    NavItem(
      activeIcon: Icon(Icons.notifications, color: Colors.indigo),
      title: 'Search',
      icon:  Icon(Icons.search),
      page: Page2(),
    ),
    NavItem(title: '', page: Page1()),
    NavItem(
      title: 'Profile',
      icon: Icon(Icons.person),
      activeIcon: Icon(Icons.person, color: Colors.indigo),
      page: Page3(),
    ),

    NavItem(
      title: 'Settings',
      icon: Icon(Icons.settings),
      activeIcon: Icon(Icons.person, color: Colors.indigo),
      page: Page3(),
    ),
  ];

  static List<Color> screenColors = [
    Colors.red[100]!,
    Colors.green[100]!,
    Colors.blue[100]!,
  ];
}
