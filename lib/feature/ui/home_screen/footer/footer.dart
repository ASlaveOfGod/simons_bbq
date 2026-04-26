import 'package:flutter/material.dart';

import '../../User/user.dart';
import '../../common/widgets/footer_button_widget.dart';
import '../../common/widgets/radiant_border_gesture_button_widget.dart';
import '../../common/widgets/voucher_heading_button_widget.dart';

Padding footer(double screenWidth) => Padding(
  padding: const EdgeInsets.all(8.0),
  child: SizedBox(
    height: screenWidth > 1355 ? 110: screenWidth > 900 ? 180 : 270,
    child: Card(
      elevation: 20,
      shadowColor: Color(0xfff0f0f0),
      color: Color(0xffffffff),
      child: SizedBox(
        height: 100,
        width: double.infinity,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Wrap(
            spacing: 10,
            runSpacing: 10,
            direction: screenWidth > 900 ? Axis.vertical : Axis.horizontal,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  VoucherHeading(text: 'Wristland Information'),
                  SizedBox(height: 4),
                  SizedBox(
                    width: 340,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Card(
                          elevation: 0,
                          clipBehavior: Clip.hardEdge,
                          child: Image.network(
                            height: 50,
                            width: 50,
                            fit: BoxFit.cover,
                            User.demoUsers[0].profilePictureUrl,
                          ),
                        ),
                        SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              User.demoUsers[0].name,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1.5,
                              ),
                            ),
                            SizedBox(height: 4),
                            Container(
                              padding: EdgeInsets.symmetric(
                                vertical: 8,
                                horizontal: 16,
                              ),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.all(
                                  Radius.circular(20),
                                ),
                                gradient: LinearGradient(
                                  colors: [
                                    Color(0xffe6a50f),
                                    Color(0xffe35b51),
                                    Color(0xffd53d95),
                                  ],
                                ),
                              ),
                              child: Text(
                                'VIP ticket holder'.toUpperCase(),
                                style: TextStyle(
                                  fontSize: 10,
                                  letterSpacing: .6,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                        Spacer(),
                        FooterButton(
                          text: 'unlink',
                          color: Color(0xffec5475),
                          foregroundColor: Colors.white,
                          onTap: () {},
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(width: 4),
              VerticalDivider(
                thickness: 1,
                color: Colors.black12,
                width: 20,
              ),
              SizedBox(width: 4),
              SizedBox(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        VoucherHeading(
                          text: 'Select available Promo to apply',
                        ),
                        SizedBox(width: 16),
                        VoucherHeading(
                          text: '(Limit 1 per order)',
                          color: Colors.grey,
                          fontSize: 10,
                        ),
                      ],
                    ),
                    SizedBox(height: 4),
                    Wrap(
                      spacing: 10,
                      direction: screenWidth > 1355
                          ? Axis.horizontal
                          : Axis.vertical,
                      runSpacing: 10,
                      children: [
                        RadiantBorderGestureButton(
                          text: '5\$ off any item',
                          colors: [
                            Color(0xffe6a50f),
                            Color(0xffe35b51),
                            Color(0xffd53d95),
                          ],
                          height: screenWidth < 900 ? 40 : 60,
                          width: 150,
                          screenWidth: screenWidth,
                        ),
                        Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          direction: screenWidth > 900
                              ? Axis.horizontal
                              : Axis.vertical,
                          children: [
                            FooterButton(
                              text: 'free beverage',
                              color: Color(0xfff3f5f7),
                              width: 130,
                              onTap: () {},
                              height: screenWidth < 900 ? 40 : 60,
                            ),
                            FooterButton(
                              text: '20% off entire order',
                              color: Color(0xfff3f5f7),
                              width: 180,
                              onTap: () {},
                              height: screenWidth < 900 ? 30 : 60,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              //Column(children: []),
            ],
          ),
        ),
      ),
    ),
  ),
);
