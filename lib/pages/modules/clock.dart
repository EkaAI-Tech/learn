// ignore_for_file: library_private_types_in_public_api

import 'dart:math';

import 'package:flutter/material.dart';
import 'package:learn/widgets/language_button.dart';
// intl (re-exported by easy_localization) has its own TextDirection; use Flutter's.
import 'package:easy_localization/easy_localization.dart' hide TextDirection;
import 'package:learn/utils/localization.dart';
import 'package:learn/utils/functions.dart';

/// Difficulty levels offered in this app, as minute steps:
/// 30 = o'clock & half past, 15 = quarters, 5 = every 5 minutes.
const List<int> kClockLevels = [30, 15, 5];

// ---------------------------------------------------------------------------
// Time helpers
// ---------------------------------------------------------------------------

/// A time on a 12-hour clock face. [minute] is always a multiple of 5.
class ClockTime {
  final int hour; // 1..12
  final int minute; // 0..55

  const ClockTime(this.hour, this.minute);

  /// Handles minute == 60 (rounded up while dragging) -> next hour.
  factory ClockTime.normalized(int hour, int minute) {
    var h = hour, m = minute;
    while (m >= 60) {
      m -= 60;
      h = h % 12 + 1;
    }
    return ClockTime(h, m);
  }

  factory ClockTime.random(int step, Random rnd) =>
      ClockTime(rnd.nextInt(12) + 1, rnd.nextInt(60 ~/ step) * step);

  factory ClockTime.now(int step) {
    final now = DateTime.now();
    final h = now.hour % 12 == 0 ? 12 : now.hour % 12;
    return ClockTime(h, (now.minute ~/ step) * step);
  }

  /// "3:05" (Western digits in English, ٣:٠٥ in Arabic).
  String get digital =>
      localizeDigits('$hour:${minute.toString().padLeft(2, '0')}');

  /// Spoken/written phrase, e.g. "quarter past 3" / "الساعة الثالثة والربع".
  String get phrase {
    String hourName(int h) => 'clock.hour.$h'.tr();
    return 'clock.phrase.m$minute'.tr(namedArgs: {
      'h': hourName(hour),
      'next': hourName(hour % 12 + 1),
    });
  }

  @override
  bool operator ==(Object other) =>
      other is ClockTime && other.hour == hour && other.minute == minute;

  @override
  int get hashCode => hour * 100 + minute;
}

void _say(String text) => AppFunctions().readName(text);

// ---------------------------------------------------------------------------
// Page
// ---------------------------------------------------------------------------

class ClockPage extends StatefulWidget {
  const ClockPage({super.key});

  @override
  State<ClockPage> createState() => _ClockPageState();
}

class _ClockPageState extends State<ClockPage> {
  int _step = kClockLevels.first;

