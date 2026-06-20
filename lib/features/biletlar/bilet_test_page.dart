import 'dart:convert';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:infodesk/core/theme/app_textstyle/app_text_style.dart';
import 'package:infodesk/core/theme/theme_extension.dart';

import 'bilet_question.dart';

@RoutePage()
class BiletTestPage extends StatefulWidget {
  final int biletId;

  const BiletTestPage({super.key, required this.biletId});

  @override
  State<BiletTestPage> createState() => _BiletTestPageState();
}

class _BiletTestPageState extends State<BiletTestPage> {
  late final Future<List<BiletQuestion>> _questionsFuture = _loadQuestions();

  int _index = 0;
  int _score = 0;
  bool _finished = false;
  List<int?> _userAnswers = [];
  bool _initialized = false;

  Future<List<BiletQuestion>> _loadQuestions() async {
    final jsonText = await rootBundle.loadString('assets/data/biletlar.json');
    final Map<String, dynamic> decoded = jsonDecode(jsonText) as Map<String, dynamic>;
    final Map<String, dynamic> biletlar = decoded['biletlar'] as Map<String, dynamic>;

    final questions = <BiletQuestion>[];
    final items = (biletlar[widget.biletId.toString()] as List<dynamic>? ?? const []);
    for (final item in items) {
      questions.add(BiletQuestion.fromJson(item as Map<String, dynamic>));
    }
    return questions;
  }

