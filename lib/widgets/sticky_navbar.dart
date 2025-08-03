import 'package:flutter/material.dart';
import 'package:blinkit/widgets/ui_helper.dart';

class StickyNavbar extends StatelessWidget {
  final String title;
  final String subTitle;
  final String address;
  final Color textColor;
  final String profileImage;
  final ValueChanged<String>? onSearchChanged;
  final Gradient? expandedBackgroundGradient;
  final Image? expandedBackgroundDecorationImage;
  final Color collapsedNavbarBackgroundColor;
  final Color expandedNavbarBackgroundColor;

  const StickyNavbar({
    super.key,
    required this.title,
    required this.subTitle,
    required this.address,
    required this.profileImage,
    required this.collapsedNavbarBackgroundColor,
    required this.expandedNavbarBackgroundColor,
    this.textColor = Colors.black,
    this.expandedBackgroundDecorationImage,
    this.expandedBackgroundGradient,
    this.onSearchChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      automaticallyImplyLeading: false,
      expandedHeight: 170,
      pinned: true,
      backgroundColor: collapsedNavbarBackgroundColor,
      elevation: 0,
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          fit: StackFit.expand,
          children: [
            if (expandedBackgroundDecorationImage != null)
              expandedBackgroundDecorationImage!,
            Container(
              decoration: BoxDecoration(
                gradient: expandedBackgroundGradient,
                color: expandedBackgroundGradient == null
                    ? expandedNavbarBackgroundColor
                    : null,
              ),
            ),

            // Your content
            Container(
              padding: const EdgeInsets.all(15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          UiHelper.CustomText(
                            text: title,
                            fontSize: 14,
                            fontFamily: "bold",
                            fontWeight: FontWeight.bold,
                            color: textColor,
                          ),
                          UiHelper.CustomText(
                            text: subTitle,
                            fontSize: 24,
                            fontFamily: "bold",
                            fontWeight: FontWeight.bold,
                            color: textColor,
                          ),
                          Text(
                            address,
                            style: TextStyle(fontSize: 15, color: textColor),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                      CircleAvatar(
                        backgroundColor: Colors.white,
                        radius: 25,
                        child: profileImage.isNotEmpty
                            ? UiHelper.CustomImage(img: profileImage)
                            : Icon(Icons.person, color: Colors.grey),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                ],
              ),
            ),
          ],
        ),
      ),

      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(20),
        child: Padding(
          padding: EdgeInsets.all(10),
          child: TextFormField(
            onChanged: onSearchChanged,
            decoration: InputDecoration(
              hintText: "Search for products",
              prefixIcon: Transform.scale(
                scale: 1.3,
                child: UiHelper.CustomImage(img: "search.png"),
              ),
              suffixIcon: Transform.scale(
                scale: 1.3,
                child: UiHelper.CustomImage(img: "mic 1.png"),
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              fillColor: Colors.white,
              filled: true,
              isDense: true,
            ),
          ),
        ),
      ),
    );
  }
}
