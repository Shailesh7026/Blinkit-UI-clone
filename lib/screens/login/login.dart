import 'package:blinkit/screens/bottomnavigation/bottom_navigation.dart';
import 'package:blinkit/widgets/ui_helper.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0XFFFFFFFF),
      body: Center(
        child: Column(
          spacing: 18,
          children: [
            UiHelper.CustomImage(img: "Blinkit Onboarding Screen.png"),
            UiHelper.CustomImage(img: "image 10.png"),
            UiHelper.CustomText(
              fontFamily: "bold",
              text: "India's last minute mpp",
              fontSize: 20,
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
            Card(
              color: Color(0XFFFFFFFF),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              elevation: 4,
              child: Container(
                width: MediaQuery.of(context).size.width * 0.9,
                height: 200,
                margin: EdgeInsetsGeometry.all(15),
                decoration: BoxDecoration(
                  color: Color(0XFFFFFFFF),
                  shape: BoxShape.rectangle,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    UiHelper.CustomText(
                      text: "Shailesh",
                      fontSize: 15,
                      color: Colors.black,
                      fontWeight: FontWeight.normal,
                    ),
                    UiHelper.CustomText(
                      fontFamily: "bold",
                      text: "97374 XXXXX",
                      fontSize: 14,
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                    SizedBox(height: 15),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => BottomNavigationScreen(),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        minimumSize: Size(double.infinity, 50),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        backgroundColor: Color(0xFFE23744),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        spacing: 6,
                        children: [
                          UiHelper.CustomText(
                            fontFamily: "bold",
                            text: "Login with",
                            fontSize: 15,
                            color: Color(0XFFFFFFFF),
                            fontWeight: FontWeight.bold,
                          ),
                          UiHelper.CustomImage(img: "image 9.png"),
                        ],
                      ),
                    ),
                    UiHelper.CustomText(
                      text:
                          "Access your saved addresses from Zomato automatically!",
                      fontSize: 12,
                      color: Colors.black,
                    ),
                    SizedBox(height: 15),
                    UiHelper.CustomText(
                      text: "or login with phone number ??",
                      fontSize: 14,
                      color: Color(0xFF269237),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
