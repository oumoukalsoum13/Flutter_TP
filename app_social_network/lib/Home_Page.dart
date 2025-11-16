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
      backgroundColor: const Color(0xFF333230),
      body: Container(
        height: MediaQuery.of(context).size.height,
        child: Stack(clipBehavior: Clip.none, children: [
          buildHeading(),
        ],),
      ),
    );
  }

  Widget buildHeading() {
    TextStyle menuStyle = const TextStyle(
      color: Colors.white,
      fontWeight: FontWeight.w300,
      fontSize: 22,
    );

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
      height: 200,
      width: double.infinity,
      child: Column(
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(Icons.menu,color:Colors.white,size:30),
              Icon(Icons.search,color:Colors.white,size:30)
            ],
          ),
          const SizedBox(height: 30),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            TextButton(onPressed: () {}, child: Text("Message",style: menuStyle)),
            TextButton(onPressed: () {}, child: Text("En ligne",style: menuStyle)),
            TextButton(onPressed: () {}, child: Text("Groupe",style: menuStyle)),
            
          ],)
        ],
      ),
    );


  }




  // Widget buildItem({
  //   double heigth = 200,
  //   double? width,
  //   Color color = Colors.orange,
  //   Widget? child,
  //   BoxShape? shape,
  // }) {
  //   return Container(
  //     height: heigth,
  //     width: width ?? MediaQuery.of(context).size.width - 40,
  //     margin: EdgeInsets.all(10),
  //     decoration: BoxDecoration(
  //       color: color,
  //       shape: shape ?? BoxShape.rectangle,
  //       gradient: LinearGradient(colors: [color, color.withOpacity(0.5)]),
  //     ),
  //     child: child ?? Text(""),
  //   );
  // }

  // Widget columnOverSized() {
  //   return Column(
  //     mainAxisAlignment: MainAxisAlignment.start,
  //     children: [
  //       buildItem(),
  //       buildItem(color: Colors.red),
  //       buildItem(color: Colors.green),
  //       buildItem(color: Colors.blue),
  //       buildItem(color: Colors.pink),
  //     ],
  //   );
  // }
}
