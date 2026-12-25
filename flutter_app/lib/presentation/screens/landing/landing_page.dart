import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/premium_theme.dart';
import '../../router/route_names.dart';
import '../../widgets/common/star_field.dart';

/// Üç sayfalık karşılama
class LandingPage extends StatefulWidget {
  const LandingPage({super.key});

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> {
  static const _pages = [
    ('hero', 'Kahveni iç, fincanını kapat', 'Fotoğrafını gönder, falın demlensin. Hazır olunca haber veririz.'),
    ('tarot', 'Her güne üç kart', 'Aklından bir soru geçir, desteden seç. Kartların gün boyu seninle.'),
    ('ruya', 'Rüyanda ne gördün?', 'Uyanınca anlat, içindeki işaretleri birlikte okuyalım.'),
  ];

  final _controller = PageController();
  int _page = 0;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Sayfa geçişi takılmasın diye çizimler önceden yüklenir
    for (final p in _pages) {
      precacheImage(AssetImage('assets/images/${p.$1}.jpg'), context);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _next() {
    if (_page == _pages.length - 1) {
      // Hedef ekranı router seçer (giriş, tanışma, ana sayfa ya da admin)
      context.goNamed(RouteNames.auth);
    } else if (MediaQuery.disableAnimationsOf(context)) {
      _controller.jumpToPage(_page + 1);
    } else {
      _controller.nextPage(
        duration: const Duration(milliseconds: 420),
        curve: Curves.easeOutCubic,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PremiumColors.backgroundDark,
      body: Stack(
        children: [
          PageView.builder(
            controller: _controller,
            itemCount: _pages.length,
            onPageChanged: (i) => setState(() => _page = i),
            itemBuilder: (context, i) => _IntroPage(page: _pages[i]),
          ),
          const Positioned.fill(child: StarField()),
          SafeArea(
            child: Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 0, 24, 20),
                child: Row(
                  children: [
                    for (var i = 0; i < _pages.length; i++)
                      AnimatedContainer(
                        duration: PremiumDurations.normal,
                        margin: const EdgeInsets.only(right: 7),
                        width: i == _page ? 26 : 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: i == _page
                              ? PremiumColors.premiumGold
                              : PremiumColors.borderSubtle,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    const Spacer(),
                    FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: PremiumColors.premiumGold,
                        foregroundColor: PremiumColors.backgroundDark,
                        minimumSize: const Size(132, 56),
                        shape: const StadiumBorder(),
                        textStyle: const TextStyle(
                          fontFamily: 'Figtree',
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      onPressed: _next,
                      child: Text(_page == _pages.length - 1 ? 'Başla' : 'Devam'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _IntroPage extends StatelessWidget {
  final (String, String, String) page;

  const _IntroPage({required this.page});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.asset('assets/images/${page.$1}.jpg', fit: BoxFit.cover),
              const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment(0, .55),
                    end: Alignment.bottomCenter,
                    colors: [Color(0x00120A38), Color(0xFF120A38)],
                  ),
                ),
              ),
            ],
          ),
        ),
        SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 12, 24, 108),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  page.$2,
                  style: const TextStyle(
                    fontFamily: 'Lora',
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                    fontSize: 36,
                    height: 1.12,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  page.$3,
                  style: const TextStyle(
                    color: PremiumColors.textSecondary,
                    fontSize: 17,
                    height: 1.45,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
