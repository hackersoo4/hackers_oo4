import 'package:infodesk/core/theme/app_textstyle/app_text_style.dart';
import 'package:infodesk/core/widgets/network_image_chache.dart';
import 'package:infodesk/core/widgets/responsive_section.dart';
import 'package:flutter/material.dart';

class Section1 extends ResponsiveSection {
  const Section1({super.key});

  @override
  Widget buildMobile(BuildContext context) {
    return GridView.builder(
      itemCount: 2,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 1, //
        // crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 16 / 9,
      ),
      itemBuilder: (context, index) {
        return Container(
          color: Colors.white,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 2,
                child: NetworkImageCache(
                  imgUrl: "https://www.shutterstock.com/image-photo/test-word-made-wood-background-260nw-1779376307.jpg",
                  //
                ),
              ), //
              Expanded(
                flex: 1,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Test title", style: AppTextStyle.extrabold16()), //
                      Text("Test Description", style: AppTextStyle.light14()), //
                    ],
                  ),
                ),
              ),
            ],
          ), //
        ); //
      },
    );
  }

  @override
  Widget buildTablet(BuildContext context) {
    return GridView.builder(
      itemCount: 3,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, //
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 16 / 9,
      ),
      itemBuilder: (context, index) {
        return Container(
          color: Colors.white,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 2,
                child: NetworkImageCache(
                  imgUrl: "https://www.shutterstock.com/image-photo/test-word-made-wood-background-260nw-1779376307.jpg",
                  //
                ),
              ), //
              Expanded(
                flex: 1,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Test title", style: AppTextStyle.extrabold16()), //
                      Text("Test Description", style: AppTextStyle.light14()), //
                    ],
                  ),
                ),
              ),
            ],
          ), //
        ); //
      },
    );
  }
}
