import 'package:flutter/material.dart';

import '../widgets/buttonWidget.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String _output = '1000';
  String _input = '';
  String _operator = '';
  double num = 0.0;
  double num2 = 0.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        //crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Container(
              alignment: Alignment.bottomRight,
              padding: const EdgeInsets.all(20.0),
              child: Text(
                _output,
                style: TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              buttonWidget(text: 'AC', onClicked: () {}),
              buttonWidget(text: 'DEL', onClicked: () {}),
              buttonWidget(text: '%', onClicked: () {}),
              buttonWidget(
                text: '/',
                onClicked: () {},
                color: Colors.orange.shade600,
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              buttonWidget(text: '1', onClicked: () {}),
              buttonWidget(text: '2', onClicked: () {}),
              buttonWidget(text: '3', onClicked: () {}),
              buttonWidget(
                text: '*',
                onClicked: () {},
                color: Colors.orange.shade600,
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              buttonWidget(text: '4', onClicked: () {}),
              buttonWidget(text: '5', onClicked: () {}),
              buttonWidget(text: '6', onClicked: () {}),
              buttonWidget(
                text: '-',
                onClicked: () {},
                color: Colors.orange.shade600,
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              buttonWidget(text: '7', onClicked: () {}),
              buttonWidget(text: '8', onClicked: () {}),
              buttonWidget(text: '9', onClicked: () {}),
              buttonWidget(
                text: '+',
                onClicked: () {},
                color: Colors.orange.shade600,
              ),
            ],
          ),
Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              buttonWidget(text: '0', onClicked: () {},),
              buttonWidget(text: '00', onClicked: () {},),
              buttonWidget(text: '.', onClicked: () {},),
              buttonWidget(
                  text: '=', onClicked: () {}, color: Colors.orange.shade600),
            ],
          ),

          Row(
            children: [
              Expanded(
                flex: 2,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.all(16),
                    backgroundColor: Colors.grey.shade900,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(40),
                    ),
                    elevation: 5,
                    shadowColor: Colors.black54,
                    side: BorderSide(color: Colors.grey.shade900, width: 1.5),
                  ),
                  child: Text(
                    '0',
                    style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              buttonWidget(text: '.', onClicked: () {}),
              buttonWidget(
                text: '=',
                onClicked: () {},
                color: Colors.orange.shade600,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