  String _levelName(int step) {
    switch (step) {
      case 30:
        return 'clock.level_easy'.tr();
      case 15:
        return 'clock.level_medium'.tr();
      default:
        return 'clock.level_hard'.tr();
    }
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          actions: const [LanguageButton()],
          title: Text(
            'titles.clock'.tr(),
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          bottom: TabBar(
            isScrollable: true,
            tabs: [
              Tab(icon: const Icon(Icons.touch_app), text: 'clock.tab_learn'.tr()),
              Tab(icon: const Icon(Icons.quiz), text: 'clock.tab_quiz'.tr()),
              Tab(icon: const Icon(Icons.pan_tool_alt), text: 'clock.tab_set'.tr()),
            ],
          ),
        ),
        body: Column(
          children: [
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              alignment: WrapAlignment.center,
              children: [
                for (final step in kClockLevels)
                  ChoiceChip(
                    label: Text(_levelName(step)),
                    selected: _step == step,
                    onSelected: (_) => setState(() => _step = step),
                  ),
              ],
            ),
            Expanded(
              child: TabBarView(
                children: [
                  _LearnTab(key: ValueKey('learn$_step'), step: _step),
                  _QuizTab(key: ValueKey('quiz$_step'), step: _step),
                  _SetTab(key: ValueKey('set$_step'), step: _step),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Tab 1: Learn - drag the hands, hear the time
// ---------------------------------------------------------------------------

class _LearnTab extends StatefulWidget {
  final int step;
  const _LearnTab({super.key, required this.step});

  @override
  State<_LearnTab> createState() => _LearnTabState();
}

class _LearnTabState extends State<_LearnTab> {
  ClockTime _time = const ClockTime(3, 0);

  void _setTime(ClockTime t, {bool speak = false}) {
    setState(() => _time = t);
    if (speak) _say(t.phrase);
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Text('clock.drag_hint'.tr(),
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16)),
          const SizedBox(height: 12),
          InteractiveClock(
            time: _time,
            step: widget.step,
            onChanged: _setTime,
            onDragEnd: () => _say(_time.phrase),
          ),
          const SizedBox(height: 12),
          const _HandsLegend(),
          const SizedBox(height: 12),
          _TimeReadout(time: _time),
          const SizedBox(height: 12),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 8,
            runSpacing: 8,
            children: [
              IconButton.filledTonal(
                tooltip: 'clock.hour_back'.tr(),
                icon: const Icon(Icons.arrow_back),
                onPressed: () => _setTime(
                    ClockTime((_time.hour + 10) % 12 + 1, _time.minute),
                    speak: true),
              ),
              IconButton.filled(
                tooltip: 'common.play_sound'.tr(),
                icon: const Icon(Icons.volume_up),
                onPressed: () => _say(_time.phrase),
              ),
              IconButton.filledTonal(
                tooltip: 'clock.hour_forward'.tr(),
                icon: const Icon(Icons.arrow_forward),
                onPressed: () => _setTime(
                    ClockTime(_time.hour % 12 + 1, _time.minute),
                    speak: true),
              ),
              OutlinedButton.icon(
                icon: const Icon(Icons.access_time),
                label: Text('clock.now'.tr()),
                onPressed: () =>
                    _setTime(ClockTime.now(widget.step), speak: true),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Tab 2: What time is it? - pick the right answer
// ---------------------------------------------------------------------------

class _QuizTab extends StatefulWidget {
  final int step;
  const _QuizTab({super.key, required this.step});

  @override
  State<_QuizTab> createState() => _QuizTabState();
}

class _QuizTabState extends State<_QuizTab> {
  final Random _rnd = Random();
  late ClockTime _answer;
  late List<ClockTime> _options;
  ClockTime? _picked;
  int _score = 0;
  int _asked = 0;

  @override
  void initState() {
    super.initState();
    _newQuestion();
  }

  void _newQuestion() {
    final answer = ClockTime.random(widget.step, _rnd);
    final options = <ClockTime>{answer};
    while (options.length < 3) {
      options.add(ClockTime.random(widget.step, _rnd));
    }
    setState(() {
      _answer = answer;
      _options = options.toList()..shuffle(_rnd);
      _picked = null;
    });
  }

  void _pick(ClockTime t) {
    if (_picked != null) return;
    setState(() {
      _picked = t;
      _asked++;
      if (t == _answer) _score++;
    });
    _say(t == _answer
        ? '${'common.correct'.tr()} ${_answer.phrase}'
        : '${'common.wrong'.tr()} ${_answer.phrase}');
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Text(
            'clock.score'.tr(namedArgs: {
              'score': localizeDigits(_score),
              'total': localizeDigits(_asked),
            }),
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          Text('clock.tab_quiz'.tr(),
              style:
                  const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          InteractiveClock(time: _answer, step: widget.step),
          const SizedBox(height: 16),
          for (final option in _options)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: _AnswerButton(
                time: option,
                state: _picked == null
                    ? _AnswerState.idle
                    : option == _answer
                        ? _AnswerState.correct
                        : option == _picked
                            ? _AnswerState.wrong
                            : _AnswerState.idle,
                onTap: () => _pick(option),
              ),
            ),
          const SizedBox(height: 8),
          if (_picked != null)
            ElevatedButton.icon(
              icon: const Icon(Icons.navigate_next),
              label: Text('common.next'.tr()),
              onPressed: _newQuestion,
            ),
        ],
      ),
    );
  }
}

enum _AnswerState { idle, correct, wrong }

class _AnswerButton extends StatelessWidget {
  final ClockTime time;
  final _AnswerState state;
  final VoidCallback onTap;

  const _AnswerButton(
      {required this.time, required this.state, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final color = switch (state) {
      _AnswerState.correct => Colors.green.shade300,
      _AnswerState.wrong => Colors.red.shade300,
      _AnswerState.idle => Colors.lightBlue.shade100,
    };
    return Material(
      color: color,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Container(
          width: 320,
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
          child: Row(
            children: [
              Directionality(
                textDirection: TextDirection.ltr,
                child: Text(time.digital,
                    style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(time.phrase,
                    style:
                        const TextStyle(fontSize: 16, color: Colors.black87)),
              ),
              IconButton(
                icon: const Icon(Icons.volume_up, color: Colors.black54),
                onPressed: () => _say(time.phrase),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Tab 3: Set the clock - move the hands to the asked time
// ---------------------------------------------------------------------------

class _SetTab extends StatefulWidget {
  final int step;
  const _SetTab({super.key, required this.step});

  @override
  State<_SetTab> createState() => _SetTabState();
}

class _SetTabState extends State<_SetTab> {
  final Random _rnd = Random();
  late ClockTime _target;
  ClockTime _time = const ClockTime(12, 0);
  bool? _correct;
  int _score = 0;

  @override
  void initState() {
    super.initState();
    _newTarget();
  }

  void _newTarget() {
    var t = ClockTime.random(widget.step, _rnd);
    while (t == const ClockTime(12, 0)) {
      t = ClockTime.random(widget.step, _rnd);
    }
    setState(() {
      _target = t;
      _time = const ClockTime(12, 0);
      _correct = null;
    });
    _say(t.phrase);
  }

  void _check() {
    final ok = _time == _target;
    setState(() {
      _correct = ok;
      if (ok) _score++;
    });
    _say(ok ? 'common.correct'.tr() : 'clock.try_again'.tr());
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Text(
            'clock.stars'.tr(namedArgs: {'score': localizeDigits(_score)}),
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          Text('clock.set_prompt'.tr(), style: const TextStyle(fontSize: 18)),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Flexible(
                child: Text(
                  _target.phrase,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                      fontSize: 24, fontWeight: FontWeight.bold),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.volume_up),
                onPressed: () => _say(_target.phrase),
              ),
            ],
          ),
          Directionality(
            textDirection: TextDirection.ltr,
            child: Text(_target.digital,
                style: TextStyle(
                    fontSize: 22, color: Theme.of(context).hintColor)),
          ),
          const SizedBox(height: 12),
          InteractiveClock(
            time: _time,
            step: widget.step,
            onChanged: (t) => setState(() {
              _time = t;
              _correct = null;
            }),
          ),
          const SizedBox(height: 12),
          const _HandsLegend(),
          const SizedBox(height: 12),
          if (_correct != null)
            Text(
              _correct! ? 'common.correct'.tr() : 'clock.try_again'.tr(),
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: _correct! ? Colors.green : Colors.red,
              ),
            ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 12,
            alignment: WrapAlignment.center,
            children: [
              ElevatedButton.icon(
                icon: const Icon(Icons.check_circle),
                label: Text('clock.check'.tr()),
                onPressed: _check,
              ),
              if (_correct == true)
                ElevatedButton.icon(
                  icon: const Icon(Icons.navigate_next),
                  label: Text('common.next'.tr()),
                  onPressed: _newTarget,
                ),
            ],
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Shared widgets
// ---------------------------------------------------------------------------

const Color _hourHandColor = Color(0xFF3949AB); // indigo
const Color _minuteHandColor = Color(0xFFE53935); // red

class _HandsLegend extends StatelessWidget {
  const _HandsLegend();

  @override
  Widget build(BuildContext context) {
    Widget item(Color c, double w, String text) => Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
                width: w,
                height: 8,
                decoration: BoxDecoration(
                    color: c, borderRadius: BorderRadius.circular(4))),
            const SizedBox(width: 6),
            Text(text, style: const TextStyle(fontSize: 15)),
          ],
        );
    return Wrap(
      spacing: 20,
      runSpacing: 6,
      alignment: WrapAlignment.center,
      children: [
        item(_hourHandColor, 22, 'clock.hour_hand'.tr()),
        item(_minuteHandColor, 38, 'clock.minute_hand'.tr()),
      ],
    );
  }
}

class _TimeReadout extends StatelessWidget {
  final ClockTime time;
  const _TimeReadout({required this.time});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Directionality(
          textDirection: TextDirection.ltr,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.black87,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              time.digital,
              style: const TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                color: Colors.lightGreenAccent,
                letterSpacing: 2,
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          time.phrase,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}

/// A big, friendly analog clock. When [onChanged] is set the child can drag
/// the long (minute) hand around; the short (hour) hand follows, and passing
/// 12 moves to the next / previous hour.
class InteractiveClock extends StatefulWidget {
  final ClockTime time;
  final int step;
  final ValueChanged<ClockTime>? onChanged;
  final VoidCallback? onDragEnd;

  const InteractiveClock({
    super.key,
    required this.time,
    required this.step,
    this.onChanged,
    this.onDragEnd,
  });

  @override
  State<InteractiveClock> createState() => _InteractiveClockState();
}

class _InteractiveClockState extends State<InteractiveClock> {
  double? _lastRawMinute;
  late int _hour;

  void _drag(Offset local, double size) {
    final center = Offset(size / 2, size / 2);
    final v = local - center;
    if (v.distance < size * 0.08) return; // too close to the middle
    var angle = atan2(v.dx, -v.dy); // 0 at 12 o'clock, clockwise
    if (angle < 0) angle += 2 * pi;
    final raw = angle / (2 * pi) * 60;
    final last = _lastRawMinute;
    if (last != null) {
      if (last > 45 && raw < 15) _hour = _hour % 12 + 1; // passed 12 forwards
      if (last < 15 && raw > 45) _hour = (_hour + 10) % 12 + 1; // backwards
    }
    _lastRawMinute = raw;
    final snapped = (raw / widget.step).round() * widget.step;
    final t = ClockTime.normalized(_hour, snapped);
    if (t != widget.time) widget.onChanged!(t);
  }

  @override
  Widget build(BuildContext context) {
    final screen = MediaQuery.of(context).size;
    final size = min(min(screen.width * 0.8, screen.height * 0.42), 380.0);
    final painter = CustomPaint(
      size: Size.square(size),
      painter: _ClockPainter(
        time: widget.time,
        labels: [for (var i = 1; i <= 12; i++) localizeDigits(i)],
      ),
    );
    if (widget.onChanged == null) return painter;
    return GestureDetector(
      onPanStart: (d) {
        _hour = widget.time.hour;
        _lastRawMinute = widget.time.minute.toDouble();
        _drag(d.localPosition, size);
      },
      onPanUpdate: (d) => _drag(d.localPosition, size),
      onPanEnd: (_) {
        _lastRawMinute = null;
        widget.onDragEnd?.call();
      },
      child: painter,
    );
  }
}

class _ClockPainter extends CustomPainter {
  final ClockTime time;
  final List<String> labels; // "1".."12" in the current digits

  _ClockPainter({required this.time, required this.labels});

  static const _rim = [
    Color(0xFFFF7043), Color(0xFFFFCA28), Color(0xFF66BB6A),
    Color(0xFF29B6F6), Color(0xFFAB47BC), Color(0xFFEC407A),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final r = size.width / 2;

    // colourful rim
    final rimRect = Rect.fromCircle(center: c, radius: r * 0.96);
    for (var i = 0; i < 12; i++) {
      canvas.drawArc(
        rimRect,
        -pi / 2 + i * pi / 6 - pi / 12,
        pi / 6,
        false,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = r * 0.08
          ..color = _rim[i % _rim.length],
      );
    }
    // face
    canvas.drawCircle(c, r * 0.92, Paint()..color = const Color(0xFFFFFDF5));

    // ticks
    for (var i = 0; i < 60; i++) {
      final a = i * 2 * pi / 60;
      final big = i % 5 == 0;
      final outer = c + Offset(sin(a), -cos(a)) * r * 0.88;
      final inner = c + Offset(sin(a), -cos(a)) * r * (big ? 0.80 : 0.84);
      canvas.drawLine(
          inner,
          outer,
          Paint()
            ..color = big ? Colors.black87 : Colors.black38
            ..strokeWidth = big ? r * 0.025 : r * 0.01
            ..strokeCap = StrokeCap.round);
    }

    // numbers
    for (var i = 1; i <= 12; i++) {
      final a = i * 2 * pi / 12;
      final pos = c + Offset(sin(a), -cos(a)) * r * 0.66;
      final tp = TextPainter(
        text: TextSpan(
          text: labels[i - 1],
          style: TextStyle(
            fontSize: r * 0.2,
            fontWeight: FontWeight.bold,
            color: _rim[i % _rim.length],
            shadows: const [Shadow(color: Colors.black26, blurRadius: 2)],
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, pos - Offset(tp.width / 2, tp.height / 2));
    }

    // hands
    final hourAngle = ((time.hour % 12) + time.minute / 60) * 2 * pi / 12;
    final minuteAngle = time.minute * 2 * pi / 60;
    void hand(double angle, double length, double width, Color color) {
      final end = c + Offset(sin(angle), -cos(angle)) * r * length;
      canvas.drawLine(
          c,
          end,
          Paint()
            ..color = color
            ..strokeWidth = width
            ..strokeCap = StrokeCap.round);
    }

    hand(hourAngle, 0.45, r * 0.075, _hourHandColor);
    hand(minuteAngle, 0.72, r * 0.05, _minuteHandColor);
    canvas.drawCircle(c, r * 0.06, Paint()..color = Colors.black87);
    canvas.drawCircle(c, r * 0.025, Paint()..color = Colors.amber);
  }

  @override
  bool shouldRepaint(_ClockPainter old) =>
      old.time != time || old.labels.join() != labels.join();
}
