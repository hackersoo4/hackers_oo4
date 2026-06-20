import 'dart:ui';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:infodesk/core/router/app_router.dart';
import 'package:infodesk/core/theme/app_textstyle/app_text_style.dart';
import 'package:infodesk/core/theme/theme_extension.dart';
import 'package:infodesk/core/widgets/premium_glass_app_bar.dart';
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
      extendBody: true,
      appBar: PremiumGlassAppBar(
        title: _selectedIndex == 0
            ? 'Asosiy'
            : _selectedIndex == 1
            ? 'Qoidalar'
            : 'Testlar',
        actions: [
          PremiumGlassIconButton(
            onPressed: _openSettings,
            icon: Assets.icons.settings.svg(color: const Color(0xff16181D)),
          ),
        ],
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: [HomePage(), TheRulesPage(), TestlarPage()],
      ),
      bottomNavigationBar: _BlurBottomNavigationBar(
        child: BottomNavigationBar(
          elevation: 0,
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.transparent,
          selectedItemColor: context.colors.primary,
          unselectedItemColor: context.colors.inactive,
          currentIndex: _selectedIndex,
          onTap: (index) => setState(() => _selectedIndex = index),
          selectedLabelStyle: AppTextStyle.semibold14(),
          unselectedLabelStyle: AppTextStyle.regular14(),
          items: [
            _buildNavItem(index: 0, icon: Assets.icons.home, label: 'Asosiy'),
            _buildNavItem(
              index: 1,
              icon: Assets.icons.thrRules,
              label: 'Qoidalar',
            ),
            _buildNavItem(index: 2, icon: Assets.icons.tests, label: 'Testlar'),
          ],
        ),
      ),
      floatingActionButton: _BlurFloatingActionButton(
        onPressed: () {
          context.router.push(const BiletlarRoute());
        },
        child: const Icon(Icons.help_outline),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }

  void _openSettings() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Sozlamalar bo‘limi keyin qo‘shiladi')),
    );
  }

  BottomNavigationBarItem _buildNavItem({
    required int index,
    required SvgGenImage icon,
    required String label,
  }) {
    final isSelected = _selectedIndex == index;
    return BottomNavigationBarItem(
      icon: icon.svg(
        color: isSelected ? context.colors.primary : context.colors.inactive,
      ),
      label: label,
    );
  }
}

class _BlurBottomNavigationBar extends StatelessWidget {
  const _BlurBottomNavigationBar({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      minimum: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(30),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
          child: Container(
            height: 76,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.white.withValues(alpha: 0.66),
                  const Color(0xffF3FAFF).withValues(alpha: 0.42),
                  const Color(0xffF9F5FF).withValues(alpha: 0.50),
                ],
              ),
              borderRadius: BorderRadius.circular(30),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.68),
                width: 1.2,
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xff2563EB).withValues(alpha: 0.10),
                  blurRadius: 30,
                  offset: const Offset(0, 16),
                ),
                BoxShadow(
                  color: Colors.white.withValues(alpha: 0.46),
                  blurRadius: 1,
                  offset: const Offset(0, 1),
                ),
              ],
            ),
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
            child: child,
          ),
        ),
      ),
    );
  }
}

class _BlurFloatingActionButton extends StatelessWidget {
  const _BlurFloatingActionButton({
    required this.onPressed,
    required this.child,
  });

  final VoidCallback onPressed;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 2, bottom: 8),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onPressed,
              child: Ink(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Colors.white.withValues(alpha: 0.58),
                      const Color(0xffD8CCFF).withValues(alpha: 0.68),
                      const Color(0xffBEE3FF).withValues(alpha: 0.36),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.72),
                    width: 1.2,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xff6D5DD3).withValues(alpha: 0.18),
                      blurRadius: 28,
                      offset: const Offset(0, 14),
                    ),
                  ],
                ),
                child: IconTheme(
                  data: const IconThemeData(color: Color(0xff55428A), size: 28),
                  child: Center(child: child),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
