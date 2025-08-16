import 'package:flutter/material.dart';

class MyHomePage extends StatefulWidget {
  MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final PageController _pageController = PageController();
  int currentPage = 0;
  List<Color> colors = [
    Colors.red,
    Colors.green,
    Colors.blue,
    Colors.yellow,
    Colors.purple,
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView.builder(onPageChanged: (value) {
          setState(() {
            currentPage = value;
          });
        },
        controller: _pageController,
        itemCount: 5,
        itemBuilder: (context, index) => Container(color: colors[index]),
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          FloatingActionButton(onPressed: () {
            if(currentPage>0){
              currentPage --;
              _pageController.jumpToPage(currentPage);
            }else{
              _pageController.jumpToPage(colors.length - 1);
            }
          }, child: Icon(Icons.arrow_back)),
          FloatingActionButton(
            onPressed: () {
              if(currentPage<colors.length-1){
                currentPage++;
                _pageController.jumpToPage(currentPage);
              }else{
                _pageController.jumpToPage(0);
              }
            },
            child: Icon(Icons.arrow_forward),
          ),
        ],
      ),
    );
  }
}
