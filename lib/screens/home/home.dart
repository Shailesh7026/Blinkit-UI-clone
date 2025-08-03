import 'package:blinkit/widgets/list_view_classic.dart';
import 'package:blinkit/widgets/list_view_minimal.dart';
import 'package:blinkit/widgets/list_view_normal.dart';
import 'package:blinkit/widgets/sticky_navbar.dart';
import 'package:blinkit/widgets/ui_helper.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});
  final List<Map<String, dynamic>> products = [
    {
      "name": "Golden Glass Wooden Lid Candle (Oudh)",
      "price": 79,
      "time": "11 Minutes",
      "image": "image 54.png",
    },
    {
      "name": "Royal Gulab Jamun By Bikano",
      "price": 28,
      "time": "1 Hours",
      "image": "image 57.png",
    },
    {
      "name": "Bikaji Bhujia",
      "price": 79,
      "time": "16 Minutes",
      "image": "image 63.png",
    },
    {
      "name": "Potato (Aloo)",
      "price": 12,
      "time": "16 Minutes",
      "image": "potato.png",
    },
  ];

  final List<Map<String, dynamic>> categories = [
    {"image": "image 41.png", "name": "Vegetables & \nFruits"},
    {"image": "image 42.png", "name": "Atta, Dal & \nRice"},
    {"image": "image 43.png", "name": "Oil, Ghee & \nMasala"},
    {"image": "image 44 (1).png", "name": "Dairy, Bread & \nMilk"},
    {"image": "image 45 (1).png", "name": "Biscuits & \nBakery"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            StickyNavbar(
              key: UniqueKey(),
              title: "Blinkit in",
              subTitle: "20 Minutes Delivery",
              address: "Flat 302, Green Residency, New Delhi",
              profileImage: "user.png",
              collapsedNavbarBackgroundColor: Colors.redAccent,
              expandedNavbarBackgroundColor: Colors.redAccent,
              textColor: Colors.white,
              onSearchChanged: (value) {
                print("Searching for: $value");
              },
            ),

            SliverToBoxAdapter(
              child: Column(
                children: [
                  Container(
                    height: 240,
                    decoration: BoxDecoration(color: Colors.redAccent),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Image.asset("assets/images/image 60.png"),
                            Image.asset("assets/images/image 55.png"),
                            UiHelper.CustomText(
                              text: "Mega Diwali Sale",
                              fontSize: 24,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              textAlign: TextAlign.start,
                            ),
                            Image.asset("assets/images/image 55.png"),
                            Image.asset("assets/images/image 61.png"),
                          ],
                        ),
                        ListViewClassic(elements: categories),
                      ],
                    ),
                  ),
                  SizedBox(height: 35),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 15),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: UiHelper.CustomText(
                        fontFamily: "bold",
                        text: "Recommended",
                        fontSize: 19,
                        color: Color.fromARGB(255, 0, 0, 0),
                        fontWeight: FontWeight.bold,
                        textAlign: TextAlign.start,
                      ),
                    ),
                  ),
                  ListViewNormal(elements: products),
                  SizedBox(height: 5),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 15),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: UiHelper.CustomText(
                        fontFamily: "bold",
                        text: "Grocery & Kitchen",
                        fontSize: 19,
                        color: Color.fromARGB(255, 0, 0, 0),
                        fontWeight: FontWeight.bold,
                        textAlign: TextAlign.start,
                      ),
                    ),
                  ),
                  ListViewMinimal(elements: categories),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
