import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:infodesk/core/theme/app_textstyle/app_text_style.dart';
import 'package:infodesk/features/main/home/home_page.dart';
import 'package:infodesk/features/main/test/tests_page.dart';
import 'package:infodesk/features/main/the_rules/rules_page.dart';
import 'package:infodesk/gen/assets.gen.dart';

@RoutePage()
class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF4F4F8),
      extendBody: true,
      body: IndexedStack(
        index: _selectedIndex,
        children: const [HomePage(), TheRulesPage(), TestlarPage()],
      ),
      bottomNavigationBar: _FigmaBottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
      ),
    );
  }
}

class _FigmaBottomNavigationBar extends StatelessWidget {
  const _FigmaBottomNavigationBar({
    required this.currentIndex,
    required this.onTap,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Color(0xffDADADF), width: 0.5)),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 86,
          child: Row(
            children: [
              _FigmaNavItem(
                label: 'Asosiy',
                icon: Assets.icons.home,
                selected: currentIndex == 0,
                onTap: () => onTap(0),
              ),
              _FigmaNavItem(
                label: 'Qoidalar',
                icon: Assets.icons.thrRules,
                selected: currentIndex == 1,
                onTap: () => onTap(1),
              ),
              _FigmaNavItem(
                label: 'Testlar',
                icon: Assets.icons.tests,
                selected: currentIndex == 2,
                onTap: () => onTap(2),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FigmaNavItem extends StatelessWidget {
  const _FigmaNavItem({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final SvgGenImage icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? const Color(0xff007AFF) : const Color(0xff7A7A7A);

    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.only(top: 11),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(width: 32, height: 32, child: icon.svg(color: color)),
              const SizedBox(height: 7),
              Text(
                label,
                style: AppTextStyle.regular16(
                  color: color,
                  size: 16,
                  weight: selected ? FontWeight.w500 : FontWeight.w400,
                ).copyWith(height: 1),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
