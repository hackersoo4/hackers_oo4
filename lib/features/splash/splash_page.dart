import 'package:auto_route/auto_route.dart';
import 'package:infodesk/core/extensions/size_extension.dart';
import 'package:infodesk/core/router/app_router.dart';
import 'package:infodesk/core/widgets/custom_button.dart';
import 'package:flutter/material.dart';

@RoutePage()
class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Text(
                "Welcome My App",
                style: TextStyle(fontSize: context.text16), //
              ),
              CustomButton(
                label: "Keyingi page",
                onPressed: () => context.router.push(AllComponentsRoute(id: '42')),
              ),
            ],
          ), //
        ),
      ),
    );
  }
}
