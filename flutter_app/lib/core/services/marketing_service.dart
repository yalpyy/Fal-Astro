import 'dart:io';
import 'package:app_tracking_transparency/app_tracking_transparency.dart';
import 'package:facebook_app_events/facebook_app_events.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:tiktok_events_sdk/tiktok_events_sdk.dart';
import 'ad_service.dart';

/// Reklam ölçümü: Facebook, TikTok ve Firebase (Google Ads).
///
/// Kimlikler --dart-define ile verilir, kimliği olmayan araç kapalı kalır.
/// Olaylar yalnızca kullanıcı iOS izleme iznini verirse gönderilir. Android'de
/// bu izin penceresi olmadığından, ayrı bir onay ekranı eklenene kadar kapalıdır.
/// Fal içeriği, fotoğraf, e-posta ve doğum bilgisi hiçbir araca gönderilmez.
class MarketingService {
  MarketingService._();
  static final instance = MarketingService._();

  static const _facebookAppId = String.fromEnvironment('FACEBOOK_APP_ID');
  static const _tiktokAppId = String.fromEnvironment('TIKTOK_APP_ID');
  static const _tiktokToken = String.fromEnvironment('TIKTOK_ACCESS_TOKEN');
  static const _appStoreId = String.fromEnvironment('APP_STORE_ID');

  final _facebook = FacebookAppEvents();
  bool _started = false;
  bool _ready = false;
  String? _pendingSignUp;
  bool _facebookOn = false;
  bool _tiktokOn = false;
  bool _firebaseOn = false;

  bool get _hasFirebase => Firebase.apps.isNotEmpty;
  bool get _hasTiktok => _tiktokAppId.isNotEmpty && _appStoreId.isNotEmpty;

  /// Ana sayfa ilk açıldığında çağrılır; izin penceresi yalnızca bir araç
  /// ya da reklam gerçekten kuruluysa görünür.
  Future<void> start() async {
    if (_started || kIsWeb) return;
    _started = true;

    final allowed = await _askPermission();
    if (allowed) {
      await _guard('Facebook', _facebookAppId.isNotEmpty, () async {
        await _facebook.setAdvertiserTracking(enabled: true);
        await _facebook.setAutoLogAppEventsEnabled(true);
        _facebookOn = true;
      });
      await _guard('TikTok', _hasTiktok, () async {
        await TikTokEventsSdk.initSdk(
          androidAppId: '',
          tikTokAndroidId: '',
          iosAppId: _appStoreId,
          tiktokIosId: _tiktokAppId,
          iosOptions: const TikTokIosOptions(
            displayAtt: false,
            disableAppTrackingDialog: true,
            // Satın alımları purchase() bildirir, iki kez sayılmasın
            disablePaymentTracking: true,
            accessToken: _tiktokToken,
          ),
        );
        _tiktokOn = true;
      });
    }
    await _guard('Firebase', _hasFirebase, () async {
      await FirebaseAnalytics.instance.setAnalyticsCollectionEnabled(allowed);
      _firebaseOn = allowed;
    });
    await _guard('AdMob', true, AdService.instance.initialize);

    _ready = true;
    final method = _pendingSignUp;
    if (method != null) await signUp(method);
  }

  Future<bool> _askPermission() async {
    if (!Platform.isIOS) return false;
    final needed = _facebookAppId.isNotEmpty ||
        _hasTiktok ||
        _hasFirebase ||
        AdService.instance.isConfigured;
    if (!needed) return false;
    try {
      var status = await AppTrackingTransparency.trackingAuthorizationStatus;
      if (status == TrackingStatus.notDetermined) {
        status = await AppTrackingTransparency.requestTrackingAuthorization();
      }
      return status == TrackingStatus.authorized;
    } catch (e) {
      debugPrint('İzleme izni sorulamadı: $e');
      return false;
    }
  }

  /// Üyelik izin sorusundan önce tamamlandığı için araçlar açılana dek bekler
  Future<void> signUp(String method) async {
    if (!_ready) {
      _pendingSignUp = method;
      return;
    }
    _pendingSignUp = null;
    await _guard('Facebook', _facebookOn,
        () => _facebook.logCompletedRegistration(registrationMethod: method));
    await _guard(
        'TikTok',
        _tiktokOn,
        () => TikTokEventsSdk.logEvent(
            event: TikTokEvent(eventName: 'Registration')));
    await _guard('Firebase', _firebaseOn,
        () => FirebaseAnalytics.instance.logSignUp(signUpMethod: method));
  }

  Future<void> purchase({
    required String productId,
    required double price,
    required String currency,
  }) async {
    await _guard('Facebook', _facebookOn,
        () => _facebook.logPurchase(amount: price, currency: currency));
    await _guard(
        'TikTok',
        _tiktokOn,
        () => TikTokEventsSdk.logEvent(
              event: TikTokEvent(
                eventType: TTEventType.purchase,
                eventName: 'Purchase',
                properties: EventProperties(
                  contentId: productId,
                  value: price,
                  currency: CurrencyCode.values
                      .where((c) => c.name.toUpperCase() == currency)
                      .firstOrNull,
                ),
              ),
            ));
    await _guard(
        'Firebase',
        _firebaseOn,
        () => FirebaseAnalytics.instance.logPurchase(
              value: price,
              currency: currency,
              items: [AnalyticsEventItem(itemId: productId)],
            ));
  }

  /// Reklam aracındaki hata uygulamayı asla durdurmaz
  Future<void> _guard(
      String name, bool enabled, Future<void> Function() run) async {
    if (!enabled) return;
    try {
      await run();
    } catch (e) {
      debugPrint('$name kapalı: $e');
    }
  }
}
