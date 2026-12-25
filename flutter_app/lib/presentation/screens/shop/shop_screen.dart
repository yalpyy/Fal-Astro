import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/premium_theme.dart';
import '../../../core/services/ad_service.dart';
import '../../../core/services/purchase_service.dart';
import '../../providers/auth_provider.dart';
import '../../providers/profile_provider.dart';
import '../../widgets/common/fal_icon.dart';

/// Fal hakkı paketleri; mağaza bağlı değilse örnek liste
final creditOffersProvider = FutureProvider<List<StoreOffer>>((ref) async {
  final offers = await PurchaseService.instance.credits();
  return offers.isEmpty ? PurchaseService.sampleCredits : offers;
});

/// Premium shop screen for purchasing credits
class ShopScreen extends ConsumerWidget {
  const ShopScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final packagesAsync = ref.watch(creditOffersProvider);
    final profileState = ref.watch(profileProvider);
    final currentCredits = profileState.profile?.credits ?? 0;

    return Scaffold(
      backgroundColor: PremiumColors.backgroundDark,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'Fal hakkı al',
          style: TextStyle(
            color: PremiumColors.textPrimary,
            fontFamily: 'Lora',
            fontSize: 26,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: PremiumColors.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(PremiumSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Current credits card with gold glow
            _PremiumCreditsCard(credits: currentCredits),
            const SizedBox(height: PremiumSpacing.xl),

            // How credits work
            _HowCreditsWorkCard(),
            const SizedBox(height: PremiumSpacing.xl),

            // Credit packages
            const Text(
              'Paketler',
              style: TextStyle(
                color: PremiumColors.textPrimary,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: PremiumSpacing.lg),

            packagesAsync.when(
              loading: () => const Center(
                child: CircularProgressIndicator(
                  color: PremiumColors.premiumGold,
                ),
              ),
              error: (e, _) => Center(
                child: Text(
                  'Hata: $e',
                  style: TextStyle(color: PremiumColors.error),
                ),
              ),
              data: (offers) => Column(
                children: [
                  for (final offer in offers)
                    _OfferRow(
                      offer: offer,
                      onTap: () => _handlePurchase(context, ref, offer),
                    ),
                  if (!PurchaseService.instance.isAvailable)
                    const Text(
                      'Örnek fiyatlardır, mağaza bağlanınca gerçek fiyatlar görünür.',
                      style: TextStyle(
                        color: PremiumColors.textTertiary,
                        fontSize: 13,
                      ),
                    ),
                ],
              ),
            ),

            const SizedBox(height: PremiumSpacing.xl),

            // Watch ads for credits
            _WatchAdCard(
              onTap: () => _showAdRewardDialog(context, ref),
            ),
            const SizedBox(height: PremiumSpacing.xl),
          ],
        ),
      ),
    );
  }

  Future<void> _handlePurchase(
      BuildContext context, WidgetRef ref, StoreOffer offer) async {
    final message = await PurchaseService.instance.buy(offer);
    if (!context.mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));

    // Krediyi sunucu yazar, bildirimin ulaşması birkaç saniye sürebilir
    if (message != PurchaseService.purchased) return;
    for (final wait in const [2, 4, 8]) {
      await Future<void>.delayed(Duration(seconds: wait));
      if (!context.mounted) return;
      ref.invalidate(profileProvider);
    }
  }

  Future<void> _showAdRewardDialog(BuildContext context, WidgetRef ref) async {
    final adService = AdService.instance;

    if (!adService.isRewardedAdReady) {
      showDialog(
        context: context,
        builder: (context) => Dialog(
          backgroundColor: PremiumColors.cardBackground,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(PremiumRadius.xl),
          ),
          child: Padding(
            padding: const EdgeInsets.all(PremiumSpacing.xl),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('⏳', style: TextStyle(fontSize: 48)),
                const SizedBox(height: PremiumSpacing.lg),
                const Text(
                  'Reklam Hazırlanıyor',
                  style: TextStyle(
                    color: PremiumColors.textPrimary,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: PremiumSpacing.sm),
                Text(
                  'Lütfen birkaç saniye sonra tekrar deneyin.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: PremiumColors.textSecondary),
                ),
                const SizedBox(height: PremiumSpacing.xl),
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: PremiumSpacing.xl,
                      vertical: PremiumSpacing.md,
                    ),
                    decoration: BoxDecoration(
                      color: PremiumColors.surfaceLight,
                      borderRadius: BorderRadius.circular(PremiumRadius.lg),
                    ),
                    child: const Text(
                      'Tamam',
                      style: TextStyle(color: PremiumColors.textPrimary),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
      return;
    }

    final shouldWatch = await showDialog<bool>(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: PremiumColors.cardBackground,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(PremiumRadius.xl),
        ),
        child: Padding(
          padding: const EdgeInsets.all(PremiumSpacing.xl),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(PremiumSpacing.lg),
                decoration: BoxDecoration(
                  color: PremiumColors.primaryPurple.withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: const FalIcon('🎬', size: 40),
              ),
              const SizedBox(height: PremiumSpacing.lg),
              const Text(
                'Reklam İzle',
                style: TextStyle(
                  color: PremiumColors.textPrimary,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: PremiumSpacing.md),
              Text(
                'Kısa bir video reklam izleyerek 1 kredi kazanabilirsin!',
                textAlign: TextAlign.center,
                style: TextStyle(color: PremiumColors.textSecondary),
              ),
              const SizedBox(height: PremiumSpacing.lg),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: PremiumSpacing.lg,
                  vertical: PremiumSpacing.md,
                ),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      PremiumColors.premiumGold.withOpacity(0.2),
                      PremiumColors.premiumGold.withOpacity(0.1),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(PremiumRadius.full),
                  border: Border.all(
                    color: PremiumColors.premiumGold.withOpacity(0.3),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const FalIcon('💎', size: 20),
                    const SizedBox(width: PremiumSpacing.sm),
                    Text(
                      '+1 Kredi',
                      style: TextStyle(
                        color: PremiumColors.premiumGold,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: PremiumSpacing.xl),
              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () => Navigator.pop(context, false),
                      child: Container(
                        padding: const EdgeInsets.all(PremiumSpacing.md),
                        decoration: BoxDecoration(
                          color: PremiumColors.surfaceLight,
                          borderRadius: BorderRadius.circular(PremiumRadius.lg),
                        ),
                        child: const Text(
                          'Vazgeç',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: PremiumColors.textSecondary),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: PremiumSpacing.md),
                  Expanded(
                    child: GestureDetector(
                      onTap: () => Navigator.pop(context, true),
                      child: Container(
                        padding: const EdgeInsets.all(PremiumSpacing.md),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [
                              PremiumColors.primaryPurple,
                              PremiumColors.primaryPurpleDark,
                            ],
                          ),
                          borderRadius: BorderRadius.circular(PremiumRadius.lg),
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.play_arrow, color: Colors.white, size: 20),
                            SizedBox(width: PremiumSpacing.xs),
                            Text(
                              'İzle',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );

    if (shouldWatch != true || !context.mounted) return;

    final reward = await adService.showRewardedAd();

    if (!context.mounted) return;

    if (reward != null && reward > 0) {
      final supabase = ref.read(safeSupabaseClientProvider);
      if (supabase != null) {
        try {
          await supabase.rpc('add_user_credits', params: {
            'credit_amount': 1,
            'transaction_type': 'ad_reward',
            'description': 'Reklam izleme ödülü',
          });

          ref.invalidate(profileProvider);

          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: const Row(
                  children: [
                    FalIcon('💎', size: 20),
                    SizedBox(width: 8),
                    Text('1 kredi kazandın!'),
                  ],
                ),
                backgroundColor: PremiumColors.success,
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(PremiumRadius.md),
                ),
              ),
            );
          }
        } catch (e) {
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Kredi eklenirken hata: $e'),
                backgroundColor: PremiumColors.error,
              ),
            );
          }
        }
      }
    }
  }
}

