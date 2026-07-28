import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../risk management/position_sizing.dart';

class PositionSizingQuizPage extends StatefulWidget {
  const PositionSizingQuizPage({Key? key}) : super(key: key);

  @override
  State<PositionSizingQuizPage> createState() => _PositionSizingQuizPageState();
}

class _PositionSizingQuizPageState extends State<PositionSizingQuizPage> {
  final List<_Question> _questions = [
     _Question(
      text: 'What is the main purpose of position sizing?',
      options: [
        'To always use the biggest lot size possible',
        'To control how much you risk on each trade',
        'To make sure every trade is profitable',
        'To impress other traders with big positions',
      ],
      correctIndex: 1,
    ),
    _Question(
      text:
      'If you risk 1% of your account per trade, what does that 1% represent?',
      options: [
        'The leverage you are using',
        'The margin required by the broker',
        'The maximum you are willing to lose if the stop is hit',
        'The spread you will pay on the trade',
      ],
      correctIndex: 2,
    ),
    _Question(
      text:
      'Which combination is most correct for professional position sizing?',
      options: [
        'Fixed lot size on every trade no matter the stop distance',
        'Random lot size depending on how confident you feel',
        'Lot size calculated from account balance, risk percent and stop distance',
        'Using full margin on every high conviction setup',
      ],
      correctIndex: 2,
    ),
    _Question(
      text:
      'You have a 1000 account and want to risk 2 percent. How much money are you risking?',
      options: [
        '10',
        '20',
        '50',
        '200',
      ],
      correctIndex: 1,
    ),
    _Question(
      text:
      'What usually happens if you increase position size a lot after a losing streak with no rules?',
      options: [
        'Risk goes down and emotions get better',
        'You remove drawdown completely',
        'You can easily make one or two trades wipe out many previous wins',
        'Nothing changes as long as your strategy is good',
      ],
      correctIndex: 2,
    ),
    _Question(
      text:
      'Which statement about position sizing is the best mindset?',
      options: [
        'Position size is not important, only entries matter',
        'As long as one trade wins big, sizing does not matter',
        'Position size is part of risk management and must be consistent',
        'You should only think about position size when you are losing',
      ],
      correctIndex: 2,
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

  static const _bestKey = 'position_sizing_best_score';
  static const _lastScoreKey = 'position_sizing_last_score';
  static const _lastTakenKey = 'position_sizing_last_taken';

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
      );
    }

    _loadStats();
  }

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
          'Position Sizing Quiz',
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
          'You scored $_score / $total.\nYou have a solid grasp of how Position Sizing works.';
    } else if (percentage >= 50) {
      title = 'Decent start';
      subtitle =
          'You scored $_score / $total.\nYou understand the basics, but you can tighten up a few things.';
    } else {
      title = 'Keep studying';
      subtitle =
          'You scored $_score / $total.\nReview the Position Sizing lesson again and retake the quiz.';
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
                              pageBuilder: (_, __, ___) => const PositionSizingPage(),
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

  _Question({
    required this.text,
    required this.options,
    required this.correctIndex,
  });
}


