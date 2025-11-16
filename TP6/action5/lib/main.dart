import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.deepPurple),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          height:double.infinity,
          width: double.infinity,
          padding: const EdgeInsets.only(top:200,left: 100),
          decoration: BoxDecoration(
            image: DecorationImage(
              image: NetworkImage(
                "https://images.unsplash.com/photo-1498511133332-ad66b117f533?q=80&w=702&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
              ), // Lien direct vers l'image
              fit: BoxFit.cover,
            ),
          ),
          child: const Text(
            "Les palmiers",
            style: TextStyle(
              color:Colors.white,
              fontSize: 40,
              fontWeight: FontWeight.w300,
            ),
          ),
        ),
      ),
    );
  }
}
