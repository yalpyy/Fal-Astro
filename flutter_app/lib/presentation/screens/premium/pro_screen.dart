import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/services/purchase_service.dart';
import '../../../core/theme/premium_theme.dart';
import '../../router/route_names.dart';

/// Pro üyelik ödeme ekranı. Fiyatlar mağazadan gelir; mağaza anahtarı
/// yoksa örnek fiyat gösterilir ve satın alma kapalı kalır.
class ProScreen extends StatefulWidget {
  const ProScreen({super.key});

  @override
  State<ProScreen> createState() => _ProScreenState();
}

class _ProScreenState extends State<ProScreen> {
  static const _ink = Colors.white;
  static const _benefits = [
    'Her gün kahve falı hakkı',
    'Rüya ve burç uyumu yorumlarında kredi harcama',
    'Ayrıntılı doğum haritası raporu',
    'Reklamsız kullanım',
  ];

  List<StoreOffer> _offers = PurchaseService.sampleSubscriptions;
  int _selected = 0;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    PurchaseService.instance.subscriptions().then((offers) {
      if (mounted && offers.isNotEmpty) setState(() => _offers = offers);
    });
  }

  Future<void> _run(Future<String> Function() action) async {
    setState(() => _busy = true);
    final message = await action();
    if (!mounted) return;
    setState(() => _busy = false);
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final isSample = !PurchaseService.instance.isAvailable;
    return Scaffold(
      backgroundColor: PremiumColors.backgroundDark,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: IconButton(
                padding: EdgeInsets.zero,
                alignment: Alignment.centerLeft,
                tooltip: 'Kapat',
                icon: const Icon(Icons.close, color: _ink, size: 28),
                onPressed: () => context.canPop()
                    ? context.pop()
                    : context.goNamed(RouteNames.home),
              ),
            ),
            ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: AspectRatio(
                aspectRatio: 2,
                child: Image.asset('assets/images/kahve.jpg', fit: BoxFit.cover),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Fal Astro Pro',
              style: TextStyle(
                fontFamily: 'Lora',
                color: _ink,
                fontSize: 38,
                height: 1.05,
              ),
            ),
            const SizedBox(height: 16),
            for (final b in _benefits)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.check, color: PremiumColors.premiumGold, size: 22),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        b,
                        style: const TextStyle(
                          color: _ink,
                          fontSize: 17,
                          height: 1.3,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            const SizedBox(height: 14),
            for (var i = 0; i < _offers.length; i++) _offer(i),
            const SizedBox(height: 8),
            FilledButton(
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(58),
                backgroundColor: PremiumColors.primaryPurpleDark,
                foregroundColor: Colors.white,
                textStyle: const TextStyle(
                  fontFamily: 'Figtree',
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                ),
              ),
              onPressed: _busy
                  ? null
                  : () => _run(
                        () => PurchaseService.instance.buy(_offers[_selected]),
                      ),
              child: const Text('Pro üye ol'),
            ),
            const SizedBox(height: 12),
            Text(
              isSample
                  ? 'Örnek fiyatlardır, mağaza bağlanınca gerçek fiyatlar görünür.'
                  : 'Üyelik dönem sonunda aynı fiyatla yenilenir. İstediğin zaman mağaza hesabından iptal edebilirsin.',
              style: const TextStyle(color: _ink, fontSize: 13, height: 1.4),
            ),
            Wrap(
              spacing: 4,
              children: [
                _link('Satın alımı geri yükle',
                    () => _run(PurchaseService.instance.restore)),
                _link('Koşullar',
                    () => context.pushNamed(RouteNames.termsOfService)),
                _link('Gizlilik',
                    () => context.pushNamed(RouteNames.privacyPolicy)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _link(String text, VoidCallback onTap) => TextButton(
        onPressed: _busy ? null : onTap,
        style: TextButton.styleFrom(
          foregroundColor: _ink,
          padding: const EdgeInsets.only(right: 12),
        ),
        child: Text(
          text,
          style: const TextStyle(decoration: TextDecoration.underline),
        ),
      );

  Widget _offer(int i) {
    final offer = _offers[i];
    final on = i == _selected;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Material(
        color: on ? PremiumColors.cardElevated : Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(
            color: on ? PremiumColors.premiumGold : PremiumColors.borderSubtle,
            width: on ? 2.5 : 1.5,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => setState(() => _selected = i),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
            child: Row(
              children: [
                Icon(
                  on ? Icons.radio_button_checked : Icons.radio_button_off,
                  color: on ? PremiumColors.premiumGold : _ink,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    offer.title,
                    style: const TextStyle(
                      color: _ink,
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                Text(
                  offer.price,
                  style: const TextStyle(color: _ink, fontSize: 17),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
