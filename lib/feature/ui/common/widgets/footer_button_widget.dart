import 'package:flutter/material.dart';

class FooterButton extends StatelessWidget {
  const FooterButton({
    super.key,
    required this.text,
    required this.color,
    this.height = 60,
    this.width = 100,
    this.foregroundColor = const Color(0xff080a1e),
    required this.onTap,
  });

  final String text;
  final Color color;
  final Color foregroundColor;
  final double height;
  final double width;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: width,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        onPressed: (){
          onTap();
        },
        child: Text(
          text.capitalize(),
          textAlign: TextAlign.center,
          style: TextStyle(
            letterSpacing: .6,
            color: foregroundColor,
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

extension StringExtension on String {
  String toUpperCaseFirstLetter() {
    if (isEmpty) return this;
    return this[0].toUpperCase() + substring(1).toLowerCase();
  }

  String capitalize() {
    List<String> words = [];
    for (String word in split(' ')) {
      if (word.isNotEmpty) {
        String capitalizedWord = word.toUpperCaseFirstLetter();
        words.add('$capitalizedWord ');
      }
    }
    return words.join(' ');
  }
}
