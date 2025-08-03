import 'package:blinkit/widgets/ui_helper.dart';
import 'package:flutter/widgets.dart';

class ListViewNormal extends StatelessWidget {
  final List<Map<String, dynamic>> elements;

  const ListViewNormal({super.key, required this.elements});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 15),
      child: SizedBox(
        height: 300,
        child: ListView.builder(
          itemCount: elements.length,
          scrollDirection: Axis.horizontal,
          itemBuilder: (context, index) {
            return Container(
              width: 128,
              padding: EdgeInsets.only(top: 12, bottom: 12, right: 12),
              child: Column(
                spacing: 10,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.asset(
                      "assets/images/${elements[index]["image"]}",
                      height: 138,
                      fit: BoxFit.cover,
                    ),
                  ),
                  UiHelper.CustomText(
                    text: elements[index]["name"],
                    fontSize: 12,
                    color: Color.fromARGB(255, 0, 0, 0),
                    fontWeight: FontWeight.normal,
                  ),
                  Row(
                    spacing: 5,
                    children: [
                      Image.asset("assets/images/timer 4.png", scale: 0.7),
                      UiHelper.CustomText(
                        text: elements[index]["time"],
                        fontSize: 15,
                        color: Color.fromARGB(255, 0, 0, 0),
                        fontWeight: FontWeight.bold,
                      ),
                    ],
                  ),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: UiHelper.CustomText(
                      text: '₹ ${elements[index]["price"]}',
                      fontSize: 20,
                      color: Color.fromARGB(255, 0, 0, 0),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
