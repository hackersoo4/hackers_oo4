import 'dart:ui';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:infodesk/core/theme/app_textstyle/app_text_style.dart';
import 'package:infodesk/core/theme/theme_extension.dart';
import 'package:infodesk/features/biletlar/bilet_question.dart';
import 'package:infodesk/features/biletlar/bilet_repository.dart';

enum BiletTestMode { ticket, realExam, random10, fastPrep, saved, all }

@RoutePage()
class BiletTestPage extends StatefulWidget {
  final int? biletId;
  final BiletTestMode mode;
  final int? startQuestionId;

  const BiletTestPage({
    super.key,
    this.biletId,
    this.mode = BiletTestMode.ticket,
    this.startQuestionId,
  });

  @override
  State<BiletTestPage> createState() => _BiletTestPageState();
}

class _BiletTestPageState extends State<BiletTestPage> {
  final BiletRepository _repository = const BiletRepository();
  late Future<List<BiletQuestion>> _questionsFuture = _loadQuestions();

  static const int _realExamQuestionCount = 20;
  static const int _realExamMaxWrongAnswers = 2;

  int _index = 0;
  int _score = 0;
  bool _finished = false;
  bool _initialized = false;
  bool _isExamLocked = false;
  List<int?> _userAnswers = [];
  Set<int> _savedQuestionIds = {};

  bool get _isRealExam => widget.mode == BiletTestMode.realExam;

  int get _wrongAnswers => _userAnswers.asMap().entries.where((entry) {
    final answer = entry.value;
    return answer != null &&
        answer != _currentQuestions[entry.key].correctIndex;
  }).length;

  List<BiletQuestion> _currentQuestions = [];

  Future<List<BiletQuestion>> _loadQuestions() async {
    _savedQuestionIds = await _repository.loadSavedQuestionIds();

    final questions = switch (widget.mode) {
      BiletTestMode.ticket => await _repository.loadTicket(widget.biletId ?? 1),
      BiletTestMode.realExam => await _repository.loadRandomQuestions(
        _realExamQuestionCount,
      ),
      BiletTestMode.random10 => await _repository.loadRandomQuestions(10),
      BiletTestMode.fastPrep => await _repository.loadFastPrepQuestions(),
      BiletTestMode.saved => await _repository.loadSavedQuestions(),
      BiletTestMode.all => await _repository.loadAllQuestions(),
    };

    final startQuestionId = widget.startQuestionId;
    if (startQuestionId != null) {
      final foundIndex = questions.indexWhere(
        (question) => question.id == startQuestionId,
      );
      if (foundIndex > 0) {
        final selected = questions.removeAt(foundIndex);
        questions.insert(0, selected);
      }
    }

    return questions;
  }

  String get _title {
    return switch (widget.mode) {
      BiletTestMode.ticket => '${widget.biletId ?? 1}-bilet',
      BiletTestMode.realExam => 'Real imtihon',
      BiletTestMode.random10 => '10 talik test',
      BiletTestMode.fastPrep => 'Tezkor tayyorlov',
      BiletTestMode.saved => 'Saqlangan savollar',
      BiletTestMode.all => 'Barcha savollar',
    };
  }

  void _resetTest(int totalQuestions) {
    setState(() {
      _index = 0;
      _score = 0;
      _finished = false;
      _isExamLocked = false;
      _initialized = true;
      _userAnswers = List.filled(totalQuestions, null);
    });
  }

  Future<void> _reload() async {
    setState(() {
      _index = 0;
      _score = 0;
      _finished = false;
      _isExamLocked = false;
      _initialized = false;
      _userAnswers = [];
      _questionsFuture = _loadQuestions();
    });
  }

