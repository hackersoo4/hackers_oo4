import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:infodesk/core/router/app_router.dart';
import 'package:infodesk/features/biletlar/bilet_test_page.dart';
import 'package:infodesk/features/main/home/widgets/home_grid_item_card.dart';
import 'package:infodesk/gen/assets.gen.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        fit: StackFit.expand,
        children: [
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xffFBF7FF),
                  Color(0xffEEF9FF),
                  Color(0xffF6FFF8),
                ],
              ),
            ),
          ),
          Positioned.fill(child: CustomPaint(painter: _HomeRoutePainter())),
          GridView.builder(
            itemCount: HomeGridObject.items.length,
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 156),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              childAspectRatio: 0.96,
              crossAxisCount: 2,
              crossAxisSpacing: 18,
              mainAxisSpacing: 18,
            ),
            itemBuilder: (context, index) {
              final item = HomeGridObject.items.elementAt(index);
              return HomeGridItemCard(
                item: item,
                onTap: () {
                  switch (index) {
                    case 0:
                      context.router.push(const BiletlarRoute());
                      break;
                    case 1:
                      context.router.push(
                        BiletTestRoute(mode: BiletTestMode.realExam),
                      );
                      break;
                    case 2:
                      context.router.push(
                        BiletTestRoute(mode: BiletTestMode.random10),
                      );
                      break;
                    case 3:
                      context.router.push(const AllQuestionsRoute());
                      break;
                    case 4:
                      context.router.push(
                        BiletTestRoute(mode: BiletTestMode.saved),
                      );
                      break;
                    case 5:
                      context.router.push(
                        BiletTestRoute(mode: BiletTestMode.fastPrep),
                      );
                      break;
                  }
                },
              );
            },
          ),
        ],
      ),
    );
  }
}

class _HomeRoutePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final gridPaint = Paint()
      ..color = const Color(0xff007AFF).withValues(alpha: 0.045)
      ..strokeWidth = 1;

    for (var x = -size.height; x < size.width; x += 56) {
      canvas.drawLine(
        Offset(x, 0),
        Offset(x + size.height, size.height),
        gridPaint,
      );
    }

    final bluePaint = Paint()
      ..color = const Color(0xff007AFF).withValues(alpha: 0.13)
      ..strokeWidth = 2.4
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final tealPaint = Paint()
      ..color = const Color(0xff12B76A).withValues(alpha: 0.10)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final amberPaint = Paint()
      ..color = const Color(0xffF59E0B).withValues(alpha: 0.08)
      ..strokeWidth = 1.8
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final firstPath = Path()
      ..moveTo(-24, size.height * 0.18)
      ..cubicTo(
        size.width * 0.24,
        size.height * 0.07,
        size.width * 0.34,
        size.height * 0.38,
        size.width * 0.62,
        size.height * 0.27,
      )
      ..cubicTo(
        size.width * 0.86,
        size.height * 0.18,
        size.width * 0.76,
        size.height * 0.55,
        size.width + 28,
        size.height * 0.44,
      );

    final secondPath = Path()
      ..moveTo(size.width + 20, size.height * 0.62)
      ..cubicTo(
        size.width * 0.70,
        size.height * 0.72,
        size.width * 0.46,
        size.height * 0.48,
        size.width * 0.22,
        size.height * 0.66,
      )
      ..cubicTo(
        size.width * 0.08,
        size.height * 0.76,
        size.width * 0.18,
        size.height * 0.88,
        -24,
        size.height * 0.82,
      );

    final thirdPath = Path()
      ..moveTo(size.width * 0.12, -18)
      ..cubicTo(
        size.width * 0.04,
        size.height * 0.20,
        size.width * 0.34,
        size.height * 0.28,
        size.width * 0.30,
        size.height * 0.48,
      )
      ..cubicTo(
        size.width * 0.26,
        size.height * 0.70,
        size.width * 0.60,
        size.height * 0.72,
        size.width * 0.52,
        size.height + 18,
      );

    canvas.drawPath(firstPath, bluePaint);
    canvas.drawPath(secondPath, tealPaint);
    canvas.drawPath(thirdPath, amberPaint);

    final nodePaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.74)
      ..style = PaintingStyle.fill;
    final nodeBorderPaint = Paint()
      ..color = const Color(0xff007AFF).withValues(alpha: 0.12)
      ..strokeWidth = 1.2
      ..style = PaintingStyle.stroke;

    for (final point in [
      Offset(size.width * 0.18, size.height * 0.20),
      Offset(size.width * 0.66, size.height * 0.28),
      Offset(size.width * 0.25, size.height * 0.66),
      Offset(size.width * 0.72, size.height * 0.74),
    ]) {
      canvas.drawCircle(point, 4.5, nodePaint);
      canvas.drawCircle(point, 4.5, nodeBorderPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class HomeGridObject {
  final String title;
  final SvgGenImage icon;

  HomeGridObject({required this.title, required this.icon});

  static List<HomeGridObject> items = [
    HomeGridObject(
      title: 'Imtihon biletlari yangi va eski',
      icon: Assets.icons.home1,
    ),
    HomeGridObject(
      title: 'Imtihon - 20 talik (Real)',
      icon: Assets.icons.home2,
    ),
    HomeGridObject(
      title: 'Tasodifiy test savollar - 10 talik',
      icon: Assets.icons.home3,
    ),
    HomeGridObject(title: 'Barcha imtihon savollari', icon: Assets.icons.home4),
    HomeGridObject(title: 'Saqlab olingan savollar', icon: Assets.icons.home5),
    HomeGridObject(
      title: 'Imtihonga tezkor tayyorlov',
      icon: Assets.icons.home6,
    ),
  ];
}
