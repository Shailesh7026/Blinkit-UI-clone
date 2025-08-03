import 'package:blinkit/widgets/ui_helper.dart';
import 'package:flutter/widgets.dart';

class ListViewClassic extends StatelessWidget {
  final List<Map<String, dynamic>> elements;

  const ListViewClassic({super.key, required this.elements});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 15),
      child: SizedBox(
        height: 180,
        child: ListView.builder(
          itemCount: elements.length,
          scrollDirection: Axis.horizontal,
          itemBuilder: (context, index) {
            return Container(
              width: 140,
              padding: EdgeInsets.only(top: 12, bottom: 12, right: 12),
              child: Column(
                children: [
                  Container(
                    width: 128,
                    height: 140,
                    padding: EdgeInsetsGeometry.all(5),
                    decoration: BoxDecoration(
                      color: Color.fromARGB(255, 253, 237, 232),
                      borderRadius: BorderRadius.circular(10),
                    ),

                    child: Padding(
                      padding: EdgeInsets.all(10),
                      child: Column(
                        spacing: 10,
                        children: [
                          UiHelper.CustomText(
                            text: elements[index]["name"],
                            fontSize: 14,
                            fontFamily: "bold",
                            fontWeight: FontWeight.bold,
                            color: Color.fromARGB(255, 0, 0, 0),
                            textAlign: TextAlign.center,
                          ),
                          Image.asset(
                            "assets/images/${elements[index]["image"]}",
                            height: 60,
                            fit: BoxFit.cover,
                          ),
                        ],
                      ),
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