  Future<void> _showRealExamFailedDialog() async {
    setState(() {
      _isExamLocked = true;
    });

    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      barrierColor: Colors.black.withValues(alpha: 0.56),
      builder: (dialogContext) {
        return PopScope(
          canPop: false,
          child: _ExamFailedDialog(
            score: _score,
            total: _currentQuestions.length,
            wrongAnswers: _wrongAnswers,
            maxWrongAnswers: _realExamMaxWrongAnswers,
            onRestart: () {
              Navigator.of(dialogContext).pop();
              _reload();
            },
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;

    return Scaffold(
      backgroundColor: isDark ? Colors.black : const Color(0xffEEF3F8),
      appBar: AppBar(
        backgroundColor: isDark
            ? Colors.black.withValues(alpha: 0.92)
            : Colors.white.withValues(alpha: 0.86),
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new,
            color: isDark ? Colors.white : Colors.black,
            size: 20,
          ),
          onPressed: () => context.router.maybePop(),
        ),
        title: Text(
          _title,
          style: AppTextStyle.bold18().copyWith(
            color: isDark ? Colors.white : Colors.black,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            tooltip: 'Yangilash',
            icon: Icon(
              Icons.refresh,
              color: isDark ? Colors.white : Colors.black,
            ),
            onPressed: _reload,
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
            return _EmptyQuestionsView(mode: widget.mode, onReload: _reload);
          }

          final questions = snapshot.data!;
          if (!_initialized) {
            _userAnswers = List.filled(questions.length, null);
            _initialized = true;
          }
          _currentQuestions = questions;

          if (_finished) {
            return _ResultView(
              total: questions.length,
              score: _score,
              onRestart: () => _resetTest(questions.length),
              onNewTest: _reload,
              showNewTest:
                  widget.mode != BiletTestMode.ticket &&
                  widget.mode != BiletTestMode.all,
            );
          }

          final question = questions[_index];
          final hasAnswered = _userAnswers[_index] != null;
          final allAnswered = !_userAnswers.contains(null);

          return Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: isDark
                    ? const [Color(0xff05070A), Color(0xff101318)]
                    : const [Color(0xffF8FBFF), Color(0xffEAF1F8)],
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildQuestionsRow(questions),
                  Expanded(
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onHorizontalDragEnd: (details) {
                        final velocity = details.primaryVelocity ?? 0;
                        if (velocity.abs() < 160 || _isExamLocked) return;

                        setState(() {
                          if (velocity < 0 && _index + 1 < questions.length) {
                            _index++;
                          } else if (velocity > 0 && _index > 0) {
                            _index--;
                          }
                        });
                      },
                      child: SingleChildScrollView(
                        keyboardDismissBehavior:
                            ScrollViewKeyboardDismissBehavior.onDrag,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildQuestionMeta(question),
                            _buildQuestionImage(question.imageUrl),
                            _BlurPanel(
                              isDark: isDark,
                              padding: const EdgeInsets.all(18),
                              child: Text(
                                question.text,
                                style: AppTextStyle.bold16().copyWith(
                                  color: isDark ? Colors.white : Colors.black,
                                  height: 1.38,
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),
                            ...List.generate(question.options.length, (
                              optionIndex,
                            ) {
                              return _buildOption(
                                optionIndex,
                                question.options[optionIndex],
                                question,
                                isDark,
                              );
                            }),
                            _buildBottomRow(question),
                            const SizedBox(height: 84),
                          ],
                        ),
                      ),
                    ),
                  ),
                  _buildPrimaryAction(questions, hasAnswered, allAnswered),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildQuestionMeta(BiletQuestion question) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          _MetaChip(text: '${_index + 1}/${_userAnswers.length}'),
          const SizedBox(width: 8),
          _MetaChip(text: '${question.biletId}-bilet'),
          const SizedBox(width: 8),
          _MetaChip(text: '#${question.id}'),
        ],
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
          final isCorrect =
              answer != null && answer == questions[index].correctIndex;

          Color boxColor;
          Color textColor = Colors.white;

          if (answer != null) {
            boxColor = isCorrect
                ? const Color(0xff0DA84A)
                : const Color(0xffFF4D4D);
          } else {
            boxColor = isSelected ? const Color(0xffD7E7FF) : Colors.white;
            textColor = Colors.black;
          }

          return GestureDetector(
            onTap: () {
              if (_isRealExam && _isExamLocked) return;
              setState(() {
                _index = index;
              });
            },
            child: Container(
              width: 34,
              decoration: BoxDecoration(
                color: boxColor,
                borderRadius: BorderRadius.circular(8),
                border: isSelected
                    ? Border.all(color: const Color(0xff007AFF), width: 2)
                    : null,
              ),
              alignment: Alignment.center,
              child: Text(
                '${index + 1}',
                style: AppTextStyle.bold14().copyWith(color: textColor),
              ),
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

  Widget _buildOption(
    int optionIndex,
    String optionText,
    BiletQuestion question,
    bool isDark,
  ) {
    final userAnswer = _userAnswers[_index];
    final isAnswered = userAnswer != null;
    final isCorrectOption = optionIndex == question.correctIndex;
    final isSelectedOption = userAnswer == optionIndex;

    Color cardColor;
    Color textColor;
    if (isAnswered) {
      if (isCorrectOption) {
        cardColor = const Color(0xff0DA84A);
        textColor = Colors.white;
      } else if (isSelectedOption) {
        cardColor = const Color(0xffFF4D4D);
        textColor = Colors.white;
      } else {
        cardColor = isDark
            ? Colors.white.withValues(alpha: 0.08)
            : Colors.white.withValues(alpha: 0.78);
        textColor = isDark ? Colors.white : Colors.black;
      }
    } else {
      cardColor = isDark
          ? Colors.white.withValues(alpha: 0.08)
          : Colors.white.withValues(alpha: 0.78);
      textColor = isDark ? Colors.white : Colors.black;
    }

    return _BlurPanel(
      isDark: isDark,
      margin: const EdgeInsets.only(bottom: 12),
      backgroundColor: cardColor,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: isAnswered || _isExamLocked
              ? null
              : () async {
                  final isCorrect = optionIndex == question.correctIndex;
                  setState(() {
                    _userAnswers[_index] = optionIndex;
                    if (isCorrect) _score++;
                  });
                  if (_isRealExam &&
                      !isCorrect &&
                      _wrongAnswers >= _realExamMaxWrongAnswers) {
                    await _showRealExamFailedDialog();
                  }
                },
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${optionIndex + 1}.  ',
                  style: TextStyle(
                    color: textColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                Expanded(
                  child: Text(
                    optionText,
                    style: TextStyle(
                      color: textColor,
                      fontSize: 15,
                      height: 1.3,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPrimaryAction(
    List<BiletQuestion> questions,
    bool hasAnswered,
    bool allAnswered,
  ) {
    final isLastQuestion = _index + 1 >= questions.length;
    final shouldFinish = allAnswered || isLastQuestion;

    return SafeArea(
      top: false,
      child: SizedBox(
        width: double.infinity,
        child: Padding(
          padding: const EdgeInsets.only(top: 8, bottom: 10),
          child: _PremiumActionButton(
            enabled: hasAnswered && !_isExamLocked,
            isSuccess: shouldFinish,
            text: hasAnswered
                ? shouldFinish
                      ? 'Natijalarni korish'
                      : 'Keyingi savol'
                : 'Javobni tanlang',
            onPressed: () {
              setState(() {
                if (shouldFinish) {
                  _finished = true;
                } else {
                  _index++;
                }
              });
            },
          ),
        ),
      ),
    );
  }

  Widget _buildBottomRow(BiletQuestion question) {
    if (_isRealExam) return const SizedBox.shrink();

    final isSaved = _savedQuestionIds.contains(question.id);

    return Padding(
      padding: const EdgeInsets.only(top: 10, bottom: 24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          TextButton.icon(
            onPressed: () async {
              final nextSavedState = await _repository.toggleSavedQuestion(
                question.id,
              );
              if (!mounted) return;
              setState(() {
                if (nextSavedState) {
                  _savedQuestionIds.add(question.id);
                } else {
                  _savedQuestionIds.remove(question.id);
                }
              });
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    nextSavedState
                        ? 'Savol saqlandi'
                        : 'Savol saqlanganlardan olindi',
                  ),
                ),
              );
            },
            icon: Icon(
              isSaved ? Icons.bookmark : Icons.bookmark_border_outlined,
              color: const Color(0xff007AFF),
            ),
            label: Text(
              isSaved ? 'Saqlangan' : 'Saqlash',
              style: const TextStyle(
                color: Color(0xff007AFF),
                fontWeight: FontWeight.bold,
              ),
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
              child: const Icon(Icons.info_outline, color: Colors.white),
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
      builder: (context) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Izoh',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              question.explanation.isEmpty
                  ? 'Izoh mavjud emas.'
                  : question.explanation,
              style: const TextStyle(fontSize: 15, height: 1.4),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class _MetaChip extends StatelessWidget {
  const _MetaChip({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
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

class _BlurPanel extends StatelessWidget {
  const _BlurPanel({
    required this.child,
    required this.isDark,
    this.margin = EdgeInsets.zero,
    this.padding = EdgeInsets.zero,
    this.backgroundColor,
  });

  final Widget child;
  final bool isDark;
  final EdgeInsetsGeometry margin;
  final EdgeInsetsGeometry padding;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    final fallbackColor = isDark
        ? Colors.white.withValues(alpha: 0.08)
        : Colors.white.withValues(alpha: 0.78);

    return Container(
      width: double.infinity,
      margin: margin,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
          child: Container(
            padding: padding,
            decoration: BoxDecoration(
              color: backgroundColor ?? fallbackColor,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isDark
                    ? Colors.white.withValues(alpha: 0.10)
                    : Colors.white.withValues(alpha: 0.65),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.06),
                  blurRadius: 18,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}

class _PremiumActionButton extends StatelessWidget {
  const _PremiumActionButton({
    required this.text,
    required this.enabled,
    required this.isSuccess,
    required this.onPressed,
  });

  final String text;
  final bool enabled;
  final bool isSuccess;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = enabled
        ? isSuccess
              ? const [Color(0xff12B76A), Color(0xff0B8A4A)]
              : const [Color(0xff1570EF), Color(0xff155EEF)]
        : const [Color(0xffEAECF0), Color(0xffD0D5DD)];

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: enabled ? onPressed : null,
        borderRadius: BorderRadius.circular(18),
        child: Ink(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: colors),
            borderRadius: BorderRadius.circular(18),
            boxShadow: enabled
                ? [
                    BoxShadow(
                      color: colors.first.withValues(alpha: 0.24),
                      blurRadius: 18,
                      offset: const Offset(0, 10),
                    ),
                  ]
                : null,
          ),
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: enabled ? Colors.white : const Color(0xff667085),
              fontSize: 15,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      ),
    );
  }
}

class _ExamFailedDialog extends StatelessWidget {
  const _ExamFailedDialog({
    required this.score,
    required this.total,
    required this.wrongAnswers,
    required this.maxWrongAnswers,
    required this.onRestart,
  });

  final int score;
  final int total;
  final int wrongAnswers;
  final int maxWrongAnswers;
  final VoidCallback onRestart;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 22),
      backgroundColor: Colors.transparent,
      elevation: 0,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 22, sigmaY: 22),
          child: Container(
            padding: const EdgeInsets.fromLTRB(22, 22, 22, 20),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.88),
              borderRadius: BorderRadius.circular(28),
              border: Border.all(color: Colors.white.withValues(alpha: 0.72)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.18),
                  blurRadius: 32,
                  offset: const Offset(0, 18),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(
                        color: const Color(0xffFEE4E2),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: const Icon(
                        Icons.lock_rounded,
                        color: Color(0xffD92D20),
                        size: 28,
                      ),
                    ),
                    const SizedBox(width: 14),
                    const Expanded(
                      child: Text(
                        'Test yakunlandi',
                        style: TextStyle(
                          color: Color(0xff101828),
                          fontSize: 24,
                          fontWeight: FontWeight.w800,
                          height: 1.05,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                Text(
                  'Real imtihonda $maxWrongAnswers ta xato limiti toldi. Test davom ettirilmaydi.',
                  style: const TextStyle(
                    color: Color(0xff475467),
                    fontSize: 15,
                    height: 1.38,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 18),
                Row(
                  children: [
                    _DialogMetric(
                      label: 'Natija',
                      value: '$score / $total',
                      color: const Color(0xff0DA84A),
                    ),
                    const SizedBox(width: 10),
                    _DialogMetric(
                      label: 'Xato',
                      value: '$wrongAnswers',
                      color: const Color(0xffD92D20),
                    ),
                  ],
                ),
                const SizedBox(height: 22),
                _DialogRestartButton(onPressed: onRestart),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _DialogMetric extends StatelessWidget {
  const _DialogMetric({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: const Color(0xffF8FAFC),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: const Color(0xffEAECF0)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: const TextStyle(
                color: Color(0xff667085),
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: TextStyle(
                color: color,
                fontSize: 21,
                fontWeight: FontWeight.w900,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DialogRestartButton extends StatelessWidget {
  const _DialogRestartButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(18),
        child: Ink(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xff155EEF), Color(0xff0DA84A)],
            ),
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: const Color(0xff155EEF).withValues(alpha: 0.26),
                blurRadius: 18,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.refresh_rounded, color: Colors.white, size: 20),
              SizedBox(width: 8),
              Text(
                'Qaytadan boshlash',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EmptyQuestionsView extends StatelessWidget {
  const _EmptyQuestionsView({required this.mode, required this.onReload});

  final BiletTestMode mode;
  final VoidCallback onReload;

  @override
  Widget build(BuildContext context) {
    final title = mode == BiletTestMode.saved
        ? 'Saqlangan savollar yoq'
        : 'Savollar topilmadi';
    final subtitle = mode == BiletTestMode.saved
        ? 'Test paytida kerakli savollarni saqlab qoying. Keyin shu bolimda qayta ishlaysiz.'
        : 'Malumotlarni qayta yuklab koring.';

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.quiz_outlined, size: 52, color: Color(0xff8E8E93)),
            const SizedBox(height: 14),
            Text(
              title,
              style: AppTextStyle.bold18(),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              subtitle,
              style: const TextStyle(color: Color(0xff6B7280), height: 1.35),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 18),
            ElevatedButton(onPressed: onReload, child: const Text('Yangilash')),
          ],
        ),
      ),
    );
  }
}

class _ResultView extends StatelessWidget {
  const _ResultView({
    required this.total,
    required this.score,
    required this.onRestart,
    required this.onNewTest,
    required this.showNewTest,
  });

  final int total;
  final int score;
  final VoidCallback onRestart;
  final VoidCallback onNewTest;
  final bool showNewTest;

  @override
  Widget build(BuildContext context) {
    final percent = total == 0 ? 0 : ((score / total) * 100).round();
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 104,
              height: 104,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                color: Color(0xff0DA84A),
                shape: BoxShape.circle,
              ),
              child: Text(
                '$percent%',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 18),
            Text(
              'Natija: $score / $total',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 18),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: onRestart,
                child: const Text('Qayta boshlash'),
              ),
            ),
            if (showNewTest) ...[
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: onNewTest,
                  child: const Text('Yangi test'),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
