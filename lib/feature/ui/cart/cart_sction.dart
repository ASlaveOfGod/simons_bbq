import 'package:flutter/material.dart';
import 'package:simons_bbq/feature/ui/common/widgets/card_image_widget.dart';
import 'package:simons_bbq/feature/ui/common/widgets/footer_button_widget.dart';
import 'package:simons_bbq/feature/ui/common/widgets/headLineText.dart';
import '../User/user.dart';
import 'cart_item.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  Map<double, double> iconButtonSize = {36: 14};

  @override
  initState() {
    super.initState();
    calculateTotalPrice();
  }

  double calculateTotalPrice() {
    return CartItem.calculateTotalPrice();
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    if (screenWidth > 1400) {
      iconButtonSize = {38: 15};
    }

    return Column(
      children: [
        SizedBox(height: 4),
        Padding(
          padding: const EdgeInsets.all(6.0),
          child: Row(
            children: [
              HeadLine(
                text: 'Current Order',
                color: Color(0xff1f272b),
                fontSize: 20,
              ),
              Spacer(),
              FooterButton(
                text: 'Clear All',
                color: Color(0xfffdedf0),
                foregroundColor: Color(0xffda7491),
                height: 46,
                width: 90,
                onTap: () {
                  setState(() {
                    CartItem.allItems.clear();
                  });
                },
              ),
              SizedBox(width: 8),
              IconButton(onPressed: () {}, icon: Icon(Icons.settings_outlined)),
            ],
          ),
        ),
        SizedBox(height: 4),
        Expanded(
          child: ListView.builder(
            itemCount: CartItem.allItems.length,
            itemBuilder: (context, index) => ListTile(
              leading: CardImageWidget(
                item: CartItem.allItems[index].item,
                squareImageSize: 34,
              ),
              title: SizedBox(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Expanded(
                      flex: 6,
                      child: Text(
                        CartItem.allItems[index].item.name,
                        maxLines: 3,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 5,
                      child: Row(
                        children: [
                          SizedBox(
                            width: iconButtonSize.keys.first,
                            height: iconButtonSize.keys.first,
                            child: Card(
                              color: CartItem.allItems[index].itemCount == 1
                                  ? Color(0xffec5475)
                                  : Color(0xfff3f5f5),
                              child: IconButton(
                                iconSize: iconButtonSize.values.first,
                                onPressed: () {
                                  setState(() {
                                    CartItem.allItems[index].decrement();
                                    calculateTotalPrice();
                                  });
                                },
                                icon: Icon(
                                  color: CartItem.allItems[index].itemCount == 1
                                      ? Colors.white
                                      : Colors.black,
                                  CartItem.allItems[index].itemCount == 1
                                      ? Icons.delete_outline_rounded
                                      : Icons.remove,
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(6.0),
                            child: Text(
                              CartItem.allItems[index].itemCount.toString(),
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          SizedBox(
                            height: iconButtonSize.keys.first,
                            width: iconButtonSize.keys.first,
                            child: Card(
                              color: Color(0xfff3f5f5),
                              child: IconButton(
                                iconSize: iconButtonSize.values.first,
                                onPressed: () {
                                  setState(() {
                                    CartItem.allItems[index].increment();
                                    calculateTotalPrice();
                                  });
                                },
                                icon: Icon(Icons.add),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              trailing: Text(
                '\$${CartItem.allItems[index].item.price}',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
              ),
            ),
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
          ),
        ),
        Container(
          height: 20,
          width: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.white, Colors.white24,],
              begin: Alignment.bottomCenter,
              end: Alignment.topCenter,
            ),
          ),
        ),
        billCard(),
        userCredit(),
        SizedBox(height: 4),
        FooterButton(
          text: 'Pay With Cashless Credit',
          color: Color(0xfff07912),
          foregroundColor: Colors.white,
          height: 46,
          width: double.infinity,
          onTap: () {},
        ),
        SizedBox(height: 4),
        totalDueSection(),
      ],
    );
  }

  Padding totalDueSection() {
    return Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Balance due',
              style: TextStyle(fontSize: 12, color: Colors.black54),
            ),
            Text(
              '\$${CartItem.totalPrice - User.demoUsers[0].cashlessCredit}',
              style: TextStyle(
                fontSize: 12,
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      );
  }

  Card userCredit() {
    return Card(
        color: Colors.white,
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  HeadLine(
                    text: 'cashless credit',
                    color: Colors.black54,
                    fontSize: 12,
                  ),
                  HeadLine(
                    text: '\$${User.demoUsers[0].cashlessCredit.toString()}',
                    color: Color(0xfff07912),
                    fontSize: 18,
                  ),
                ],
              ),
              Spacer(),
              FooterButton(
                text: 'Cancel',
                color: Color(0xfff3f5f7),
                foregroundColor: Colors.black54,
                height: 46,
                width: 90,
                onTap: () {},
              ),
            ],
          ),
        ),
      );
  }

  Card billCard() {
    return Card(
        color: Colors.white,
        child: Padding(
          padding: EdgeInsets.all(10.0),
          child: Column(
            spacing: 4,
            children: [
              Row(
                children: [
                  Text('Subtotal', style: TextStyle(fontSize: 14)),
                  Spacer(),
                  Text(
                    '\$${CartItem.subtotal}',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Text('Discount', style: TextStyle(fontSize: 14)),
                  Spacer(),
                  Text(
                    '- \$${CartItem.discount}',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Text('Sales Tax', style: TextStyle(fontSize: 14)),
                  Spacer(),
                  Text(
                    '\$${CartItem.tax}',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              Divider(),
              Row(
                children: [
                  Text(
                    'Total',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Spacer(),
                  Text(
                    '\$${CartItem.totalPrice}',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
  }
}
