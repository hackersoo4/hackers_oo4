import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:infodesk/app/app.dart';
import 'package:infodesk/core/services/app_share_servicies.dart';
import 'package:infodesk/core/services/launch_social_or_phone.dart';
import 'package:infodesk/core/theme/app_textstyle/app_text_style.dart';
import 'package:infodesk/core/theme/theme_extension.dart';
import 'package:infodesk/core/widgets/figma_page_shell.dart';
import 'package:infodesk/features/main/settings/data.dart';
import 'package:infodesk/features/main/settings/widgets/settings_card_group.dart';
import 'package:url_launcher/url_launcher.dart';

@RoutePage()
class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  static const _supportCardNumber = '9860190101619178';
  static const _telegramUsername = 'n1crm_bot';
  static const _appShareText =
      'Avtotest ilovasini sinab ko‘ring: 122 ta bilet va 1220 ta savol bilan imtihonga tayyorlaning.';
  static final _playMarketUri = Uri.parse(
    'https://play.google.com/store/apps/details?id=com.example.infodesk',
  );

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final allItems = SettingsObject.items;

    // Group 1: Oylik obuna tariflari
    final group1 = allItems.isNotEmpty ? [allItems[0]] : <SettingsObject>[];

    // Group 2: Dastur ko'rinishi, Asosiy til, Yozuvlar o'lchami, Dasturni yangilash
    final group2 = allItems.length >= 5
        ? allItems.sublist(1, 5)
        : <SettingsObject>[];

    // Group 3: Loyihani qo'llab-quvvatlang, Biz bilan aloqa, Dasturni baholang, Dasturni ulashing, Telegram kanalga qo'shiling
    // Filtering duplicates to match the screenshot exactly (which only has one "Dasturni ulashing")
    final group3Raw = allItems.length > 5
        ? allItems.sublist(5)
        : <SettingsObject>[];
    final group3 = <SettingsObject>[];
    for (final item in group3Raw) {
      if (!group3.any((element) => element.title == item.title)) {
        group3.add(item);
      }
    }

    return FigmaPageShell(
      title: 'Sozlamalar',
      leading: IconButton(
        onPressed: () => Navigator.of(context).maybePop(),
        icon: const Icon(Icons.arrow_back_ios_new),
        color: const Color(0xff242426),
        iconSize: 24,
        padding: EdgeInsets.zero,
        constraints: const BoxConstraints.tightFor(
          width: 44,
          height: 44,
        ),
      ),
      actions: [
        IconButton(
          onPressed: () {
            AppShareService.shareText(
              context: context,
              text: _appShareText,
              subject: 'Avtotest',
              title: 'Avtotest',
            );
          },
          icon: const Icon(Icons.share_outlined),
          color: const Color(0xff242426),
          iconSize: 30,
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints.tightFor(
            width: 44,
            height: 44,
          ),
        ),
      ],
      child: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 120),
        child: Column(
          children: [
            const SizedBox(height: 24),
            if (group1.isNotEmpty)
              SettingsCardGroup(
                items: group1,
                onTap: (item) => _handleOnTap(context, item),
              ),
            if (group2.isNotEmpty)
              SettingsCardGroup(
                items: group2,
                onTap: (item) => _handleOnTap(context, item),
              ),
            if (group3.isNotEmpty)
              SettingsCardGroup(
                items: group3,
                onTap: (item) => _handleOnTap(context, item),
              ),
          ],
        ),
      ),
    );
  }

  Future<void> _handleOnTap(BuildContext context, SettingsObject item) async {
    switch (item.title) {
      case 'Oylik obuna tariflari':
        _showSubscriptionSheet(context);
        return;
      case 'Dastur ko`rinishi':
        _showThemeSheet(context);
        return;
      case 'Asosiy til':
        _showLanguageSheet(context);
        return;
      case 'Yozuvlar o`lchami':
        _showInfoSnack(context, 'Yozuv o‘lchami keyingi versiyada sozlanadi');
        return;
      case 'Dasturni yangilash':
        _showInfoSnack(context, 'Sizda so‘nggi versiya o‘rnatilgan');
        return;
      case 'Loyihani qo`llab-quvvatlang':
        _showSupportSheet(context);
        return;
      case 'Biz bilan aloqa':
      case 'Telegram kanalga qo`shiling':
        await _openTelegram(context);
        return;
      case 'Dasturni baholang':
        await _rateApp(context);
        return;
      case 'Dasturni ulashing':
        await AppShareService.shareText(
          context: context,
          text: _appShareText,
          subject: 'Avtotest',
          title: 'Avtotest',
        );
        return;
      default:
        _showInfoSnack(context, '${item.title} bosildi');
    }
  }

  void _showSubscriptionSheet(BuildContext context) {
    _showAppBottomSheet(
      context,
      title: 'Obuna tariflari',
      icon: Icons.workspace_premium_rounded,
      children: [
        const _PlanTile(
          title: 'Bepul sinov',
          subtitle: 'Birinchi 5 kun barcha imkoniyatlardan foydalanish mumkin.',
          value: '5 kun',
          color: Color(0xff12B76A),
        ),
        const SizedBox(height: 10),
        const _PlanTile(
          title: 'Oylik obuna',
          subtitle: 'Sinov muddati tugagandan keyin to‘liq foydalanish uchun.',
          value: '\$3 / oy',
          color: Color(0xff2563EB),
        ),
        const SizedBox(height: 14),
        Text(
          'To‘lovni avtomatik qabul qilish uchun keyinroq Click/Payme yoki App Store/Play Billing ulash kerak bo‘ladi.',
          style: AppTextStyle.regular14(
            color: const Color(0xff667085),
            size: 13,
          ).copyWith(height: 1.35),
        ),
      ],
    );
  }

  void _showThemeSheet(BuildContext context) {
    final currentMode = AppThemeController.notifier.value;
    _showAppBottomSheet(
      context,
      title: 'Dastur ko‘rinishi',
      icon: Icons.dark_mode_rounded,
      children: [
        _OptionTile(
          title: 'Yorug‘ rejim',
          subtitle: 'Kunduzgi ko‘rinish',
          icon: Icons.light_mode_rounded,
          selected: currentMode == ThemeMode.light,
          onTap: () {
            AppThemeController.setThemeMode(ThemeMode.light);
            Navigator.pop(context);
            _showInfoSnack(context, 'Yorug‘ rejim yoqildi');
          },
        ),
        _OptionTile(
          title: 'Tungi rejim',
          subtitle: 'Ko‘zga yumshoq qorong‘i ko‘rinish',
          icon: Icons.nightlight_round,
          selected: currentMode == ThemeMode.dark,
          onTap: () {
            AppThemeController.setThemeMode(ThemeMode.dark);
            Navigator.pop(context);
            _showInfoSnack(context, 'Tungi rejim yoqildi');
          },
        ),
      ],
    );
  }

  void _showLanguageSheet(BuildContext context) {
    _showAppBottomSheet(
      context,
      title: 'Asosiy til',
      icon: Icons.language_rounded,
      children: [
        _OptionTile(
          title: 'O‘zbekcha',
          subtitle: 'Mavjud til',
          icon: Icons.check_circle_rounded,
          selected: true,
          onTap: () {
            context.setLocale(const Locale('uz', 'UZ'));
            Navigator.pop(context);
            _showInfoSnack(context, 'Til O‘zbekcha qilib tanlandi');
          },
        ),
        const _DisabledOptionTile(title: 'Русский', subtitle: 'Tez orada'),
        const _DisabledOptionTile(title: 'English', subtitle: 'Coming soon'),
      ],
    );
  }

  void _showSupportSheet(BuildContext context) {
    _showAppBottomSheet(
      context,
      title: 'Loyihani qo‘llab-quvvatlash',
      icon: Icons.favorite_rounded,
      children: [
        Text(
          'Loyihani rivojlantirish uchun quyidagi karta raqamiga pul o‘tkazishingiz mumkin.',
          style: AppTextStyle.regular14(
            color: const Color(0xff475467),
          ).copyWith(height: 1.35),
        ),
        const SizedBox(height: 14),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: const Color(0xffF8FAFC),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: const Color(0xffE4E7EC)),
          ),
          child: Row(
            children: [
              const Icon(Icons.credit_card_rounded, color: Color(0xff2563EB)),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  _formatCardNumber(_supportCardNumber),
                  style: AppTextStyle.semibold18(
                    color: const Color(0xff111827),
                  ),
                ),
              ),
              TextButton(
                onPressed: () async {
                  await Clipboard.setData(
                    const ClipboardData(text: _supportCardNumber),
                  );
                  if (context.mounted) {
                    Navigator.pop(context);
                    _showInfoSnack(context, 'Karta raqami nusxalandi');
                  }
                },
                child: const Text('Copy'),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Future<void> _openTelegram(BuildContext context) async {
    try {
      await launchSocialOrPhone('telegram:$_telegramUsername');
    } catch (_) {
      if (context.mounted) {
        _showInfoSnack(context, 'Telegram ochilmadi');
      }
    }
  }

  Future<void> _rateApp(BuildContext context) async {
    final opened = await launchUrl(
      _playMarketUri,
      mode: LaunchMode.externalApplication,
    );
    if (!opened && context.mounted) {
      _showInfoSnack(context, 'Baholash sahifasi ochilmadi');
    }
  }

  void _showAppBottomSheet(
    BuildContext context, {
    required String title,
    required IconData icon,
    required List<Widget> children,
  }) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      backgroundColor: context.isDarkMode
          ? const Color(0xff111827)
          : Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) {
        final isDark = sheetContext.isDarkMode;
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(18, 4, 18, 22),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: const Color(0xffE8F2FF),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(icon, color: const Color(0xff2563EB)),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        title,
                        style: AppTextStyle.semibold18(
                          color: isDark
                              ? Colors.white
                              : const Color(0xff111827),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                ...children,
              ],
            ),
          ),
        );
      },
    );
  }

  String _formatCardNumber(String value) {
    return value
        .replaceAllMapped(RegExp(r'.{1,4}'), (match) => '${match.group(0)} ')
        .trim();
  }

  void _showInfoSnack(BuildContext context, String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }
}

