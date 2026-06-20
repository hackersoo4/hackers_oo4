import 'dart:convert';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:infodesk/core/router/app_router.dart';
import 'package:infodesk/core/theme/app_textstyle/app_text_style.dart';
import 'package:infodesk/core/theme/theme_extension.dart';
import 'package:infodesk/core/widgets/premium_glass_app_bar.dart';

enum TicketStatus { passed, failed, notStarted }

class TicketModel {
  final int id;
  final TicketStatus status;
  final bool isNew;

  TicketModel({required this.id, required this.status, this.isNew = false});
}

@RoutePage()
class BiletlarPage extends StatefulWidget {
  const BiletlarPage({super.key});

  @override
  State<BiletlarPage> createState() => _BiletlarPageState();
}

class _BiletlarPageState extends State<BiletlarPage> {
  late final Future<List<TicketModel>> _ticketsFuture = _loadTickets();

  Future<List<TicketModel>> _loadTickets() async {
    final jsonText = await rootBundle.loadString('assets/data/biletlar.json');
    final Map<String, dynamic> decoded =
        jsonDecode(jsonText) as Map<String, dynamic>;
    final Map<String, dynamic> biletlar =
        decoded['biletlar'] as Map<String, dynamic>;
    final keys = biletlar.keys.toList()
      ..sort((a, b) => int.parse(a).compareTo(int.parse(b)));

    final List<TicketModel> list = [];
    for (final key in keys) {
      final id = int.parse(key);
      final isNew = id >= 112;
      TicketStatus status = TicketStatus.notStarted;

      if (id == 1 || id == 2 || id == 3 || id == 112 || id == 113) {
        status = TicketStatus.passed;
      } else if (id == 4 || id == 12 || id == 114) {
        status = TicketStatus.failed;
      }

      list.add(TicketModel(id: id, status: status, isNew: isNew));
    }

    return list;
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;

    return Scaffold(
      backgroundColor: isDark ? Colors.black : const Color(0xffF2F4F7),
      appBar: PremiumGlassAppBar(
        title: 'Biletlar',
        leading: PremiumGlassIconButton(
          symbol: 'chevron.left',
          onPressed: () => context.router.maybePop(),
          icon: Icon(
            Icons.arrow_back_ios_new,
            color: isDark ? Colors.white : Colors.black,
            size: 20,
          ),
        ),
        actions: [
          PremiumGlassIconButton(
            symbol: 'gearshape',
            onPressed: () {
              // Open settings or show dialog
            },
            icon: Icon(
              Icons.settings_outlined,
              color: isDark ? Colors.white : Colors.black,
            ),
          ),
        ],
      ),
      body: FutureBuilder<List<TicketModel>>(
        future: _ticketsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('Biletlar topilmadi'));
          }

          final tickets = snapshot.data!;

          return GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.9,
            ),
            itemCount: tickets.length,
            itemBuilder: (context, index) {
              final ticket = tickets[index];

              Color cardColor;
              Color textColor;

              switch (ticket.status) {
                case TicketStatus.passed:
                  cardColor = const Color(0xff0DA84A); // Green
                  textColor = Colors.white;
                  break;
                case TicketStatus.failed:
                  cardColor = const Color(0xffFF4D4D); // Red
                  textColor = Colors.white;
                  break;
                case TicketStatus.notStarted:
                  cardColor = isDark ? Colors.grey[900]! : Colors.white;
                  textColor = isDark ? Colors.white : Colors.black;
                  break;
              }

              return Stack(
                clipBehavior: Clip.none,
                children: [
                  Card(
                    color: cardColor,
                    elevation: ticket.status == TicketStatus.notStarted
                        ? 0.5
                        : 0,
                    margin: EdgeInsets.zero,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: InkWell(
                      onTap: () {
                        context.router.push(BiletTestRoute(biletId: ticket.id));
                      },
                      borderRadius: BorderRadius.circular(12),
                      child: Center(
                        child: Text(
                          '${ticket.id}-bilet',
                          style: AppTextStyle.semibold16().copyWith(
                            color: textColor,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  ),
                  if (ticket.isNew)
                    Positioned(
                      top: 4,
                      right: 4,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xff00B074),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: const Text(
                          'New',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 9,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}
