import 'dart:async';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: Horloge());
  }
}

class Horloge extends StatefulWidget {
  const Horloge({super.key});

  @override
  State<Horloge> createState() => _HorlogeState();
}

class _HorlogeState extends State<Horloge> {
  String _hCourante = "00";
  String _mCourante = "00";
  String _sCourante = "00";

  Timer? _timerHorloge; // nullable pour éviter l’erreur
  bool _startHorloge = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFe66465), Color(0xFF9198e5)],
          ),
        ),
        child: Center(child: buildColonneCentrale()),
      ),
    );
  }

  ElevatedButton buildStartButton() {
    return ElevatedButton(
      onPressed: () {
        if (_startHorloge == false) {
          _startHorloge = true;
          demarreHorloge();
        }
      },
      child: const Icon(Icons.play_arrow, size: 25, color: Colors.white),
      style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
    );
  }

  ElevatedButton buildPauseButton() {
    return ElevatedButton(
      onPressed: () {
        if (_startHorloge == true) {
          _startHorloge = false;
          arreterHorloge();
        }
      },
      child: const Icon(Icons.pause, size: 25, color: Colors.white),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.red,
        minimumSize: const Size(100, 50),
      ),
    );
  }

  Row buildLigneControles() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [buildStartButton(), buildPauseButton()],
    );
  }

  Widget buildAffichageHorraire(value, text) {
    return Container(
      height: 150,
      width: 100,
      margin: const EdgeInsets.only(right: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "$value",
            style: const TextStyle(
              color: Colors.blueGrey,
              fontSize: 80,
              fontWeight: FontWeight.w500,
            ),
          ),
          Text(
            "$text",
            style: const TextStyle(
              color: Colors.blueGrey,
              fontSize: 20,
              fontWeight: FontWeight.w300,
            ),
          ),
        ],
      ),
    );
  }

  Row buildHeureCourant() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        buildAffichageHorraire(_hCourante, "heures"),
        buildAffichageHorraire(_mCourante, "minutes"),
        buildAffichageHorraire(_sCourante, "secondes"),
      ],
    );
  }

  Column buildColonneCentrale() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        buildHeureCourant(),
        buildLigneControles(),
      ],
    );
  }

  void demarreHorloge() {
    _timerHorloge = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        final now = DateTime.now();
        _hCourante = now.hour.toString().padLeft(2, '0');
        _mCourante = now.minute.toString().padLeft(2, '0');
        _sCourante = now.second.toString().padLeft(2, '0');
      });
    });
  }

  void arreterHorloge() {
    _timerHorloge?.cancel();
  }

  @override
  void dispose() {
    _timerHorloge?.cancel();
    super.dispose();
  }
}
