import 'package:flutter/material.dart';
import '../cart/cart_sction.dart';
import 'display_section.dart';
import 'footer/footer.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    int gridCrossAxisCount = 3; // Default for smaller screens
    double screenWidth = MediaQuery.of(context).size.width;
    double squareImageSize = 80;

    List<Map<String, Object>> breakpoints = [
      {'crossAxisCount': 5, 'imageSize': 70},
      {'crossAxisCount': 4, 'imageSize': 60},
      {'crossAxisCount': 4, 'imageSize': 70},
      {'crossAxisCount': 3, 'imageSize': 60},
      {'crossAxisCount': 3, 'imageSize': 90},
      {'crossAxisCount': 2, 'imageSize': 100},
      {'crossAxisCount': 2, 'imageSize': 120},
      {'crossAxisCount': 1, 'imageSize': 140},
      {'crossAxisCount': 1, 'imageSize': 100}, // Default for very small screens
    ];

    Map<String, Object> screenFlex() {
      if (screenWidth > 1600) {
        return breakpoints[0];
      } else if (screenWidth > 1400) {
        return breakpoints[1];
      } else if (screenWidth > 1350) {
        return breakpoints[2];
      } else if (screenWidth > 1147) {
        return breakpoints[3];
      } else if (screenWidth > 1050) {
        return breakpoints[4];
      } else if (screenWidth > 900) {
        return breakpoints[5];
      } else if (screenWidth > 700) {
        return breakpoints[6];
      } else if (screenWidth > 500) {
        return breakpoints[7];
      } else if (screenWidth < 500) {
        return breakpoints[8];
      }
      return breakpoints[8];
    }

    return Scaffold(
      backgroundColor: Color(0xffffffff),
      body: Row(
        children: [
          // DisplayScreen has no Scaffold anymore
          Expanded(
            flex: screenWidth < 1360 ? 4 : 6,
            child: DisplayScreen(screenFlex: screenFlex),
          ),
          if (screenWidth > 1147) ...[
            VerticalDivider(),
            Expanded(flex: 2, child: CartScreen()),
          ],
        ],
      ),
      floatingActionButton: screenWidth > 900
          ? null
          : Builder(
              builder: (context) => FloatingActionButton(
                onPressed: () {
                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(16),
                      ),
                    ),
                    builder: (context) => footer(screenWidth),
                  );
                },
                child: const Icon(Icons.percent),
              ),
            ),
    );
  }
}
