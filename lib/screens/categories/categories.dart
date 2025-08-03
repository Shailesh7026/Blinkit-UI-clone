import 'package:blinkit/widgets/list_view_minimal.dart';
import 'package:blinkit/widgets/sticky_navbar.dart';
import 'package:blinkit/widgets/ui_helper.dart';
import 'package:flutter/material.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  var grocerykitchen = [
    {"image": "image 41.png", "name": "Vegetables & \nFruits"},
    {"image": "image 42.png", "name": "Atta, Dal & \nRice"},
    {"image": "image 43.png", "name": "Oil, Ghee & \nMasala"},
    {"image": "image 44 (1).png", "name": "Dairy, \nBread & Milk"},
    {"image": "image 45 (1).png", "name": "Biscuits & \nBakery"},
  ];
  var secondgrocery = [
    {"image": "image 21.png", "name": "Dry Fruits & \nCereals"},
    {"image": "image 22.png", "name": "Kitchen & \nAppliances"},
    {"image": "image 23.png", "name": "Tea & \nCoffees"},
    {"image": "image 24.png", "name": "Ice Creams & \nmuch more"},
    {"image": "image 25.png", "name": "Noodles & \nPacket Food"},
  ];
  var snacksanddrinks = [
    {"image": "image 31.png", "name": "Chips & \nNamkeens"},
    {"image": "image 32.png", "name": "Sweets & \nChocalates"},
    {"image": "image 33.png", "name": "Drinks & \nJuices"},
    {"image": "image 34.png", "name": "Sauces & \nSpreads"},
    {"image": "image 35.png", "name": "Beauty & \nCosmetics"},
  ];
  var hosuehold = [
    {"image": "image 36.png"},
    {"image": "image 37.png"},
    {"image": "image 38.png"},
    {"image": "image 39.png"},
    {"image": "image 40.png"},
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
                spacing: 4,
                children: [
                  SizedBox(height: 25),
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
                  ListViewMinimal(elements: grocerykitchen),
                  ListViewMinimal(elements: secondgrocery),
                  SizedBox(height: 10),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 15),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: UiHelper.CustomText(
                        fontFamily: "bold",
                        text: "Snacks & Drinks",
                        fontSize: 19,
                        color: Color.fromARGB(255, 0, 0, 0),
                        fontWeight: FontWeight.bold,
                        textAlign: TextAlign.start,
                      ),
                    ),
                  ),
                  ListViewMinimal(elements: snacksanddrinks),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 15),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: UiHelper.CustomText(
                        fontFamily: "bold",
                        text: "Household Essentials",
                        fontSize: 19,
                        color: Color.fromARGB(255, 0, 0, 0),
                        fontWeight: FontWeight.bold,
                        textAlign: TextAlign.start,
                      ),
                    ),
                  ),
                  ListViewMinimal(elements: hosuehold),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
