import 'package:flutter/material.dart';
import 'package:simons_bbq/feature/ui/items/food_widgets/food_card.dart';
import '../common/widgets/headLineText.dart';
import '../items/model/food.dart';
import '../cart/cart_sction.dart';
import 'footer/footer.dart';

class DisplayScreen extends StatefulWidget {
  const DisplayScreen({super.key, required this.screenFlex,});

  final Map<String, Object> Function() screenFlex;

  @override
  State<DisplayScreen> createState() => _DisplayScreenState();
}

class _DisplayScreenState extends State<DisplayScreen> {
  String _selectedCategory = 'All Items';

  @override
  Widget build(BuildContext context) {
    final flexData = widget.screenFlex();

    double screenWidth = MediaQuery.of(context).size.width;

    int gridCrossAxisCount =
        flexData['crossAxisCount'] as int; // Default for smaller screens
    double squareImageSize = flexData['imageSize'] as double;

    return Column(
      children: [
        // Header Section
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  HeadLine(
                    text: 'Simons\'s BBQ Team',
                    color: Color(0xff1f272b),
                    fontSize: 21,
                  ),
                  Text('location ID# SIMON123', style: TextStyle(fontSize: 10)),
                ],
              ),
              const Spacer(),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'Last Synced',
                        style: TextStyle(fontSize: 12, color: Colors.black45),
                      ),
                      Row(
                        children: [
                          CircleAvatar(
                            backgroundColor: Colors.green,
                            radius: 4,
                          ),
                          SizedBox(width: 4),
                          Text('3mins ago', style: TextStyle(fontSize: 12)),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(width: 12),
                  ElevatedButton(onPressed: () {}, child: const Text('Help')),
                ],
              ),
            ],
          ),
        ),
        // Pill Category Selector
        Row(
          children: [
            Expanded(
              child: SizedBox(
                height: 50,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children:
                        [
                              'All Items',
                              'Food',
                              'Alcohol',
                              'Cold Drinks',
                              'Hot Drinks',
                            ]
                            .map(
                              (category) => Padding(
                                padding: const EdgeInsets.only(right: 8.0),
                                child: ChoiceChip(
                                  label: Text(category),
                                  selected: _selectedCategory == category,
                                  onSelected: (selected) {
                                    setState(() {
                                      _selectedCategory = category;
                                    });
                                  },
                                  backgroundColor: Colors.transparent,
                                  selectedColor: Color(0xfff07912),
                                  labelStyle: TextStyle(
                                    color: _selectedCategory == category
                                        ? Colors.white
                                        : Colors.blueGrey[700],
                                  ),
                                  shape: _selectedCategory == category
                                      ? const StadiumBorder()
                                      : RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                          side: BorderSide.none,
                                        ),
                                  showCheckmark: false,
                                ),
                              ),
                            )
                            .toList(),
                  ),
                ),
              ),
            ),
            if (screenWidth < 1148) ...[
              IconButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return Dialog(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16.0),
                        ),
                        child: SizedBox(
                          width: MediaQuery.of(context).size.width * 0.8,
                          height: MediaQuery.of(context).size.height * 0.8,
                          child: Column(
                            children: [
                              // Dialog Header
                              Container(
                                padding: EdgeInsets.all(16.0),
                                decoration: BoxDecoration(
                                  color: Color(0xfff07912),
                                  borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(16.0),
                                    topRight: Radius.circular(16.0),
                                  ),
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Your Cart',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    IconButton(
                                      onPressed: () =>
                                          Navigator.of(context).pop(),
                                      icon: Icon(
                                        Icons.close,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              // Cart Content
                              Expanded(child: CartScreen()),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
                icon: Icon(Icons.shopping_cart, color: Color(0xff313343)),
              ),
            ],
            SizedBox(width: 16),
          ],
        ),

        // The Content Area
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: gridCrossAxisCount,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 5 / 3,
              ),
              itemCount: Food.foodList.length,
              itemBuilder: (context, index) {
                final item = Food.foodList[index];
                return FoodCard(
                  screenWidth: screenWidth,
                  item: item,
                  squareImageSize: squareImageSize,
                );
              },
            ),
          ),
        ),

        // Footer Section
        if (screenWidth > 900) footer(screenWidth) else SizedBox(),
      ],
    );
  }

}

