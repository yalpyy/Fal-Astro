import 'package:flutter/material.dart';

/// Fal Astro tasarım değişkenleri: gece moru zemin, lavanta vurgu,
/// yıldız sarısı. Adlar eski paletten kaldı, değerler yenidir.

class PremiumColors {
  PremiumColors._();

  // ═══════════════════════════════════════════════════════════════════
  // BACKGROUND COLORS
  // ═══════════════════════════════════════════════════════════════════

  /// Primary dark background - Deep cosmic indigo
  static const Color backgroundDark = Color(0xFF120A38);

  /// Secondary background - Slightly lighter for depth
  static const Color backgroundSecondary = Color(0xFF170E45);

  /// Tertiary background - Card surfaces
  static const Color backgroundTertiary = Color(0xFF1C1250);

  /// Card background with glassmorphism effect
  static const Color cardBackground = Color(0xFF211658);

  /// Elevated card background
  static const Color cardElevated = Color(0xFF2A1D6B);

  /// Ad container background (muted, respectful)
  static const Color adContainerBackground = Color(0xFF170E45);

  // ═══════════════════════════════════════════════════════════════════
  // PRIMARY ACCENT - Mystical Purple
  // ═══════════════════════════════════════════════════════════════════

  static const Color primaryPurple = Color(0xFF8B7BFF);
  static const Color primaryPurpleLight = Color(0xFFC9C0FF);
  static const Color primaryPurpleDark = Color(0xFF5B4BE0);
  static const Color primaryPurpleGlow = Color(0x408B7BFF);

  // ═══════════════════════════════════════════════════════════════════
  // PREMIUM ACCENT - Warm Gold
  // ═══════════════════════════════════════════════════════════════════

  static const Color premiumGold = Color(0xFFFFD76A);
  static const Color premiumGoldLight = Color(0xFFFFE9A3);
  static const Color premiumGoldDark = Color(0xFFF2A03C);
  static const Color premiumGoldMuted = Color(0xFFC9A468);
  static const Color premiumGoldGlow = Color(0x40FFD700);

  // ═══════════════════════════════════════════════════════════════════
  // ENERGY/SCORE COLORS
  // ═══════════════════════════════════════════════════════════════════

  /// Love/Romance - Soft rose
  static const Color energyLove = Color(0xFF9C8EFF);
  static const Color energyLoveGlow = Color(0x40FF6B9D);

  /// Career/Work - Calm blue
  static const Color energyCareer = Color(0xFF7FA3F0);
  static const Color energyCareerGlow = Color(0x404A9DFF);

  /// Money/Finance - Fresh green
  static const Color energyMoney = Color(0xFF8CC48A);
  static const Color energyMoneyGlow = Color(0x404ADE80);

  /// Health/Wellness - Warm orange
  static const Color energyHealth = Color(0xFFFFA24D);
  static const Color energyHealthGlow = Color(0x40FF9F43);

  /// Spiritual/Soul - Mystical teal
  static const Color energySpiritual = Color(0xFF9CCBF5);
  static const Color energySpiritualGlow = Color(0x405EEAD4);

  // ═══════════════════════════════════════════════════════════════════
  // ACCENT COLORS
  // ═══════════════════════════════════════════════════════════════════

  /// Cyan accent for highlights
  static const Color accentCyan = Color(0xFF9CCBF5);
  static const Color accentCyanGlow = Color(0x405EEAD4);

  /// Surface colors
  static const Color surfaceLight = Color(0xFF2F2275);
  static const Color surfaceMedium = Color(0xFF281C66);

  // ═══════════════════════════════════════════════════════════════════
  // TEXT HIERARCHY
  // ═══════════════════════════════════════════════════════════════════

  /// Primary text - High emphasis
  static const Color textPrimary = Color(0xFFFFFFFF);

  /// Secondary text - Medium emphasis
  static const Color textSecondary = Color(0xFFCFC9F2);

  /// Tertiary text - Low emphasis / hints
  static const Color textTertiary = Color(0xFF9E96D1);

  /// Disabled text
  static const Color textDisabled = Color(0xFF5F569A);

  // ═══════════════════════════════════════════════════════════════════
  // UI ELEMENTS
  // ═══════════════════════════════════════════════════════════════════

  /// Subtle borders
  static const Color borderSubtle = Color(0xFF382A85);

  /// Divider color
  static const Color divider = Color(0xFF2A1D6B);

  /// Success state
  static const Color success = Color(0xFF8CC48A);

  /// Warning state
  static const Color warning = Color(0xFFFFD76A);

  /// Error state
  static const Color error = Color(0xFFFF8A7A);

  // ═══════════════════════════════════════════════════════════════════
  // GRADIENTS
  // ═══════════════════════════════════════════════════════════════════

