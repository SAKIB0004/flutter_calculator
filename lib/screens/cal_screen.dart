import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';
import '../widgets/buttonWidget.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String _output = '0';
  String _input = '';

  // ✅ Handles digit press
  void _onDigit(String digit) {
    setState(() {
      if (_output == '0' || _input.endsWith('=')) {
        _output = digit;
        _input = digit;
      } else {
        _output += digit;
        _input += digit;
      }
    });
  }

  // ✅ Handles operator press
  void _onOperator(String op) {
    setState(() {
      if (_input.isEmpty || _input.endsWith(' ') || _input.endsWith('=')) return;
      _input += ' $op ';
      _output += op;
    });
  }

  // ✅ Handles clear
  void _onClear() {
    setState(() {
      _input = '';
      _output = '0';
    });
  }

  // ✅ Handles delete
  void _onDelete() {
    setState(() {
      if (_input.isNotEmpty) {
        _input = _input.substring(0, _input.length - 1);
        _output = _input.isEmpty ? '0' : _input;
      }
    });
  }

  // ✅ Handles percentage
  void _onPercent() {
    setState(() {
      try {
        double val = double.tryParse(_output) ?? 0;
        val /= 100;
        _output = val.toString();
        _input = _output;
      } catch (e) {
        _output = 'Error';
      }
    });
  }

  // ✅ Handles decimal
  void _onDecimal() {
    setState(() {
      if (!_output.contains('.')) {
        _output += '.';
        _input += '.';
      }
    });
  }

  // ✅ Handles equals
  void _onEqual() {
    setState(() {
      try {
        String finalInput = _input.replaceAll('×', '*').replaceAll('÷', '/');
        Parser p = Parser();
        Expression exp = p.parse(finalInput);
        ContextModel cm = ContextModel();
        double eval = exp.evaluate(EvaluationType.REAL, cm);

        _output = eval.toStringAsFixed(eval.truncateToDouble() == eval ? 0 : 2);
        _input += ' =';
      } catch (e) {
        _output = 'Error';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.black,
        body: Column(
          children: [
            const SizedBox(height: 320),
            // ✅ Expression history
            Padding(
              padding: const EdgeInsets.only(right: 20),
              child: Align(
                alignment: Alignment.bottomRight,
                child: Text(
                  _input,
                  style: const TextStyle(
                    fontSize: 20,
                    color: Colors.grey,
                  ),
                ),
              ),
            ),
      
            // ✅ Output display
            Padding(
              padding: const EdgeInsets.only(right: 20, top: 10),
              child: Align(
                alignment: Alignment.bottomRight,
                child: Text(
                  _output,
                  style: const TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
      
            //const Spacer(),
      
            // Buttons row by row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                buttonWidget(text: 'AC', onClicked: _onClear),
                buttonWidget(text: 'DEL', onClicked: _onDelete),
                buttonWidget(text: '%', onClicked: _onPercent),
                buttonWidget(
                  text: '/',
                  onClicked: () => _onOperator('/'),
                  color: Colors.orange.shade600,
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                buttonWidget(text: '1', onClicked: () => _onDigit('1')),
                buttonWidget(text: '2', onClicked: () => _onDigit('2')),
                buttonWidget(text: '3', onClicked: () => _onDigit('3')),
                buttonWidget(
                  text: '*',
                  onClicked: () => _onOperator('*'),
                  color: Colors.orange.shade600,
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                buttonWidget(text: '4', onClicked: () => _onDigit('4')),
                buttonWidget(text: '5', onClicked: () => _onDigit('5')),
                buttonWidget(text: '6', onClicked: () => _onDigit('6')),
                buttonWidget(
                  text: '-',
                  onClicked: () => _onOperator('-'),
                  color: Colors.orange.shade600,
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                buttonWidget(text: '7', onClicked: () => _onDigit('7')),
                buttonWidget(text: '8', onClicked: () => _onDigit('8')),
                buttonWidget(text: '9', onClicked: () => _onDigit('9')),
                buttonWidget(
                  text: '+',
                  onClicked: () => _onOperator('+'),
                  color: Colors.orange.shade600,
                ),
              ],
            ),
            /*Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                buttonWidget(text: '0', onClicked: () => _onDigit('0')),
                buttonWidget(text: '00', onClicked: () => _onDigit('00')),
                buttonWidget(text: '.', onClicked: _onDecimal),
                buttonWidget(
                  text: '=',
                  onClicked: _onEqual,
                  color: Colors.orange.shade600,
                ),
              ],
            ),*/
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: ElevatedButton(
                      onPressed: ()=> _onDigit('0'),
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
                      child: Text('0',
                          style: TextStyle(
                              fontSize: 24
                          )
                      )
                  )
                ),
                buttonWidget(text: '.', onClicked: () => _onDecimal()),
                buttonWidget(text: '=', onClicked: _onEqual, color: Colors.orange.shade600),
              ],
            )


            //const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
