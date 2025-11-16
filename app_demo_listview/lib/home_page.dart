import 'package:flutter/material.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _HomePageState();
}

class _HomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: columnOverSized(),
    );
  }

  Widget buildItem({
    double heigth = 200,
    double? width,
    Color color = Colors.orange,
    Widget? child,
    BoxShape? shape,
  }) {
    return Container(
      height: heigth,
      width: width ?? MediaQuery.of(context).size.width - 40,
      margin: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: color,
        shape: shape ?? BoxShape.rectangle,
        gradient: LinearGradient(colors: [color, color.withOpacity(0.5)]),
      ),
      child: child ?? Text(""),
    );
  }

  Widget columnOverSized() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        buildItem(),
        buildItem(color: Colors.red),
        buildItem(color: Colors.green),
        buildItem(color: Colors.blue),
        buildItem(color: Colors.pink),
      ],
    );
  }
 
 

  
}
