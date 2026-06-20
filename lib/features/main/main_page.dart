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
import 'package:liquid_glass_renderer/liquid_glass_renderer.dart';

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
      child: SizedBox(
        height: 76,
        child: LiquidGlass.withOwnLayer(
          shape: const LiquidRoundedRectangle(
            borderRadius: 30,
            side: BorderSide(
              color: Colors.white24,
              width: 1.2,
            ),
          ),
          settings: LiquidGlassSettings(
            thickness: 20,
            blur: 24,
            glassColor: Colors.white.withValues(alpha: 0.15),
            lightIntensity: 0.6,
            refractiveIndex: 1.15,
            chromaticAberration: 0.015,
          ),
          child: Padding(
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
      child: SizedBox(
        width: 60,
        height: 60,
        child: LiquidGlass.withOwnLayer(
          shape: const LiquidRoundedRectangle(
            borderRadius: 24,
            side: BorderSide(
              color: Colors.white24,
              width: 1.2,
            ),
          ),
          settings: LiquidGlassSettings(
            thickness: 20,
            blur: 24,
            glassColor: Colors.white.withValues(alpha: 0.15),
            lightIntensity: 0.6,
            refractiveIndex: 1.15,
            chromaticAberration: 0.015,
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onPressed,
              borderRadius: BorderRadius.circular(24),
              child: IconTheme(
                data: const IconThemeData(color: Color(0xff55428A), size: 28),
                child: Center(child: child),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

