import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:infodesk/core/router/app_router.dart';
import 'package:infodesk/core/theme/app_textstyle/app_text_style.dart';
import 'package:infodesk/core/theme/theme_extension.dart';
import 'package:infodesk/features/biletlar/bilet_question.dart';
import 'package:infodesk/features/biletlar/bilet_repository.dart';
import 'package:infodesk/features/biletlar/bilet_test_page.dart';

@RoutePage()
class AllQuestionsPage extends StatefulWidget {
  const AllQuestionsPage({super.key});

  @override
  State<AllQuestionsPage> createState() => _AllQuestionsPageState();
}

class _AllQuestionsPageState extends State<AllQuestionsPage> {
  final BiletRepository _repository = const BiletRepository();
  late final Future<List<BiletQuestion>> _questionsFuture = _repository
      .loadAllQuestions();
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;

    return Scaffold(
      backgroundColor: isDark ? Colors.black : const Color(0xffF2F4F7),
      appBar: AppBar(
        backgroundColor: isDark ? Colors.black : Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new,
            color: isDark ? Colors.white : Colors.black,
            size: 20,
          ),
          onPressed: () => context.router.maybePop(),
        ),
        title: Text(
          'Barcha savollar',
          style: AppTextStyle.bold18().copyWith(
            color: isDark ? Colors.white : Colors.black,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            tooltip: 'Testni boshlash',
            onPressed: () {
              context.router.push(
                 BiletTestRoute(mode: BiletTestMode.all),
              );
            },
            icon: Icon(
              Icons.play_arrow_rounded,
              color: isDark ? Colors.white : Colors.black,
            ),
          ),
        ],
      ),
      body: FutureBuilder<List<BiletQuestion>>(
        future: _questionsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          final allQuestions = snapshot.data ?? const <BiletQuestion>[];
          final query = _query.trim().toLowerCase();
          final questions = query.isEmpty
              ? allQuestions
              : allQuestions.where((question) {
                  return question.text.toLowerCase().contains(query) ||
                      question.id.toString().contains(query) ||
                      question.biletId.toString().contains(query);
                }).toList();

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                child: TextField(
                  onChanged: (value) => setState(() => _query = value),
                  decoration: InputDecoration(
                    hintText: 'Savol, bilet yoki raqam qidirish',
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: isDark ? Colors.grey[900] : Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 6,
                ),
                child: Row(
                  children: [
                    _InfoPill(text: '${questions.length} ta savol'),
                    const SizedBox(width: 8),
                    _InfoPill(text: '${allQuestions.length ~/ 10} ta bilet'),
                  ],
                ),
              ),
              Expanded(
                child: questions.isEmpty
                    ? const Center(child: Text('Mos savol topilmadi'))
                    : ListView.separated(
                        padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
                        itemCount: questions.length,
                        separatorBuilder: (context, _) =>
                            const SizedBox(height: 10),
                        itemBuilder: (context, index) {
                          final question = questions[index];
                          return _QuestionListTile(
                            question: question,
                            onTap: () {
                              context.router.push(
                                BiletTestRoute(
                                  mode: BiletTestMode.all,
                                  startQuestionId: question.id,
                                ),
                              );
                            },
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _InfoPill extends StatelessWidget {
  const _InfoPill({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xffE8F2FF),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Color(0xff007AFF),
          fontSize: 12,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _QuestionListTile extends StatelessWidget {
  const _QuestionListTile({required this.question, required this.onTap});

  final BiletQuestion question;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    return Material(
      color: isDark ? Colors.grey[900] : Colors.white,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 42,
                height: 42,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: const Color(0xff007AFF),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  '${question.id}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      question.text,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: isDark ? Colors.white : Colors.black,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        height: 1.3,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${question.biletId}-bilet',
                      style: const TextStyle(
                        color: Color(0xff6B7280),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              const Icon(Icons.chevron_right, color: Color(0xff8E8E93)),
            ],
          ),
        ),
      ),
    );
  }
}