  void _resetTest(int totalQuestions) {
    setState(() {
      _index = 0;
      _score = 0;
      _finished = false;
      _userAnswers = List.filled(totalQuestions, null);
    });
  }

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
          '${widget.biletId}-bilet',
          style: AppTextStyle.bold18().copyWith(color: isDark ? Colors.white : Colors.black),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.refresh, color: isDark ? Colors.white : Colors.black),
            onPressed: () {
              if (_userAnswers.isNotEmpty) {
                _resetTest(_userAnswers.length);
              }
            },
          ),
        ],
      ),
      body: FutureBuilder<List<BiletQuestion>>(
        future: _questionsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('Savollar topilmadi'));
          }

          final questions = snapshot.data!;
          if (!_initialized) {
            _userAnswers = List.filled(questions.length, null);
            _initialized = true;
          }

          if (_finished) {
            return _ResultView(
              total: questions.length,
              score: _score,
              onRestart: () => _resetTest(questions.length),
            );
          }

          final question = questions[_index];
          final hasAnswered = _userAnswers[_index] != null;
          final allAnswered = !_userAnswers.contains(null);

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildQuestionsRow(questions),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildQuestionImage(question.imageUrl),
                        Text(
                          question.text,
                          style: AppTextStyle.bold16().copyWith(
                            color: isDark ? Colors.white : Colors.black,
                          ),
                        ),
                        const SizedBox(height: 16),
                        ...List.generate(question.options.length, (optionIndex) {
                          return _buildOption(
                            optionIndex,
                            question.options[optionIndex],
                            question,
                            isDark,
                          );
                        }),
                        if (allAnswered && hasAnswered) ...[
                          const SizedBox(height: 16),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xff0DA84A),
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(vertical: 14),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              onPressed: () {
                                setState(() {
                                  _finished = true;
                                });
                              },
                              child: const Text(
                                'Natijalarni ko‘rish',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                        ] else if (hasAnswered && _index + 1 < questions.length) ...[
                          const SizedBox(height: 16),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xff007AFF),
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(vertical: 14),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              onPressed: () {
                                setState(() {
                                  _index++;
                                });
                              },
                              child: const Text(
                                'Keyingi savol',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                        ],
                        _buildBottomRow(question),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildQuestionsRow(List<BiletQuestion> questions) {
    return Container(
      height: 36,
      margin: const EdgeInsets.symmetric(vertical: 12),
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: questions.length,
        separatorBuilder: (context, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final isSelected = index == _index;
          final answer = _userAnswers[index];
          final isCorrect = answer != null && answer == questions[index].correctIndex;

          Color boxColor;
          Color textColor = Colors.white;

          if (answer != null) {
            if (isCorrect) {
              boxColor = const Color(0xff0DA84A); // Green
            } else {
              boxColor = isSelected
                  ? const Color(0xffA80D0D)
                  : const Color(0xffFF4D4D); // Dark red / light red
            }
          } else {
            boxColor = isSelected ? Colors.grey[400]! : Colors.white;
            textColor = Colors.black;
          }
          return GestureDetector(
            onTap: () {
              setState(() {
                _index = index;
              });
            },
            child: Container(
              width: 32,
              decoration: BoxDecoration(
                color: boxColor,
                borderRadius: BorderRadius.circular(6),
                border: isSelected && answer == null
                    ? Border.all(color: const Color(0xff007AFF), width: 2)
                    : null,
              ),
              alignment: Alignment.center,
              child: Text('${index + 1}', style: AppTextStyle.bold14().copyWith(color: textColor)),
            ),
          );
        },
      ),
    );
  }

  Widget _buildQuestionImage(String? imageUrl) {
    if (imageUrl == null) return const SizedBox.shrink();
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xff007AFF), width: 2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Image.asset(
          imageUrl,
          width: double.infinity,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => Container(
            height: 150,
            color: Colors.grey[200],
            alignment: Alignment.center,
            child: const Icon(Icons.broken_image, color: Colors.grey),
          ),
        ),
      ),
    );
  }

  Widget _buildOption(int optionIndex, String optionText, BiletQuestion question, bool isDark) {
    final userAnswer = _userAnswers[_index];
    final isAnswered = userAnswer != null;
    final isCorrectOption = optionIndex == question.correctIndex;
    final isSelectedOption = userAnswer == optionIndex;
    Color cardColor;
    Color textColor;
    if (isAnswered) {
      if (isCorrectOption) {
        cardColor = const Color(0xff0DA84A); // Green
        textColor = Colors.white;
      } else if (isSelectedOption) {
        cardColor = const Color(0xffFF4D4D); // Red
        textColor = Colors.white;
      } else {
        cardColor = isDark ? Colors.grey[900]! : Colors.white;
        textColor = isDark ? Colors.white : Colors.black;
      }
    } else {
      cardColor = isDark ? Colors.grey[900]! : Colors.white;
      textColor = isDark ? Colors.white : Colors.black;
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: isAnswered
              ? null
              : () {
                  setState(() {
                    _userAnswers[_index] = optionIndex;
                    if (optionIndex == question.correctIndex) {
                      _score++;
                    }
                  });
                },
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${optionIndex + 1}.  ',
                  style: TextStyle(color: textColor, fontWeight: FontWeight.bold, fontSize: 15),
                ),
                Expanded(
                  child: Text(
                    optionText,
                    style: TextStyle(color: textColor, fontSize: 15, height: 1.3),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBottomRow(BiletQuestion question) {
    return Padding(
      padding: const EdgeInsets.only(top: 16, bottom: 24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          TextButton.icon(
            onPressed: () {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text('Savol saqlandi')));
            },
            icon: const Icon(Icons.bookmark_border_outlined, color: Color(0xff007AFF)),
            label: const Text(
              'Savolni saqlash',
              style: TextStyle(color: Color(0xff007AFF), fontWeight: FontWeight.bold),
            ),
          ),
          InkWell(
            onTap: () {
              _showExplanationSheet(question);
            },
            borderRadius: BorderRadius.circular(12),
            child: Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: const Color(0xff007AFF),
                borderRadius: BorderRadius.circular(12),
              ),
              alignment: Alignment.center,
              child: const Text(
                'i',
                style: TextStyle(
                  color: Colors.white,
                  fontFamily: 'Serif',
                  fontStyle: FontStyle.italic,
                  fontWeight: FontWeight.bold,
                  fontSize: 22,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showExplanationSheet(BiletQuestion question) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Izoh', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                IconButton(icon: const Icon(Icons.close), onPressed: () => Navigator.pop(context)),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              question.explanation.isEmpty ? 'Izoh mavjud emas.' : question.explanation,
              style: const TextStyle(fontSize: 15, height: 1.4),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class _ResultView extends StatelessWidget {
  const _ResultView({required this.total, required this.score, required this.onRestart});

  final int total;
  final int score;
  final VoidCallback onRestart;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Tugadi: $score / $total', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 16),
            ElevatedButton(onPressed: onRestart, child: const Text('Qayta boshlash')),
          ],
        ),
      ),
    );
  }
}
