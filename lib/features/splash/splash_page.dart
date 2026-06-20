import 'package:auto_route/auto_route.dart';
import 'package:infodesk/core/extensions/size_extension.dart';
import 'package:infodesk/core/router/app_router.dart';
import 'package:flutter/material.dart';
import 'package:infodesk/gen/assets.gen.dart';

@RoutePage()
class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    _goNext();
  }

  Future<void> _goNext() async {
    await Future<void>.delayed(const Duration(seconds: 2));
    if (!mounted) return;
    context.router.replace(const MainRoute());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(Assets.images.appLogo.path, width: 96, height: 96),
            const SizedBox(height: 20),
            Text(
              'Infodesk',
              style: TextStyle(
                fontSize: context.text16 + 4,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 16),
            const SizedBox(
              width: 28,
              height: 28,
              child: CircularProgressIndicator(strokeWidth: 2.5),
            ),
          ],
        ),
      ),
    );
  }
}
