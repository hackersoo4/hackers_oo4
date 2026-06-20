import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:infodesk/core/router/app_router.dart';
import 'package:infodesk/core/theme/app_textstyle/app_text_style.dart';
import 'package:infodesk/core/theme/theme_extension.dart';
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
      appBar: AppBar(
        title: Text(
          _selectedIndex == 0
              ? 'Asosiy'
              : _selectedIndex == 1
              ? 'Qoidalar'
              : 'Testlar',
          style: AppTextStyle.semibold20(),
        ),
        centerTitle: true,
        actions: [IconButton(onPressed: _openSettings, icon: Assets.icons.settings.svg())],
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: [HomePage(), TheRulesPage(), TestlarPage()],
      ),
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: context.colors.primary,
        unselectedItemColor: context.colors.inactive,
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        selectedLabelStyle: AppTextStyle.semibold14(),
        unselectedLabelStyle: AppTextStyle.regular14(),
        items: [
          _buildNavItem(index: 0, icon: Assets.icons.home, label: 'Asosiy'),
          _buildNavItem(index: 1, icon: Assets.icons.thrRules, label: 'Qoidalar'),
          _buildNavItem(index: 2, icon: Assets.icons.tests, label: 'Testlar'),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.router.push(const BiletlarRoute());
        },
        child: const Icon(Icons.help_outline),
      ),
    );
  }

  void _openSettings() {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Sozlamalar bo‘limi keyin qo‘shiladi')));
  }

  BottomNavigationBarItem _buildNavItem({
    required int index,
    required SvgGenImage icon,
    required String label,
  }) {
    final isSelected = _selectedIndex == index;
    return BottomNavigationBarItem(
      icon: icon.svg(color: isSelected ? context.colors.primary : context.colors.inactive),
      label: label,
    );
  }
}
