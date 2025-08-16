import 'package:alex2/ui_model/ui_constants.dart';
import 'package:flutter/material.dart';
import 'package:alex2/ui_model/ui_colors.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int pageIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppUiConstants.screenColors[pageIndex],
      body: AppUiConstants.navItems[pageIndex].page,
      bottomNavigationBar: Container(
        padding: EdgeInsets.zero,
        margin: EdgeInsets.fromLTRB(20, 5, 20, 24),
        decoration: BoxDecoration(
          color: Colors.yellow[100]!.withOpacity(0.5),
          boxShadow: [
            BoxShadow(
              color: Colors.white,
              blurStyle: BlurStyle.inner,
              spreadRadius: 2,
              blurRadius: 10,
            ),
          ],
          borderRadius: BorderRadius.circular(50),
        ),
        height: kBottomNavigationBarHeight,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: List.generate(
            AppUiConstants.navItems.length,
            (index) => IconButton(
              onPressed: () {
                setState(() {
                  pageIndex = index;
                });
              },
              icon: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Visibility(
                    visible: pageIndex == index,
                    replacement: AppUiConstants.navItems[index].icon ?? SizedBox(),
                    child: AppUiConstants.navItems[index].activeIcon!,
                  ),
                  pageIndex == index
                      ? Container(
                          width: 10,
                          height: 8,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            // color: AppUiConstants.screenColors[index],
                            color: Colors.indigo,
                          ),
                        )
                      : SizedBox(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
