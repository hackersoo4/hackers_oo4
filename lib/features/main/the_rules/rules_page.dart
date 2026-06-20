import 'package:flutter/material.dart';
import 'package:infodesk/core/theme/app_textstyle/app_text_style.dart';
import 'package:infodesk/core/theme/theme_extension.dart';

class TheRulesPage extends StatelessWidget {
  const TheRulesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4.0),
        child: Column(
          children: List.generate(4, (index) {
            return Card(
              color: context.colors.white,
              child: ListTile(
                contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 0),

                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                title: Text('Yo’l harakati qoidalari (fayl)', style: AppTextStyle.semibold16()),
                trailing: Icon(
                  Icons.arrow_forward_ios_rounded,
                  color: context.colors.inactive,
                  size: 16,
                ),
                onTap: () {},
              ),
            );
          }),
        ),
      ),
    );
  }
}
