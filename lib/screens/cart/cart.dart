import 'package:blinkit/widgets/list_view_normal.dart';
import 'package:blinkit/widgets/ui_helper.dart';
import 'package:flutter/material.dart';
import 'package:blinkit/widgets/sticky_navbar.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final List<Map<String, dynamic>> products = [
    {
      "name": "Amul Taaza Toned Fresh Milk",
      "price": 27,
      "time": "11 Minutes",
      "image": "milk.png",
    },
    {
      "name": "Hybrid Tomato",
      "price": 28,
      "time": "1 Hours",
      "image": "tomato.png",
    },
    {
      "name": "Potato (Aloo)",
      "price": 12,
      "time": "16 Minutes",
      "image": "potato.png",
    },
    {
      "name": "Potato (Aloo)",
      "price": 12,
      "time": "16 Minutes",
      "image": "potato.png",
    },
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
              collapsedNavbarBackgroundColor: Color.fromARGB(255, 247, 196, 26),
              expandedNavbarBackgroundColor: const Color(0xFFFFF8E1),
              textColor: Colors.white,

              expandedBackgroundGradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                colors: [
                  Color.fromARGB(255, 247, 196, 26),
                  Color.fromARGB(255, 247, 196, 26),
                  Color.fromARGB(255, 247, 196, 26),
                  Color(0xFFFFECB3).withOpacity(0.7),
                ],
              ),

              expandedBackgroundDecorationImage: Image.asset(
                "assets/images/bg.png",
                fit: BoxFit.cover,
              ),

              // Search callback
              onSearchChanged: (value) {
                print("Searching for: $value");
              },
            ),

            SliverToBoxAdapter(
              child: Column(
                children: [
                  Image.asset(
                    "assets/images/cart.png",
                    scale: 0.9,
                    height: 200,
                  ),
                  Padding(
                    padding: EdgeInsetsGeometry.symmetric(horizontal: 20),
                    child: Column(
                      children: [
                        UiHelper.CustomText(
                          fontFamily: "bold",
                          text: "Reordering will be easy",
                          fontSize: 19,
                          color: Color.fromARGB(255, 0, 0, 0),
                          fontWeight: FontWeight.bold,
                        ),
                        UiHelper.CustomText(
                          text:
                              "Items you order will show up here so you can buy them again easily.",
                          fontSize: 14,
                          color: Color.fromARGB(255, 0, 0, 0),
                          fontWeight: FontWeight.bold,
                          textAlign: TextAlign.center,
                        ),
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
                        text: "Best Sellers",
                        fontSize: 19,
                        color: Color.fromARGB(255, 0, 0, 0),
                        fontWeight: FontWeight.bold,
                        textAlign: TextAlign.start,
                      ),
                    ),
                  ),
                  ListViewNormal(elements: products),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
