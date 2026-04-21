import 'package:calculator/calc.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class Splash extends StatelessWidget {
  const Splash({super.key});

  @override
  Widget build(BuildContext context) {
    Future.delayed(Duration(seconds: 5), () {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => Calculator()),
      );
    });
    return Scaffold(
      body: Center(child: Lottie.asset("assets/Calculator.json")),
    );
  }
}
