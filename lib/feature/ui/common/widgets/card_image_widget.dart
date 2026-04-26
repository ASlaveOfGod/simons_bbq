import 'package:flutter/material.dart';
import '../../items/model/food.dart';

class CardImageWidget extends StatelessWidget {
  const CardImageWidget({
    super.key,
    required this.item,
    required this.squareImageSize,
  });

  final Food item;
  final double squareImageSize;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.hardEdge,
      child: Image.network(item.imageUrl, height: squareImageSize, width: squareImageSize, fit: BoxFit.cover),);
  }
}