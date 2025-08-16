import 'package:flutter/material.dart';

class Page1 extends StatelessWidget {
  const Page1({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.red[100],
      child: ListView.builder(
        itemCount: 200,
        itemBuilder: (context, index) =>
            Container(height: 100, child: Text('Item $index')),
      ),
    );
  }
}
