import 'package:flutter/material.dart';

class VoucherHeading extends StatelessWidget {
  const VoucherHeading({
    super.key,
    required this.text,
    this.fontSize = 12,
    this.color = Colors.black,
  });

  final String text;
  final double fontSize;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Text(
      text.toUpperCase(),
      style: TextStyle(
        fontWeight: FontWeight.bold,
        fontSize: fontSize,
        color: color,
      ),
    );
  }
}