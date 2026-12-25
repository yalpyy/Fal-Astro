import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/theme/premium_theme.dart';
import '../../../data/models/tarot_card.dart';

/// Günlük üç kartlık tarot. Seçilen kartlar gün boyunca aynı kalır.
class DailyTarotScreen extends StatefulWidget {
  const DailyTarotScreen({super.key});

  @override
  State<DailyTarotScreen> createState() => _DailyTarotScreenState();
}

class _DailyTarotScreenState extends State<DailyTarotScreen> {
  static const _key = 'daily_tarot';
  static const _positions = ['Dün', 'Bugün', 'Yarın'];

  /// Kart sırası; ters gelen kartlar eksi değerle (-1 - sıra) tutulur
  List<int> _picked = [];
  late final List<int> _deck;

  String get _today {
    final n = DateTime.now();
    return '${n.year}-${n.month}-${n.day}';
  }

  @override
  void initState() {
    super.initState();
    final random = Random();
    _deck = List.generate(
      tarotDeck.length,
      (i) => random.nextInt(10) < 3 ? -1 - i : i,
    )..shuffle(random);
    _restore();
  }

  Future<void> _restore() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList(_key);
    if (saved == null || saved.length != 4 || saved.first != _today) return;
    final cards = saved.skip(1).map(int.tryParse).whereType<int>().toList();
    if (mounted && cards.length == 3 && _picked.isEmpty) {
      setState(() => _picked = cards);
    }
  }

  Future<void> _pick(int card) async {
    if (_picked.length == 3 || _picked.contains(card)) return;
    setState(() => _picked = [..._picked, card]);
    if (_picked.length == 3) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setStringList(_key, [_today, ..._picked.map((c) => '$c')]);
    }
  }

  @override
  Widget build(BuildContext context) {
    final done = _picked.length == 3;
    return Scaffold(
      backgroundColor: PremiumColors.backgroundDark,
      appBar: AppBar(title: const Text('Günlük tarot')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 32),
        children: [
          Text(
            done
                ? 'Bugünün kartları bunlar. Yarın yeni bir açılım seni bekliyor.'
                : 'Aklından bir soru geçir ve desteden üç kart seç.',
            style: const TextStyle(
              color: PremiumColors.textSecondary,
              fontSize: 16,
              height: 1.45,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              for (var i = 0; i < 3; i++) ...[
                if (i > 0) const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    children: [
                      AspectRatio(
                        aspectRatio: 5 / 8,
                        child: i < _picked.length
                            ? _CardFace(value: _picked[i])
                            : DecoratedBox(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: PremiumColors.borderSubtle,
                                    width: 2,
                                  ),
                                ),
                              ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        _positions[i],
                        style: const TextStyle(
                          color: PremiumColors.textPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 28),
          if (done)
            for (var i = 0; i < 3; i++) _meaning(i)
          else
            _fan(),
        ],
      ),
    );
  }

  Widget _meaning(int i) {
    final reversed = _picked[i] < 0;
    final card = tarotDeck[reversed ? -1 - _picked[i] : _picked[i]];
    final text = reversed ? card.reversed : card.upright;
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${_positions[i]}: ${card.name}${reversed ? ' (ters)' : ''}',
            style: const TextStyle(
              fontFamily: 'Lora',
              fontSize: 23,
              color: PremiumColors.primaryPurpleLight,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '${text[0] == 'i' ? 'İ' : text[0].toUpperCase()}${text.substring(1)}.',
            style: const TextStyle(
              color: PremiumColors.textPrimary,
              fontSize: 16,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _fan() {
    return LayoutBuilder(
      builder: (context, box) {
        const perRow = 11;
        const width = 62.0;
        const height = 99.0;
        final step = (box.maxWidth - width) / (perRow - 1);
        return SizedBox(
          height: height * 2 + 14,
          child: Stack(
            children: [
              for (var i = 0; i < _deck.length; i++)
                if (!_picked.contains(_deck[i]))
                  Positioned(
                    left: (i % perRow) * step,
                    top: (i ~/ perRow) * (height + 14),
                    width: width,
                    height: height,
                    child: Semantics(
                      button: true,
                      label: '${i + 1}. kapalı kart',
                      child: GestureDetector(
                        onTap: () => _pick(_deck[i]),
                        child: const _CardBack(),
                      ),
                    ),
                  ),
            ],
          ),
        );
      },
    );
  }
}

class _CardFace extends StatelessWidget {
  final int value;

  const _CardFace({required this.value});

  @override
  Widget build(BuildContext context) {
    final reversed = value < 0;
    final card = tarotDeck[reversed ? -1 - value : value];
    return RotatedBox(
      quarterTurns: reversed ? 2 : 0,
      child: Container(
        padding: const EdgeInsets.all(5),
        decoration: BoxDecoration(
          color: const Color(0xFFFFF8F1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Container(
          decoration: BoxDecoration(
            color: const Color(0xFF2A1D8C),
            borderRadius: BorderRadius.circular(8),
          ),
          padding: const EdgeInsets.fromLTRB(7, 14, 7, 8),
          child: Column(
            children: [
              Expanded(
                child: Container(
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(
                    color: PremiumColors.primaryPurpleLight,
                    borderRadius: BorderRadius.vertical(top: Radius.circular(60)),
                  ),
                  child: Icon(
                    card.icon,
                    size: 42,
                    color: PremiumColors.primaryPurpleDark,
                  ),
                ),
              ),
              const SizedBox(height: 6),
              FittedBox(
                child: Text(
                  card.name,
                  style: const TextStyle(
                    fontFamily: 'Lora',
                    color: Colors.white,
                    fontSize: 15,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CardBack extends StatelessWidget {
  const _CardBack();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF8F1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: PremiumColors.backgroundDark),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: PremiumColors.primaryPurpleDark,
          borderRadius: BorderRadius.circular(5),
        ),
        alignment: Alignment.center,
        child: const Icon(
          Icons.star_rounded,
          color: PremiumColors.primaryPurpleLight,
          size: 24,
        ),
      ),
    );
  }
}
