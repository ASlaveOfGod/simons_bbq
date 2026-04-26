import 'package:flutter/material.dart';

class RadiantBorderGestureButton extends StatelessWidget {
  const RadiantBorderGestureButton({
    super.key,
    required this.text,
    required this.colors,
    required this.screenWidth,
    required this.height,
    required this.width,
  });

  final String text;
  final List<Color> colors;
  final double screenWidth;
  final double height;
  final double width;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {}, // print('Button Tapped!'),
      child: Container(
        height: height,
          width: width,
        padding: const EdgeInsets.all(3),
        // Border thickness
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: colors),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Center(
          child: Container(
            height: height,
            width: width,
            decoration: BoxDecoration(
              color: Color(0xfff3f5f7),
              borderRadius: BorderRadius.circular(8), // Smaller radius
            ),
            padding: const EdgeInsets.all(8),
            child: Center(
              child: Text(
                text,
                style: TextStyle(
                  letterSpacing: 1,
                  color: Color(0xff080a1e),
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
