import 'dart:async';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'marketing_service.dart';

/// Ekranda gösterilen satış teklifi. [package] yoksa örnek veridir.
class StoreOffer {
  final String title;
  final String price;
  final Package? package;

  const StoreOffer(this.title, this.price, [this.package]);
}

/// RevenueCat satın alma katmanı. Anahtarlar --dart-define ile verilir;
/// anahtar yokken uygulama çalışır, satın alma kapalı kalır.
///
/// RevenueCat'te beklenenler: `pro` yetkisi, aylık ve yıllık paketli varsayılan
/// teklif, fal hakkı paketleri için `krediler` adlı teklif.
class PurchaseService {
  PurchaseService._();
  static final instance = PurchaseService._();

  static const _iosKey = String.fromEnvironment('REVENUECAT_IOS_KEY');
  static const _androidKey = String.fromEnvironment('REVENUECAT_ANDROID_KEY');
  static const _unavailable = 'Satın alma henüz açık değil.';

  static const sampleSubscriptions = [
    StoreOffer('Yıllık', '000 TL'),
    StoreOffer('Aylık', '00 TL'),
  ];
  static const sampleCredits = [
    StoreOffer('5 fal hakkı', '00 TL'),
    StoreOffer('15 fal hakkı', '00 TL'),
    StoreOffer('40 fal hakkı', '000 TL'),
  ];

  static const purchased = 'Satın alma tamamlandı.';

  bool _ready = false;
  bool get isAvailable => _ready;

  Future<void> initialize() async {
    if (kIsWeb) return;
    final key = Platform.isIOS
        ? _iosKey
        : Platform.isAndroid
            ? _androidKey
            : '';
    if (key.isEmpty) return;
    try {
      await Purchases.configure(PurchasesConfiguration(key));
      _ready = true;
    } on PlatformException catch (e) {
      debugPrint('RevenueCat başlatılamadı: ${e.message}');
    }
  }

  /// Satın alımı Supabase hesabına bağlar
  Future<void> setUser(String? userId) async {
    if (!_ready) return;
    try {
      userId == null ? await Purchases.logOut() : await Purchases.logIn(userId);
    } on PlatformException catch (e) {
      debugPrint('RevenueCat kullanıcı eşleme: ${e.message}');
    }
  }

  Future<List<StoreOffer>> subscriptions() => _load((o) => o.current);

  Future<List<StoreOffer>> credits() =>
      _load((o) => o.getOffering('krediler'));

  Future<List<StoreOffer>> _load(Offering? Function(Offerings) pick) async {
    if (!_ready) return const [];
    try {
      final offering = pick(await Purchases.getOfferings());
      return [
        for (final p in offering?.availablePackages ?? const <Package>[])
          StoreOffer(
            switch (p.packageType) {
              PackageType.annual => 'Yıllık',
              PackageType.monthly => 'Aylık',
              PackageType.weekly => 'Haftalık',
              _ => p.storeProduct.title,
            },
            p.storeProduct.priceString,
            p,
          ),
      ];
    } on PlatformException catch (e) {
      debugPrint('Teklifler alınamadı: ${e.message}');
      return const [];
    }
  }

  /// Kullanıcıya gösterilecek sonucu döner
  Future<String> buy(StoreOffer offer) async {
    final package = offer.package;
    if (!_ready || package == null) return _unavailable;
    try {
      await Purchases.purchasePackage(package);
      final product = package.storeProduct;
      unawaited(MarketingService.instance.purchase(
        productId: product.identifier,
        price: product.price,
        currency: product.currencyCode,
      ));
      return purchased;
    } on PlatformException catch (e) {
      return PurchasesErrorHelper.getErrorCode(e) ==
              PurchasesErrorCode.purchaseCancelledError
          ? 'Satın alma iptal edildi.'
          : 'Satın alma tamamlanamadı. Lütfen tekrar deneyin.';
    }
  }

  Future<String> restore() async {
    if (!_ready) return _unavailable;
    try {
      final info = await Purchases.restorePurchases();
      return info.entitlements.active.isEmpty
          ? 'Geri yüklenecek satın alım bulunamadı.'
          : 'Satın alımların geri yüklendi.';
    } on PlatformException {
      return 'Geri yükleme tamamlanamadı. Lütfen tekrar deneyin.';
    }
  }
}
