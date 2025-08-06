import 'package:flutter/material.dart';

class buttonWidget extends StatelessWidget {
  String text;
  Color? color;
  final VoidCallback onClicked;

  buttonWidget({
    super.key,
    required this.text,
    this.color,
    required this.onClicked,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ElevatedButton(
          onPressed: onClicked,
          style: ElevatedButton.styleFrom(
            padding: EdgeInsets.all(16),
            backgroundColor: color ?? Colors.grey.shade900,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(40),
            ),
            elevation: 5,
            shadowColor: Colors.black54,
            side: BorderSide(color: Colors.grey.shade900, width: 1.5),
          ),
          child: Text(
            text,
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}
