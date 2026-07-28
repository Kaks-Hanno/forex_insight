import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../risk management/taking_partials.dart';

class TakingPartialsQuizPage extends StatefulWidget {
  const TakingPartialsQuizPage({Key? key}) : super(key: key);

  @override
  State<TakingPartialsQuizPage> createState() => _TakingPartialsQuizPageState();
}

class _TakingPartialsQuizPageState extends State<TakingPartialsQuizPage> {
  final List<_Question> _questions = [
    _Question(
      text:
      '1. What does "taking partials" usually mean in trade management?',
      options: [
        'Closing the entire position at once when price moves a little in profit',
        'Closing a portion of the position at planned levels as price moves in your favor',
        'Moving stop loss to break-even as soon as the trade is placed',
        'Opening multiple trades on different pairs at the same time',
      ],
      correctIndex: 1,
      explanation:
      'Taking partials means scaling out of your position in stages as price moves in your favor, '
          'locking some profit while keeping some size running.',
    ),
    _Question(
      text:
      '2. Why do many traders take a first partial around 1R (1x risk)?',
      options: [
        'To double their account immediately',
        'To gamble with the rest of the position',
        'To cover or reduce initial risk and lock in early profit',
        'Because broker rules require closing at 1R',
      ],
      correctIndex: 2,
      explanation:
      'Taking a partial at 1R is often used to cover the risk on the trade and reduce emotional pressure.',
    ),
    _Question(
      text:
      '3. How can taking partials help with trading psychology?',
      options: [
        'It makes you ignore your trading plan completely',
        'It reduces emotional pressure because some profit is secured',
        'It guarantees every trade becomes a winner',
        'It removes the need for a stop loss',
      ],
      correctIndex: 1,
      explanation:
      'Once part of the profit is locked in, it is mentally easier to hold the remaining position according to your plan.',
    ),
    _Question(
      text:
      '4. Which of the following is a sensible partial-taking plan?',
      options: [
        'Randomly close different lot sizes on every candle',
        'Close 90–100% at the first tiny move in profit',
        'Pre-plan partials at key structure levels or R multiples',
        'Never take partials and always hold full size no matter what',
      ],
      correctIndex: 2,
      explanation:
      'Strong plans define partials ahead of time, often at structure levels, R multiples (1R, 2R), or HTF zones.',
    ),
    _Question(
      text:
      '5. What is a common mistake when taking partial profits?',
      options: [
        'Never moving stop loss',
        'Closing too much size on the first partial and leaving almost nothing to run',
        'Leaving a runner towards higher timeframe targets',
        'Taking partials at pre-marked areas',
      ],
      correctIndex: 1,
      explanation:
      'If you close almost everything on the first partial, you remove the benefit of having a runner for big moves.',
    ),
    _Question(
      text:
      '6. In an uptrend trade, where is a logical place to take a partial?',
      options: [
        'Directly into a major resistance or previous high',
        'Right at entry before the candle closes',
        'Exactly at the stop loss level',
        'At any random price with no context',
      ],
      correctIndex: 0,
      explanation:
      'Major resistance or previous highs are common areas to take partial profit because they can cause reactions or reversals.',
    ),
    _Question(
      text:
      '7. How should partial-taking be handled in a serious trading plan?',
      options: [
        'It should be written down and defined before entering trades',
        'It should be decided on the spot based on emotions',
        'It should change every trade without any rules',
        'It should never be used because it is "not smart money"',
      ],
      correctIndex: 0,
      explanation:
      'A consistent plan includes when and how to take partials, so you are not making emotional decisions mid-trade.',
    ),
    _Question(
      text:
      '8. After taking partials, what often happens to your remaining position size?',
      options: [
        'It increases automatically',
        'It stays the same as the original size',
        'It becomes smaller, reducing risk exposure',
        'It is fully closed by the broker',
      ],
      correctIndex: 2,
      explanation:
      'Taking partials reduces the remaining position size, which lowers risk and emotional pressure on the trade.',
    ),
  ];

  int _currentIndex = 0;
  int _score = 0;
  int? _selectedIndex;
  bool _quizFinished = false;

  int _bestScore = 0;
  int? _lastScore;
  String? _lastTakenAt;
  bool _loadingPrefs = true;

  static const _bestKey = 'partials_best_score';
  static const _lastScoreKey = 'partials_last_score';
  static const _lastTakenKey = 'partials_last_taken';

