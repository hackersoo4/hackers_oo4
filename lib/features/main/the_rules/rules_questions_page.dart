import 'package:flutter/material.dart';
import 'package:infodesk/core/theme/app_textstyle/app_text_style.dart';
import 'package:infodesk/features/biletlar/bilet_question.dart';
import 'package:infodesk/features/biletlar/bilet_repository.dart';

enum RulesQuestionsMode { roadMarkings, trafficRules, rulesFile }

class RulesQuestionsPage extends StatefulWidget {
  const RulesQuestionsPage({super.key, required this.mode});

  final RulesQuestionsMode mode;

  @override
  State<RulesQuestionsPage> createState() => _RulesQuestionsPageState();
}

class _RulesQuestionsPageState extends State<RulesQuestionsPage> {
  final BiletRepository _repository = const BiletRepository();
  late final Future<List<BiletQuestion>> _questionsFuture = _loadQuestions();
  String _query = '';

  String get _title {
    return switch (widget.mode) {
      RulesQuestionsMode.roadMarkings => 'Yo\'l chiziqlari',
      RulesQuestionsMode.trafficRules => 'Yo\'l harakati qoidalari',
      RulesQuestionsMode.rulesFile => 'Yo\'l harakati qoidalari (fayl)',
    };
  }

  Future<List<BiletQuestion>> _loadQuestions() async {
    if (widget.mode == RulesQuestionsMode.rulesFile) return const [];

    final allQuestions = await _repository.loadAllQuestions();
    if (widget.mode == RulesQuestionsMode.trafficRules) return allQuestions;

    const keywords = [
      'chiziq',
      'chizig',
      'chizig\'',
      'chiziqlar',
      'tasma',
      'tasmasi',
      'qatnov qismi',
      'stop yozuvi',
      'uzluksiz',
      'yotiq',
      'yo\'lning qarama-qarshi',
    ];

    return allQuestions.where((question) {
      final text = '${question.text} ${question.explanation}'.toLowerCase();
      return keywords.any(text.contains);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF2F4F7),
      appBar: AppBar(
        backgroundColor: const Color(0xffF2F4F7),
        foregroundColor: const Color(0xff16181D),
        elevation: 0,
        title: Text(
          _title,
          style: AppTextStyle.semibold18(color: const Color(0xff16181D)),
        ),
      ),
      body: widget.mode == RulesQuestionsMode.rulesFile
          ? const _RulesFileMissingView()
          : FutureBuilder<List<BiletQuestion>>(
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
                        final text =
                            '${question.id} ${question.biletId} ${question.text} ${question.explanation}'
                                .toLowerCase();
                        return text.contains(query);
                      }).toList();

                return Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 10),
                      child: TextField(
                        onChanged: (value) => setState(() => _query = value),
                        style: AppTextStyle.medium14(
                          color: const Color(0xff16181D),
                        ),
                        decoration: InputDecoration(
                          hintText: 'Qidirish...',
                          hintStyle: AppTextStyle.medium14(
                            color: const Color(0xff98A2B3),
                          ),
                          prefixIcon: const Icon(
                            Icons.search,
                            color: Color(0xff98A2B3),
                          ),
                          filled: true,
                          fillColor: Colors.white,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 14,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide: BorderSide.none,
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide: const BorderSide(
                              color: Color(0xFF2E6FF2),
                              width: 1.4,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: _InfoPill(
                          text: widget.mode == RulesQuestionsMode.roadMarkings
                              ? '${questions.length} ta yo\'l chiziqlariga oid savol'
                              : '${questions.length} ta savol',
                        ),
                      ),
                    ),
                    Expanded(
                      child: questions.isEmpty
                          ? Center(
                              child: Text(
                                'Ma\'lumot topilmadi',
                                style: AppTextStyle.medium16(
                                  color: const Color(0xff475467),
                                ),
                              ),
                            )
                          : ListView.separated(
                              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                              itemCount: questions.length,
                              separatorBuilder: (_, _) =>
                                  const SizedBox(height: 10),
                              itemBuilder: (context, index) {
                                return _QuestionCard(
                                  question: questions[index],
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

class _QuestionCard extends StatelessWidget {
  const _QuestionCard({required this.question});

  final BiletQuestion question;

  @override
  Widget build(BuildContext context) {
    final answer = question.options.length > question.correctIndex
        ? question.options[question.correctIndex]
        : '';

    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      clipBehavior: Clip.antiAlias,
      child: ExpansionTile(
        tilePadding: const EdgeInsets.fromLTRB(14, 10, 10, 10),
        childrenPadding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
        leading: Container(
          width: 44,
          height: 44,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: const Color(0xFF2E6FF2),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            '${question.id}',
            style: AppTextStyle.semibold14(color: Colors.white),
          ),
        ),
        title: Text(
          question.text,
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
          style: AppTextStyle.semibold14(
            color: const Color(0xff16181D),
          ).copyWith(height: 1.3),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Text(
            '${question.biletId}-bilet',
            style: AppTextStyle.regular12(color: const Color(0xff667085)),
          ),
        ),
        children: [
          if (question.imageUrl != null) ...[
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                question.imageUrl!,
                fit: BoxFit.contain,
                errorBuilder: (_, _, _) => const SizedBox.shrink(),
              ),
            ),
            const SizedBox(height: 12),
          ],
          if (answer.isNotEmpty)
            _AnswerBlock(title: 'To\'g\'ri javob', text: answer),
          if (question.explanation.isNotEmpty) ...[
            const SizedBox(height: 10),
            _AnswerBlock(title: 'Izoh', text: question.explanation),
          ],
        ],
      ),
    );
  }
}

class _AnswerBlock extends StatelessWidget {
  const _AnswerBlock({required this.title, required this.text});

  final String title;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xffF8FAFC),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: AppTextStyle.semibold12(color: const Color(0xFF2E6FF2)),
          ),
          const SizedBox(height: 6),
          Text(
            text,
            style: AppTextStyle.regular14(
              color: const Color(0xff344054),
            ).copyWith(height: 1.35),
          ),
        ],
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
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: const Color(0xffE8F2FF),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: AppTextStyle.semibold12(color: const Color(0xFF2E6FF2)),
      ),
    );
  }
}

class _RulesFileMissingView extends StatelessWidget {
  const _RulesFileMissingView();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: [
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(
                Icons.insert_drive_file_outlined,
                color: Color(0xFF2E6FF2),
                size: 36,
              ),
              const SizedBox(height: 14),
              Text(
                'Fayl topilmadi',
                style: AppTextStyle.semibold18(color: const Color(0xff16181D)),
              ),
              const SizedBox(height: 8),
              Text(
                'Loyihadagi assetlar ichida Yo\'l harakati qoidalari uchun PDF, DOC yoki alohida fayl yo\'q. Hozir mavjud ma\'lumotlar: yo\'l belgilari JSON/HTML fayli va biletlar savollar bazasi.',
                style: AppTextStyle.regular14(
                  color: const Color(0xff475467),
                ).copyWith(height: 1.4),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
