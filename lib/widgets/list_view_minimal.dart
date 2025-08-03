import 'package:blinkit/widgets/ui_helper.dart';
import 'package:flutter/widgets.dart';

class ListViewMinimal extends StatelessWidget {
  final List<Map<String, dynamic>> elements;

  const ListViewMinimal({super.key, required this.elements});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 15),
      child: SizedBox(
        height: 169,
        child: ListView.builder(
          itemCount: elements.length,
          scrollDirection: Axis.horizontal,
          itemBuilder: (context, index) {
            return Container(
              padding: EdgeInsets.only(top: 12, bottom: 12, right: 12),
              child: Column(
                spacing: 10,
                children: [
                  Container(
                    width: 95,
                    height: 95,
                    decoration: BoxDecoration(
                      color: Color(0xFFD9EBEB),
                      borderRadius: BorderRadius.circular(10),
                    ),

                    child: Padding(
                      padding: EdgeInsets.all(10),
                      child: UiHelper.CustomImage(
                        img: elements[index]["image"],
                      ),
                    ),
                  ),
                  if (elements[index]["name"] != null)
                    UiHelper.CustomText(
                      text: elements[index]["name"],
                      fontSize: 14,
                      color: Color.fromARGB(255, 0, 0, 0),
                      fontWeight: FontWeight.bold,
                      textAlign: TextAlign.center,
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
