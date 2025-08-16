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
      backgroundColor: Colors.teal[50],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        type: BottomNavigationBarType.shifting,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        fixedColor: Colors.indigo,
        unselectedItemColor: Colors.grey,
        onTap: (value) {
          setState(() {
            currentIndex = value;
          });
        },
        currentIndex: currentIndex,
        items: AppUiConstants.newNavItems
            .map((e) => BottomNavigationBarItem(icon: e.icon??SizedBox(), label: e.title))
            .toList(),
      ),
      floatingActionButton: FloatingActionButton(shape: CircleBorder(),
        backgroundColor: Colors.white,
        elevation: 0,
        onPressed: () {},
        child: Badge(
          backgroundColor: Colors.red,
          label: Text('3'),
          textColor: Colors.white,
          child: Icon(Icons.notifications),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }
}
