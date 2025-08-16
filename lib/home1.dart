import 'package:alex2/ui_model/ui_constants.dart';
import 'package:flutter/material.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppUiConstants.navItems[currentIndex].page,
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.shifting,showSelectedLabels: true,showUnselectedLabels: true,
        fixedColor: Colors.indigo,
        unselectedItemColor: Colors.grey,
        onTap: (value) {
          setState(() {
            currentIndex = value;
          });
        },
        currentIndex: currentIndex,
        items: AppUiConstants.navItems
            .map((e) => BottomNavigationBarItem(icon: e.icon ??SizedBox(), label: e.title))
            .toList(),
      ),
    );
  }
}
/*
NavigationBar(
        animationDuration: Duration(seconds: 2),
        indicatorColor: Colors.yellow[100],
        backgroundColor: Colors.indigo[100],
        indicatorShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(bottomRight: Radius.circular(50),
              bottomLeft: Radius.circular(50)),
          side: BorderSide(color: Colors.black),
        ),
        onDestinationSelected: (value) {
          setState(() {
            currentIndex = value;
          });
        },
        selectedIndex: currentIndex,
        destinations: AppUiConstants.navItems
            .map((e) => NavigationDestination(icon: e.icon, label: e.title))
            .toList(),
      ),
 */

/*
BottomNavigationBar(
        onTap: (value) {
          setState(() {
            currentIndex = value;
          });
        },
        currentIndex: currentIndex,
        items: AppUiConstants.navItems
            .map(
              (e) =>
                  BottomNavigationBarItem(icon: e.icon, label: e.title),
            )
            .toList(),
      ),
 */