/// Premium credits display card
class _PremiumCreditsCard extends StatelessWidget {
  final int credits;

  const _PremiumCreditsCard({required this.credits});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(PremiumSpacing.xl),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            PremiumColors.premiumGold.withOpacity(0.2),
            PremiumColors.premiumGoldDark.withOpacity(0.1),
          ],
        ),
        borderRadius: BorderRadius.circular(PremiumRadius.xl),
        border: Border.all(
          color: PremiumColors.premiumGold.withOpacity(0.3),
        ),
      ),
      child: Column(
        children: [
          const FalIcon('💎', size: 48),
          const SizedBox(height: PremiumSpacing.md),
          Text(
            'Mevcut Kredin',
            style: TextStyle(
              color: PremiumColors.textSecondary,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: PremiumSpacing.xs),
          Text(
            '$credits',
            style: TextStyle(
              color: PremiumColors.premiumGold,
              fontSize: 48,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

/// How credits work card
class _HowCreditsWorkCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(PremiumSpacing.lg),
      decoration: BoxDecoration(
        color: PremiumColors.cardBackground,
        borderRadius: BorderRadius.circular(PremiumRadius.xl),
        border: Border.all(color: PremiumColors.borderSubtle),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text('ℹ️', style: TextStyle(fontSize: 20)),
              const SizedBox(width: PremiumSpacing.sm),
              const Text(
                'Krediler Nasıl Çalışır?',
                style: TextStyle(
                  color: PremiumColors.textPrimary,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: PremiumSpacing.lg),
          _CreditUsageRow(icon: '☕', feature: 'Kahve Falı', credits: 1),
          _CreditUsageRow(icon: '🌙', feature: 'Rüya Yorumu', credits: 1),
          _CreditUsageRow(icon: '💕', feature: 'Burç Uyumu', credits: 3),
          _CreditUsageRow(icon: '✨', feature: 'Astroloji Raporu', credits: 2),
        ],
      ),
    );
  }
}

/// Credit usage row
class _CreditUsageRow extends StatelessWidget {
  final String icon;
  final String feature;
  final int credits;

  const _CreditUsageRow({
    required this.icon,
    required this.feature,
    required this.credits,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: PremiumSpacing.sm),
      child: Row(
        children: [
          FalIcon(icon, size: 18),
          const SizedBox(width: PremiumSpacing.md),
          Expanded(
            child: Text(
              feature,
              style: TextStyle(
                color: PremiumColors.textSecondary,
                fontSize: 14,
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: PremiumSpacing.md,
              vertical: PremiumSpacing.xs,
            ),
            decoration: BoxDecoration(
              color: PremiumColors.primaryPurple.withOpacity(0.15),
              borderRadius: BorderRadius.circular(PremiumRadius.full),
            ),
            child: Text(
              '$credits kredi',
              style: const TextStyle(
                color: PremiumColors.primaryPurple,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Fal hakkı paketi satırı
class _OfferRow extends StatelessWidget {
  final StoreOffer offer;
  final VoidCallback onTap;

  const _OfferRow({required this.offer, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: PremiumSpacing.md),
      child: Material(
        color: PremiumColors.cardBackground,
        borderRadius: BorderRadius.circular(PremiumRadius.xl),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(PremiumSpacing.lg),
            child: Row(
              children: [
                const Icon(
                  Icons.coffee_outlined,
                  color: PremiumColors.primaryPurpleLight,
                  size: 28,
                ),
                const SizedBox(width: PremiumSpacing.lg),
                Expanded(
                  child: Text(
                    offer.title,
                    style: const TextStyle(
                      color: PremiumColors.textPrimary,
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: PremiumSpacing.lg,
                    vertical: PremiumSpacing.sm,
                  ),
                  decoration: BoxDecoration(
                    color: PremiumColors.primaryPurpleDark,
                    borderRadius: BorderRadius.circular(PremiumRadius.full),
                  ),
                  child: Text(
                    offer.price,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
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
}

/// Watch ad for credits card
class _WatchAdCard extends StatelessWidget {
  final VoidCallback onTap;

  const _WatchAdCard({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(PremiumSpacing.lg),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              PremiumColors.primaryPurple.withOpacity(0.15),
              PremiumColors.primaryPurple.withOpacity(0.08),
            ],
          ),
          borderRadius: BorderRadius.circular(PremiumRadius.xl),
          border: Border.all(
            color: PremiumColors.accentCyan.withOpacity(0.3),
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(PremiumSpacing.md),
              decoration: BoxDecoration(
                color: PremiumColors.accentCyan.withOpacity(0.2),
                borderRadius: BorderRadius.circular(PremiumRadius.lg),
              ),
              child: const FalIcon('🎬', size: 28),
            ),
            const SizedBox(width: PremiumSpacing.lg),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Ücretsiz Kredi Kazan!',
                    style: TextStyle(
                      color: PremiumColors.textPrimary,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Reklam izle, 1 kredi kazan',
                    style: TextStyle(
                      color: PremiumColors.textSecondary,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right,
              color: PremiumColors.accentCyan,
            ),
          ],
        ),
      ),
    );
  }
}