  @override
  void initState() {
  super.initState();

  _questions.shuffle();

  for (int i = 0; i < _questions.length; i++) {
    final q = _questions[i];
    final correctAnswer = q.options[q.correctIndex];

    final shuffledOptions = List<String>.from(q.options)..shuffle();
    final newCorrectIndex = shuffledOptions.indexOf(correctAnswer);

    _questions[i] = _Question(
      text: q.text,
      options: shuffledOptions,
      correctIndex: newCorrectIndex,
      explanation: q.explanation,
    );
  }

  _loadStats();
} // ✅ THIS CLOSING BRACE MUST EXIST



  Future<void> _loadStats() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _bestScore = prefs.getInt(_bestKey) ?? 0;
      _lastScore = prefs.getInt(_lastScoreKey);
      _lastTakenAt = prefs.getString(_lastTakenKey);
      _loadingPrefs = false;
    });
  }

  Future<void> _saveResult() async {
    final prefs = await SharedPreferences.getInstance();
    final total = _questions.length;

    final isNewBest = _score > _bestScore;
    if (isNewBest) {
      _bestScore = _score;
      await prefs.setInt(_bestKey, _score);
    }

    _lastScore = _score;
    final now = DateTime.now();
    _lastTakenAt =
        '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} '
        '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}';

    await prefs.setInt(_lastScoreKey, _score);
    await prefs.setString(_lastTakenKey, _lastTakenAt!);

    setState(() {});

    _showResultDialog(total: total, isNewBest: isNewBest);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final primary = Colors.greenAccent;
    final total = _questions.length;
    final currentQuestion = _questions[_currentIndex];
    final progress = (_currentIndex + 1) / total;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        title: const Text(
          'Taking Partials Quiz',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            letterSpacing: 0.3,
          ),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF020617) : const Color(0xFFF3F4F6),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      'Question ${_currentIndex + 1} of $total',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const Spacer(),
                    if (!_loadingPrefs)
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            'Score: $_score',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: primary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            'Best: $_bestScore',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.textTheme.bodySmall?.color
                                  ?.withOpacity(0.75),
                            ),
                          ),
                        ],
                      )
                    else
                      Text(
                        'Score: $_score',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(999),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 6,
                    backgroundColor: isDark ? Colors.white10 : Colors.black12,
                    valueColor: AlwaysStoppedAnimation<Color>(primary),
                  ),
                ),
                if (_lastScore != null && _lastTakenAt != null) ...[
                  const SizedBox(height: 10),
                  Text(
                    'Last attempt: $_lastScore / $total on $_lastTakenAt',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.textTheme.bodySmall?.color?.withOpacity(0.75),
                    ),
                  ),
                ],
                const SizedBox(height: 16),
                Container(
                  width: double.infinity,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    color: isDark ? const Color(0xFF020617) : Colors.white,
                    border: Border.all(
                      color: isDark
                          ? Colors.white.withOpacity(0.06)
                          : Colors.black.withOpacity(0.06),
                    ),
                  ),
                  child: Text(
                    currentQuestion.text,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      height: 1.4,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: ListView.separated(
                    itemCount: currentQuestion.options.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final optionText = currentQuestion.options[index];
                      final isSelected = _selectedIndex == index;

                      return _OptionTile(
                        text: optionText,
                        index: index,
                        isSelected: isSelected,
                        onTap: () {
                          if (_quizFinished) return;
                          setState(() {
                            _selectedIndex = index;
                          });
                        },
                      );
                    },
                  ),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _quizFinished ? null : _onNextPressed,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _selectedIndex == null
                          ? theme.disabledColor.withOpacity(0.5)
                          : primary,
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      _currentIndex == total - 1 ? 'Finish Quiz' : 'Next Question',
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                        color: Colors.black,
                      ),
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

  void _onNextPressed() {
    if (_selectedIndex == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select an answer before continuing.'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    final currentQuestion = _questions[_currentIndex];

    if (_selectedIndex == currentQuestion.correctIndex) {
      _score++;
    }

    if (_currentIndex < _questions.length - 1) {
      setState(() {
        _currentIndex++;
        _selectedIndex = null;
      });
    } else {
      setState(() {
        _quizFinished = true;
      });
      _saveResult();
    }
  }

  void _showResultDialog({required int total, required bool isNewBest}) {
    final theme = Theme.of(context);
    final primary = Colors.greenAccent;
    final percentage = (_score / total) * 100;

    String title;
    String subtitle;

    if (percentage >= 80) {
      title = 'Strong understanding';
      subtitle =
          'You scored $_score / $total.\nYou have a solid grasp of how Taking Partials works.';
    } else if (percentage >= 50) {
      title = 'Decent start';
      subtitle =
          'You scored $_score / $total.\nYou understand the basics, but you can tighten up a few things.';
    } else {
      title = 'Keep studying';
      subtitle =
          'You scored $_score / $total.\nReview the Taking Partials lesson again and retake the quiz.';
    }

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        final isDark = theme.brightness == Brightness.dark;
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.symmetric(horizontal: 24),
          child: Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: isDark
                    ? const [Color(0xFF020617), Color(0xFF020817)]
                    : const [Color(0xFFFFFFFF), Color(0xFFF3F4FF)],
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.55),
                  blurRadius: 26,
                  offset: const Offset(0, 18),
                ),
              ],
              border: Border.all(
                color: primary.withOpacity(0.35),
                width: 1.3,
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  isNewBest
                      ? Icons.emoji_events_rounded
                      : Icons.check_circle_rounded,
                  size: 38,
                  color: primary,
                ),
                const SizedBox(height: 10),
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  subtitle,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(height: 1.4),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color: primary.withOpacity(0.08),
                  ),
                  child: Column(
                    children: [
                      Text(
                        'This attempt: $_score / $total',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Best score: $_bestScore / $total',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.textTheme.bodySmall?.color?.withOpacity(0.8),
                        ),
                      ),
                      if (_lastTakenAt != null) ...[
                        const SizedBox(height: 2),
                        Text(
                          'Last taken: $_lastTakenAt',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.textTheme.bodySmall?.color?.withOpacity(0.7),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            PageRouteBuilder(
                              pageBuilder: (_, __, ___) => const TakingPartialsPage(),
                              transitionDuration: const Duration(milliseconds: 400),
                              transitionsBuilder: (_, animation, __, child) {
                                const begin = Offset(-1.0, 0.0); // from left
                                const end = Offset.zero;
                                final tween = Tween(begin: begin, end: end)
                                    .chain(CurveTween(curve: Curves.easeInOut));
                                return SlideTransition(
                                  position: animation.drive(tween),
                                  child: child,
                                );
                              },
                            ),
                          );
                        },
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(
                            color: primary.withOpacity(0.5),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text('Close'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                          setState(() {
                            _questions.shuffle();
                            for (int i = 0; i < _questions.length; i++) {
                              final q = _questions[i];
                              final correctAnswer = q.options[q.correctIndex];

                              final shuffledOptions = List<String>.from(q.options)..shuffle();
                              final newCorrectIndex = shuffledOptions.indexOf(correctAnswer);

_questions[i] = _Question(
  text: q.text,
  options: shuffledOptions,
  correctIndex: newCorrectIndex,
  explanation: q.explanation, // ✅ ADD THIS
);

                            }
                            _currentIndex = 0;
                            _score = 0;
                            _selectedIndex = null;
                            _quizFinished = false;
                          });
                        },
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text('Retake quiz'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _OptionTile extends StatelessWidget {
  final String text;
  final int index;
  final bool isSelected;
  final VoidCallback onTap;

  const _OptionTile({
    Key? key,
    required this.text,
    required this.index,
    required this.isSelected,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final primary = Colors.greenAccent;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Ink(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: isSelected
              ? (isDark ? primary.withOpacity(0.16) : primary.withOpacity(0.10))
              : (isDark ? Colors.white.withOpacity(0.02) : Colors.white),
          border: Border.all(
            color: isSelected
                ? primary
                : (isDark ? Colors.white.withOpacity(0.08) : Colors.black.withOpacity(0.08)),
            width: isSelected ? 1.4 : 1.0,
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 24,
              height: 24,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected
                    ? primary
                    : (isDark ? Colors.white.withOpacity(0.06) : Colors.black.withOpacity(0.04)),
              ),
              child: Text(
                String.fromCharCode(65 + index),
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: isSelected ? Colors.white : null,
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                text,
                style: theme.textTheme.bodyMedium?.copyWith(height: 1.4),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Question {
  final String text;
  final List<String> options;
  final int correctIndex;
  final String explanation; // ✅ ADD

  _Question({
    required this.text,
    required this.options,
    required this.correctIndex,
    required this.explanation, // ✅ ADD
  });
}



