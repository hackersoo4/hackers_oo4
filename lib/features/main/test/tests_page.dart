import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:infodesk/core/router/app_router.dart';
import 'package:infodesk/core/theme/app_textstyle/app_text_style.dart';
import 'package:infodesk/core/theme/theme_extension.dart';
import 'package:infodesk/core/widgets/figma_page_shell.dart';
import 'package:infodesk/features/biletlar/bilet_question.dart';
import 'package:infodesk/features/biletlar/bilet_repository.dart';
import 'package:infodesk/features/biletlar/bilet_test_page.dart';

class _TestFilters {
  bool all;
  bool withImage;
  bool withoutImage;
  bool newTest;
  bool oldTest;

  _TestFilters({
    this.all = true,
    this.withImage = false,
    this.withoutImage = false,
    this.newTest = true,
    this.oldTest = true,
  });

  _TestFilters copy() => _TestFilters(
    all: all,
    withImage: withImage,
    withoutImage: withoutImage,
    newTest: newTest,
    oldTest: oldTest,
  );

  bool get isActive => !all;

  bool matches(BiletQuestion question) {
    if (all) return true;
    return _matchesImage(question) && _matchesType(question);
  }

  bool _hasImage(BiletQuestion question) {
    final url = question.imageUrl;
    return url != null && url.trim().isNotEmpty;
  }

  bool _matchesImage(BiletQuestion question) {
    if (!withImage && !withoutImage) return true;

    final hasImage = _hasImage(question);
    if (withImage && withoutImage) return true;
    if (withImage) return hasImage;
    if (withoutImage) return !hasImage;
    return true;
  }

  bool _matchesType(BiletQuestion question) {
    if (!newTest && !oldTest) return true;

    final isNew = question.biletId >= 112;
    if (newTest && oldTest) return true;
    if (newTest) return isNew;
    if (oldTest) return !isNew;
    return true;
  }

  void selectAll() {
    all = true;
    withImage = false;
    withoutImage = false;
    newTest = true;
    oldTest = true;
  }

  void setWithImage(bool value) {
    all = false;
    withImage = value;
    if (value) withoutImage = false;
  }

  void setWithoutImage(bool value) {
    all = false;
    withoutImage = value;
    if (value) withImage = false;
  }

  void setNewTest(bool value) {
    all = false;
    newTest = value;
  }

  void setOldTest(bool value) {
    all = false;
    oldTest = value;
  }
}

class TestlarPage extends StatefulWidget {
  const TestlarPage({super.key});

  @override
  State<TestlarPage> createState() => _TestlarPageState();
}

class _TestlarPageState extends State<TestlarPage> {
  final BiletRepository _repository = const BiletRepository();
  final GlobalKey _filterKey = GlobalKey();
  late final Future<List<BiletQuestion>> _questionsFuture = _repository
      .loadAllQuestions();

  String _query = '';
  _TestFilters _filters = _TestFilters();

  List<BiletQuestion> _filterQuestions(List<BiletQuestion> all) {
    final query = _query.trim().toLowerCase();
    return all.where((question) {
      if (!_filters.matches(question)) return false;
      if (query.isEmpty) return true;
      return question.text.toLowerCase().contains(query) ||
          question.id.toString().contains(query) ||
          question.biletId.toString().contains(query);
    }).toList();
  }