  /// Main app background gradient
  static const LinearGradient backgroundGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFF170E45),
      Color(0xFF120A38),
      Color(0xFF0D072B),
    ],
    stops: [0.0, 0.5, 1.0],
  );

  /// Premium card gradient
  static const LinearGradient premiumGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF8B7BFF),
      Color(0xFF5B4BE0),
    ],
  );

  /// Gold premium gradient
  static const LinearGradient goldGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFFFFE9A3),
      Color(0xFFFFD76A),
      Color(0xFFF2A03C),
    ],
  );
}

/// Premium spacing system
class PremiumSpacing {
  PremiumSpacing._();

  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 12.0;
  static const double lg = 16.0;
  static const double xl = 20.0;
  static const double xxl = 24.0;
  static const double xxxl = 32.0;
  static const double huge = 48.0;
}

/// Premium border radius system
class PremiumRadius {
  PremiumRadius._();

  static const double sm = 8.0;
  static const double md = 12.0;
  static const double lg = 16.0;
  static const double xl = 20.0;
  static const double xxl = 24.0;
  static const double full = 100.0;
}

/// Premium animation durations
class PremiumDurations {
  PremiumDurations._();

  static const Duration fast = Duration(milliseconds: 150);
  static const Duration normal = Duration(milliseconds: 300);
  static const Duration slow = Duration(milliseconds: 500);
  static const Duration energyFlow = Duration(milliseconds: 800);
  static const Duration mysticalReveal = Duration(milliseconds: 1200);
}

/// Premium animation curves
class PremiumCurves {
  PremiumCurves._();

  static const Curve smooth = Curves.easeInOutCubic;
  static const Curve gentle = Curves.easeOutBack;
  static const Curve energyFlow = Curves.easeInOutSine;
  static const Curve mysticalReveal = Curves.easeOutExpo;
}

/// Box shadows for depth
class PremiumShadows {
  PremiumShadows._();

  static List<BoxShadow> get card => [
        BoxShadow(
          color: Colors.black.withOpacity(0.2),
          blurRadius: 12,
          offset: const Offset(0, 4),
        ),
      ];

  static List<BoxShadow> glow(Color color) => [
        BoxShadow(
          color: color.withOpacity(0.4),
          blurRadius: 20,
          spreadRadius: 2,
        ),
      ];

  static List<BoxShadow> get premiumGlow => [
        BoxShadow(
          color: PremiumColors.premiumGold.withOpacity(0.3),
          blurRadius: 24,
          spreadRadius: 4,
        ),
      ];

  static List<BoxShadow> get accentGlow => [
        BoxShadow(
          color: PremiumColors.primaryPurple.withOpacity(0.4),
          blurRadius: 20,
          offset: const Offset(0, 8),
        ),
      ];
}

/// Mystical Turkish microcopy
class MysticalStrings {
  MysticalStrings._();

  // Home & Navigation
  static const String greeting = 'Bugün ne merak ediyorsun?';
  static const String dailyEnergy = 'Günlük Enerji Akışı';
  static const String cosmicGuide = 'Kozmik Rehberin';
  static const String soulJourney = 'Ruh Yolculuğu';

  // Fortune & Readings
  static const String fortuneReading = 'Fal Yorumu';
  static const String deepAnalysis = 'Derin Analiz';
  static const String personalGuide = 'Özel Rehber';
  static const String energyReport = 'Enerji Raporu';
  static const String unlockDeep = 'Derinlemesine Keşfet';

  // Premium (avoid "Premium" word)
  static const String specialGuide = 'Özel Rehber';
  static const String deepInsight = 'Derin İçgörü';
  static const String exclusiveContent = 'Özel İçerik';
  static const String unlockPremium = 'Rehberliği Aç';
  static const String premiumMember = 'Özel Üye';

  // Ads (Soft - avoid "Reklam")
  static const String sponsored = 'Önerilen';
  static const String forYou = 'Senin İçin';
  static const String discover = 'Keşfet';

  // Energy Categories
  static const String loveEnergy = 'Aşk Enerjisi';
  static const String careerEnergy = 'Kariyer Akışı';
  static const String moneyEnergy = 'Bereket Enerjisi';
  static const String healthEnergy = 'Sağlık Dengesi';
  static const String soulEnergy = 'Ruhsal Denge';

  // Actions
  static const String continueReading = 'Okumaya Devam Et';
  static const String listenNow = 'Şimdi Dinle';
  static const String exploreMore = 'Daha Fazla Keşfet';
  static const String viewDetails = 'Detayları Gör';
  static const String startJourney = 'Yolculuğa Başla';

  // Feature Hints
  static const String coffeeFortuneHint = 'Fincanını kapat, fotoğrafını gönder';
  static const String dreamHint = 'Gördüğünü anlat, anlamına bakalım';
  static const String tarotHint = 'Kartların sana ne söylüyor?';
  static const String horoscopeHint = 'Yıldızlar bugün ne diyor?';
  static const String natalChartHint = 'Doğum haritanı keşfet';

  // Empty States
  static const String noDataYet = 'Henüz veri yok';
  static const String startExploring = 'Keşfetmeye başla';
  static const String comingSoon = 'Çok yakında';
}
