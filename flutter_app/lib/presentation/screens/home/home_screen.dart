import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/services/marketing_service.dart';
import '../../../core/theme/premium_theme.dart';
import '../../../core/utils/formatters.dart';
import '../../providers/profile_provider.dart';
import '../../providers/astro_provider.dart';
import '../../router/route_names.dart';
import '../../widgets/common/disclaimer_banner.dart';
import '../../widgets/gamification/user_stats_card.dart';
import 'widgets/fortune_mosaic.dart';
import 'widgets/astro_card.dart';
import 'widgets/daily_affirmation_card.dart';
import '../../widgets/common/fal_icon.dart';

/// Daily astro provider for home
final dailyAstroHomeProvider = FutureProvider<void>((ref) async {
  final notifier = ref.read(dailyAstroProvider.notifier);
  await notifier.loadDailyAstro();
});

/// İzleme izni ilk ana sayfa açılışında, giriş akışını bölmeden sorulur
final _marketingProvider =
    FutureProvider<void>((ref) => MarketingService.instance.start());

/// Home screen with premium mystical design
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(_marketingProvider);
    final profileState = ref.watch(profileProvider);
    final dailyAstroState = ref.watch(dailyAstroProvider);

    final zodiacSign = profileState.birthProfile?.zodiacSign;
    final zodiacLabel = zodiacSign != null
        ? Formatters.zodiacLabel(zodiacSign)
        : null;
    final userName = profileState.profile?.name;

    return Scaffold(
      backgroundColor: PremiumColors.backgroundDark,
      body: SafeArea(
        child: RefreshIndicator(
          color: PremiumColors.primaryPurple,
          backgroundColor: PremiumColors.cardBackground,
          onRefresh: () async {
            await ref.read(dailyAstroProvider.notifier).loadDailyAstro(
                  forceRefresh: true,
                );
          },
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(PremiumSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Premium Header
                _PremiumHeader(
                  userName: userName,
                  zodiacLabel: zodiacLabel,
                  avatarUrl: profileState.profile?.avatarUrl,
                  onProfileTap: () => context.pushNamed(RouteNames.profile),
                ),
                const SizedBox(height: PremiumSpacing.xl),

                // Daily Affirmation
                if (zodiacSign != null)
                  DailyAffirmationCard(zodiacSign: zodiacSign),
                const SizedBox(height: PremiumSpacing.lg),

                FortuneMosaic(
                  onOpen: (route, {type}) => context.pushNamed(
                    route,
                    queryParameters: {if (type != null) 'type': type},
                  ),
                ),
                const SizedBox(height: PremiumSpacing.lg),

                // User Stats (Credits, Streak, Level)
                UserStatsCard(
                  onCreditsTap: () => context.pushNamed(RouteNames.shop),
                  onAchievementsTap: () => context.pushNamed(RouteNames.achievements),
                ),
                const SizedBox(height: PremiumSpacing.lg),

                // Daily Astro Card
                AstroCard(
                  dailyAstro: dailyAstroState.astro,
                  isLoading: dailyAstroState.isLoading,
                  zodiacLabel: zodiacLabel,
                  onTap: () => context.pushNamed(
                    RouteNames.astroReport,
                    queryParameters: {'type': 'natal'},
                  ),
                  onRefresh: () => ref.read(dailyAstroProvider.notifier).loadDailyAstro(
                        forceRefresh: true,
                      ),
                ),
                const SizedBox(height: PremiumSpacing.xl),

                const DisclaimerBanner(),
                const SizedBox(height: PremiumSpacing.xl),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Premium header with mystical greeting
class _PremiumHeader extends StatelessWidget {
  final String? userName;
  final String? zodiacLabel;
  final String? avatarUrl;
  final VoidCallback onProfileTap;

  const _PremiumHeader({
    this.userName,
    this.zodiacLabel,
    this.avatarUrl,
    required this.onProfileTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _getGreeting(),
                style: TextStyle(
                  color: PremiumColors.textTertiary,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: PremiumSpacing.xs),
              Text(
                userName != null ? 'Merhaba, $userName' : MysticalStrings.greeting,
                style: const TextStyle(
                  color: PremiumColors.textPrimary,
                  fontFamily: 'Lora',
                  fontWeight: FontWeight.w700,
                  fontSize: 28,
                  height: 1.1,
                ),
              ),
              if (zodiacLabel != null) ...[
                const SizedBox(height: PremiumSpacing.xs),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: PremiumSpacing.md,
                    vertical: PremiumSpacing.xs,
                  ),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        PremiumColors.primaryPurple.withOpacity(0.2),
                        PremiumColors.primaryPurple.withOpacity(0.1),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(PremiumRadius.full),
                    border: Border.all(
                      color: PremiumColors.primaryPurple.withOpacity(0.3),
                    ),
                  ),
                  child: Text(
                    zodiacLabel!,
                    style: const TextStyle(
                      color: PremiumColors.primaryPurple,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
        // Profile avatar
        GestureDetector(
          onTap: onProfileTap,
          child: Container(
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  PremiumColors.primaryPurple,
                  PremiumColors.primaryPurple,
                ],
              ),
            ),
            child: CircleAvatar(
              radius: 26,
              backgroundColor: PremiumColors.cardBackground,
              backgroundImage: avatarUrl != null ? NetworkImage(avatarUrl!) : null,
              child: avatarUrl == null
                  ? const FalIcon('🌙', size: 24)
                  : null,
            ),
          ),
        ),
      ],
    );
  }

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 6) return 'İyi geceler';
    if (hour < 12) return 'Günaydın';
    if (hour < 18) return 'İyi günler';
    return 'İyi akşamlar';
  }
}
