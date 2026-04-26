import 'package:flutter/material.dart';
import '../../common/widgets/card_image_widget.dart';
import '../model/food.dart';

class FoodCard extends StatefulWidget {
  FoodCard({
    super.key,
    required this.item,
    this.squareImageSize = 80,
    this.screenWidth = 80,
  });

  final Food item;
  final double squareImageSize;
  double screenWidth;

  @override
  State<FoodCard> createState() => _FoodCardState();
}

class _FoodCardState extends State<FoodCard> {
  @override
  Widget build(BuildContext context) {
    return Card(
      color: Color(0xffffffff),
      elevation: 0,
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300, width: 1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.item.name,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    height: widget.screenWidth > 1360 ? 85 : 75,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${widget.item.weight} gm',
                          style: TextStyle(
                            fontSize: 12,
                            color: Color(0xffc0c2c6),
                          ),
                        ),
                        Spacer(),
                        Text(
                          '\$${widget.item.price}',
                          style: TextStyle(
                            fontSize: 18,
                            color: Color(0xffe7792e),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  CardImageWidget(
                    item: widget.item,
                    squareImageSize: widget.squareImageSize,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