class _PlanTile extends StatelessWidget {
  const _PlanTile({
    required this.title,
    required this.subtitle,
    required this.value,
    required this.color,
  });

  final String title;
  final String subtitle;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withValues(alpha: 0.18)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTextStyle.semibold16(color: color)),
                const SizedBox(height: 5),
                Text(
                  subtitle,
                  style: AppTextStyle.regular14(
                    color: const Color(0xff667085),
                    size: 13,
                  ).copyWith(height: 1.3),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Text(value, style: AppTextStyle.bold18(color: color)),
        ],
      ),
    );
  }
}

class _OptionTile extends StatelessWidget {
  const _OptionTile({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: const Color(0xff2563EB)),
      title: Text(title, style: AppTextStyle.semibold14()),
      subtitle: Text(subtitle, style: AppTextStyle.regular12()),
      trailing: selected
          ? const Icon(Icons.check_circle_rounded, color: Color(0xff12B76A))
          : null,
      onTap: onTap,
    );
  }
}

class _DisabledOptionTile extends StatelessWidget {
  const _DisabledOptionTile({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      enabled: false,
      contentPadding: EdgeInsets.zero,
      leading: const Icon(Icons.translate_rounded),
      title: Text(title, style: AppTextStyle.semibold14()),
      subtitle: Text(subtitle, style: AppTextStyle.regular12()),
    );
  }
}