  Future<void> _openFilterMenu() async {
    final renderBox =
        _filterKey.currentContext?.findRenderObject() as RenderBox?;
    if (renderBox == null) return;

    final overlay = Overlay.of(context).context.findRenderObject() as RenderBox;
    final buttonOffset = renderBox.localToGlobal(
      Offset.zero,
      ancestor: overlay,
    );
    final buttonSize = renderBox.size;
    final screenWidth = MediaQuery.sizeOf(context).width;

    const menuWidth = 220.0;
    final left = (buttonOffset.dx + buttonSize.width - menuWidth).clamp(
      12.0,
      screenWidth - menuWidth - 12.0,
    );
    final top = buttonOffset.dy + buttonSize.height + 8;

    final updated = await showDialog<_TestFilters>(
      context: context,
      barrierColor: Colors.transparent,
      builder: (dialogContext) {
        var localFilters = _filters.copy();
        return Stack(
          children: [
            Positioned.fill(
              child: GestureDetector(
                onTap: () => Navigator.pop(dialogContext, localFilters),
                child: const ColoredBox(color: Colors.transparent),
              ),
            ),
            Positioned(
              left: left,
              top: top,
              width: menuWidth,
              child: Material(
                color: Colors.white,
                elevation: 10,
                shadowColor: Colors.black.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(14),
                child: StatefulBuilder(
                  builder: (context, setLocalState) {
                    void update(VoidCallback fn) {
                      setLocalState(fn);
                    }

                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _FilterCheckboxTile(
                            label: 'Barchasi',
                            value: localFilters.all,
                            onChanged: (value) {
                              update(() {
                                if (value == true) {
                                  localFilters.selectAll();
                                } else {
                                  localFilters.all = false;
                                }
                              });
                            },
                          ),
                          _FilterCheckboxTile(
                            label: 'Rasmli',
                            value: localFilters.withImage,
                            onChanged: (value) {
                              update(
                                () => localFilters.setWithImage(value ?? false),
                              );
                            },
                          ),
                          _FilterCheckboxTile(
                            label: 'Rasmsiz',
                            value: localFilters.withoutImage,
                            onChanged: (value) {
                              update(
                                () => localFilters.setWithoutImage(
                                  value ?? false,
                                ),
                              );
                            },
                          ),
                          _FilterCheckboxTile(
                            label: 'Yangi test',
                            value: localFilters.newTest,
                            onChanged: (value) {
                              update(
                                () => localFilters.setNewTest(value ?? false),
                              );
                            },
                          ),
                          _FilterCheckboxTile(
                            label: 'Eski test',
                            value: localFilters.oldTest,
                            onChanged: (value) {
                              update(
                                () => localFilters.setOldTest(value ?? false),
                              );
                            },
                          ),
                          Padding(
                            padding: const EdgeInsets.fromLTRB(12, 4, 12, 4),
                            child: SizedBox(
                              width: double.infinity,
                              child: TextButton(
                                style: TextButton.styleFrom(
                                  backgroundColor: context.colors.primary,
                                  foregroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                ),
                                onPressed: () =>
                                    Navigator.pop(dialogContext, localFilters),
                                child: const Text('Qo\'llash'),
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        );
      },
    );

    if (!mounted || updated == null) return;
    setState(() => _filters = updated);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final background = isDark ? Colors.black : const Color(0xffF2F4F7);

    return FigmaPageShell(
      title: 'Testlar',
      child: FutureBuilder<List<BiletQuestion>>(
        future: _questionsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final allQuestions = snapshot.data ?? const <BiletQuestion>[];
          final questions = _filterQuestions(allQuestions);

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 10),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        onChanged: (value) => setState(() => _query = value),
                        style: AppTextStyle.regular14(
                          color: isDark
                              ? Colors.white
                              : const Color(0xff16181D),
                        ),
                        decoration: InputDecoration(
                          hintText: 'Qidirish',
                          hintStyle: AppTextStyle.regular14(
                            color: const Color(0xff9CA3AF),
                          ),
                          prefixIcon: const Icon(
                            Icons.search,
                            color: Color(0xff9CA3AF),
                          ),
                          filled: true,
                          fillColor: isDark
                              ? const Color(0xff1C1C1E)
                              : Colors.white,
                          contentPadding: const EdgeInsets.symmetric(
                            vertical: 14,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Material(
                      key: _filterKey,
                      color: isDark ? const Color(0xff1C1C1E) : Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      clipBehavior: Clip.antiAlias,
                      child: InkWell(
                        onTap: _openFilterMenu,
                        child: SizedBox(
                          width: 52,
                          height: 52,
                          child: Icon(
                            Icons.tune_rounded,
                            color: _filters.isActive
                                ? context.colors.primary
                                : const Color(0xff16181D),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: questions.isEmpty
                    ? Center(
                        child: Text(
                          'Mos savol topilmadi',
                          style: AppTextStyle.regular14(
                            color: const Color(0xff6B7280),
                          ),
                        ),
                      )
                    : ListView.separated(
                        padding: const EdgeInsets.fromLTRB(16, 4, 16, 120),
                        itemCount: questions.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 14),
                        itemBuilder: (context, index) {
                          final question = questions[index];
                          return _TestQuestionCard(
                            question: question,
                            displayNumber: index + 1,
                            isDark: isDark,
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

class _FilterCheckboxTile extends StatelessWidget {
  const _FilterCheckboxTile({
    required this.label,
    required this.value,
    required this.onChanged,
  });

  final String label;
  final bool value;
  final ValueChanged<bool?> onChanged;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onChanged(!value),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        child: Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: AppTextStyle.medium14(
                  color: const Color(0xff16181D),
                  size: 15,
                ),
              ),
            ),
            SizedBox(
              width: 22,
              height: 22,
              child: Checkbox(
                value: value,
                onChanged: onChanged,
                activeColor: const Color(0xff007AFF),
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                visualDensity: VisualDensity.compact,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TestQuestionCard extends StatelessWidget {
  const _TestQuestionCard({
    required this.question,
    required this.displayNumber,
    required this.isDark,
    required this.onTap,
  });

  final BiletQuestion question;
  final int displayNumber;
  final bool isDark;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isDark ? const Color(0xff1C1C1E) : Colors.white,
      borderRadius: BorderRadius.circular(18),
      elevation: isDark ? 0 : 1,
      shadowColor: Colors.black.withValues(alpha: 0.06),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '$displayNumber-savol',
                style: AppTextStyle.bold16(
                  color: isDark ? Colors.white : const Color(0xff16181D),
                ),
              ),
              if (question.imageUrl != null) ...[
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    question.imageUrl!,
                    width: double.infinity,
                    height: 180,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => Container(
                      height: 180,
                      color: const Color(0xffE5E7EB),
                      alignment: Alignment.center,
                      child: const Icon(Icons.broken_image_outlined),
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 12),
              Text(
                question.text,
                style: AppTextStyle.semibold14(
                  color: isDark ? Colors.white : const Color(0xff16181D),
                  size: 15,
                ).copyWith(height: 1.35),
              ),
              const SizedBox(height: 14),
              ...List.generate(question.options.length, (index) {
                final isCorrect = index == question.correctIndex;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: _AnswerOptionTile(
                    index: index,
                    text: question.options[index],
                    isCorrect: isCorrect,
                    isDark: isDark,
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}

class _AnswerOptionTile extends StatelessWidget {
  const _AnswerOptionTile({
    required this.index,
    required this.text,
    required this.isCorrect,
    required this.isDark,
  });

  final int index;
  final String text;
  final bool isCorrect;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final background = isCorrect
        ? const Color(0xff0DA84A)
        : (isDark ? const Color(0xff2C2C2E) : Colors.white);
    final textColor = isCorrect
        ? Colors.white
        : (isDark ? Colors.white : const Color(0xff16181D));
    final border = isCorrect
        ? null
        : Border.all(
            color: isDark
                ? Colors.white.withValues(alpha: 0.12)
                : const Color(0xffE5E7EB),
          );

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(12),
        border: border,
      ),
      child: Text(
        '${index + 1}. $text',
        style: AppTextStyle.medium14(
          color: textColor,
          size: 15,
        ).copyWith(height: 1.3),
      ),
    );
  }
}
