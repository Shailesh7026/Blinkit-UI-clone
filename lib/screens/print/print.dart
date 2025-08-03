import 'package:blinkit/widgets/sticky_navbar.dart';
import 'package:blinkit/widgets/ui_helper.dart';
import 'package:flutter/material.dart';

class PrintScreen extends StatefulWidget {
  const PrintScreen({super.key});

  @override
  State<PrintScreen> createState() => _PrintScreenState();
}

class _PrintScreenState extends State<PrintScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(247, 236, 202, 1),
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

              onSearchChanged: (value) {
                print("Searching for: $value");
              },
            ),
            SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Padding(
                    padding: EdgeInsets.only(
                      top: 50,
                      left: 20,
                      right: 20,
                      bottom: 50,
                    ),
                    child: Column(
                      children: [
                        UiHelper.CustomText(
                          fontFamily: "bold",
                          text: "Print Store",
                          fontSize: 39,
                          color: Color.fromARGB(255, 0, 0, 0),
                          fontWeight: FontWeight.bold,
                          textAlign: TextAlign.center,
                        ),
                        UiHelper.CustomText(
                          fontFamily: "regular",
                          text: "Blinkit ensures secure prints at every stage",
                          fontSize: 15,
                          color: Colors.blueGrey,
                          fontWeight: FontWeight.bold,
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),

                  Container(
                    padding: EdgeInsets.all(15),
                    margin: EdgeInsetsGeometry.symmetric(horizontal: 10),
                    decoration: BoxDecoration(color: Colors.white),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              UiHelper.CustomText(
                                fontFamily: "bold",
                                text: "Documents",
                                fontSize: 20,
                                color: Color.fromARGB(255, 0, 0, 0),
                                fontWeight: FontWeight.bold,
                                textAlign: TextAlign.start,
                              ),
                              SizedBox(height: 10),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Image.asset(
                                        "assets/images/star.png",
                                        width: 20,
                                        height: 20,
                                      ),
                                      const SizedBox(width: 8),
                                      Expanded(
                                        child: UiHelper.CustomText(
                                          text: "Price starting at rs 3/page",
                                          fontSize: 16,
                                          color: Color.fromARGB(255, 0, 0, 0),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 6),
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Image.asset(
                                        "assets/images/star.png",
                                        width: 20,
                                        height: 20,
                                      ),
                                      const SizedBox(width: 8),
                                      Expanded(
                                        child: UiHelper.CustomText(
                                          text: "Paper quality: 70 GSM",
                                          fontSize: 16,
                                          color: Color.fromARGB(255, 0, 0, 0),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 6),
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Image.asset(
                                        "assets/images/star.png",
                                        width: 20,
                                        height: 20,
                                      ),
                                      const SizedBox(width: 8),
                                      Expanded(
                                        child: UiHelper.CustomText(
                                          text: "Single side prints",
                                          fontSize: 16,
                                          color: Color.fromARGB(255, 0, 0, 0),
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 20),
                                  ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.green,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(5),
                                      ),
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 20,
                                        vertical: 10,
                                      ),
                                    ),
                                    onPressed: () {},
                                    child: UiHelper.CustomText(
                                      text: "Upload Files",
                                      fontSize: 19,
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        Image.asset(
                          "assets/images/document.png",
                          width: 100,
                          height: 180,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
