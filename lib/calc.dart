import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';

class Calculator extends StatefulWidget {
  const Calculator({super.key});

  @override
  State<Calculator> createState() => _CalculatorState();
}

class _CalculatorState extends State<Calculator> {
  String input = "";
  String output = "0";

  void buttonpressed(String value) {
    setState(() {
      if (value == "AC") {
        input = "";
        output = "0";
      } else if (value == "⌫ ") {
        input = input.isNotEmpty ? input.substring(0, input.length - 1) : "";
      } else if (value == "=") {
        try {
          output = _evaluateExpression(input);
        } catch (e) {
          output = "error";
        }
      } else {
        input = input + value;
      }
    });
  }

  String _evaluateExpression(String expression) {
    try {
      // Replace calculator symbols with standard math symbols
      expression = expression.replaceAll('x', '*').replaceAll('÷', '/');

      Parser p = Parser();
      Expression exp = p.parse(expression);
      ContextModel cm = ContextModel();
      double result = exp.evaluate(EvaluationType.REAL, cm);

      return result.toString();
    } catch (e) {
      return "Error";
    }
  }

  Widget button(String textt) {
    return ElevatedButton(
      onPressed: () {
        buttonpressed(textt);
      },
      style: ElevatedButton.styleFrom(
        padding: EdgeInsets.all(24),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
        backgroundColor:
            textt == "=" ||
                textt == "-" ||
                textt == "+" ||
                textt == "AC" ||
                textt == "x" ||
                textt == "÷" ||
                textt == "⌫" ||
                textt == "%" ||
                textt == "()" ||
                textt == "."
            ? const Color.fromARGB(255, 6, 219, 226)
            : const Color.fromARGB(255, 90, 157, 184),
        foregroundColor: const Color.fromARGB(255, 24, 23, 20),
      ),
      child: Text(textt, style: TextStyle(fontSize: 25)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 10, 12, 10),
      body: Column(
        children: [
          Expanded(
            child: Container(
              alignment: Alignment.bottomRight,
              padding: EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    input,
                    style: TextStyle(fontSize: 30, color: Colors.white),
                  ),
                  Text(
                    output,
                    style: TextStyle(fontSize: 30, color: Colors.white),
                  ),
                ],
              ),
            ),
          ),
          Column(
            children: [
              Row(
                children: [
                  SizedBox(width: 3),
                  Expanded(child: button("AC")),
                  SizedBox(width: 3),
                  Expanded(child: button("⌫")),
                  SizedBox(width: 3),
                  Expanded(child: button("%")),
                  SizedBox(width: 3),
                  Expanded(child: button("÷")),
                  SizedBox(width: 3),
                ],
              ),
              SizedBox(height: 3),
              Row(
                children: [
                  SizedBox(width: 3),
                  Expanded(child: button("7")),
                  SizedBox(width: 3),
                  Expanded(child: button("8")),
                  SizedBox(width: 3),
                  Expanded(child: button("9")),
                  SizedBox(width: 3),
                  Expanded(child: button("x")),
                  SizedBox(width: 3),
                ],
              ),
              SizedBox(height: 3),
              Row(
                children: [
                  SizedBox(width: 3),
                  Expanded(child: button("4")),
                  SizedBox(width: 3),
                  Expanded(child: button("5")),
                  SizedBox(width: 3),
                  Expanded(child: button("6")),
                  SizedBox(width: 3),
                  Expanded(child: button("-")),
                  SizedBox(width: 3),
                ],
              ),
              SizedBox(height: 3),
              Row(
                children: [
                  SizedBox(width: 3),
                  Expanded(child: button("1")),
                  SizedBox(width: 3),
                  Expanded(child: button("2")),
                  SizedBox(width: 3),
                  Expanded(child: button("3")),
                  SizedBox(width: 3),
                  Expanded(child: button("+")),
                  SizedBox(width: 3),
                ],
              ),
              SizedBox(height: 3),
              Row(
                children: [
                  SizedBox(width: 3),
                  Expanded(child: button("()")),
                  SizedBox(width: 3),
                  Expanded(child: button("0")),
                  SizedBox(width: 3),
                  Expanded(child: button(".")),
                  SizedBox(width: 3),
                  Expanded(child: button("=")),
                  SizedBox(width: 3),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
