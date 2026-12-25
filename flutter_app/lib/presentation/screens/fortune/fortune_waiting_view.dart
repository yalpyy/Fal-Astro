import 'dart:async';
import 'package:flutter/material.dart';
import '../../../core/theme/premium_theme.dart';

/// Falın açılacağı an: gönderimden 15-30 dakika sonra. Kimlikten türetildiği
/// için aynı fal her ekranda aynı saati gösterir.
DateTime fortuneReadyAt(String readingId, DateTime createdAt) {
  final sum = readingId.codeUnits.fold<int>(0, (a, b) => (a * 31 + b) & 0xFFFF);
  return createdAt.add(Duration(minutes: 15 + sum % 16));
}

/// Fal hazır olana kadar gösterilen bekleme görünümü
class FortuneWaitingView extends StatefulWidget {
  final DateTime readyAt;
  final VoidCallback onReady;

  const FortuneWaitingView({
    super.key,
    required this.readyAt,
    required this.onReady,
  });

  @override
  State<FortuneWaitingView> createState() => _FortuneWaitingViewState();
}

class _FortuneWaitingViewState extends State<FortuneWaitingView> {
  late final Timer _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 15), (_) {
      if (DateTime.now().isBefore(widget.readyAt)) {
        setState(() {});
      } else {
        _timer.cancel();
        widget.onReady();
      }
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final left = widget.readyAt.difference(DateTime.now()).inMinutes + 1;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(28),
                  child: Image.asset('assets/images/kahve.jpg'),
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Falın demleniyor',
              style: TextStyle(
                fontFamily: 'Lora',
                fontSize: 40,
                height: 1.05,
                color: PremiumColors.textPrimary,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'Yaklaşık $left dakika sonra hazır. Beklemene gerek yok, hazır olunca bildirim göndeririz.',
              style: const TextStyle(
                fontSize: 17,
                height: 1.45,
                color: PremiumColors.textSecondary,
              ),
            ),
            const SizedBox(height: 24),
            FilledButton(
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(54),
                backgroundColor: PremiumColors.primaryPurpleDark,
                foregroundColor: Colors.white,
              ),
              onPressed: () => Navigator.of(context).maybePop(),
              child: const Text('Tamam'),
            ),
          ],
        ),
      ),
    );
  }
}
