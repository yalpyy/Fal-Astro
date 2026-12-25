# Fal Astro: gereken anahtarlar

`anahtarlar.ornek.json` dosyasını `anahtarlar.json` adıyla kopyala, değerleri doldur ve şöyle derle:

    flutter build ipa --dart-define-from-file=anahtarlar.json

`anahtarlar.json` GitHub'a gitmez. Boş bıraktığın aracın özelliği kapalı kalır, uygulama yine açılır.

| Ad | Nereden alınır |
| --- | --- |
| `SUPABASE_URL`, `SUPABASE_ANON_KEY` | Supabase, proje ayarları, API |
| `GOOGLE_WEB_CLIENT_ID` | Google Cloud Console, OAuth istemcileri (web türü) |
| `REVENUECAT_IOS_KEY`, `REVENUECAT_ANDROID_KEY` | RevenueCat, API keys, herkese açık SDK anahtarı |
| `ADMOB_IOS_REWARDED_ID`, `ADMOB_ANDROID_REWARDED_ID` | AdMob, ödüllü reklam birimi |
| `FACEBOOK_APP_ID` | Meta for Developers, uygulama kimliği |
| `TIKTOK_APP_ID`, `TIKTOK_ACCESS_TOKEN` | TikTok Events Manager, uygulama |
| `APP_STORE_ID` | App Store Connect, uygulamanın sayısal Apple ID'si |

RevenueCat'te `pro` yetkisi, aylık ve yıllık paketli varsayılan teklif ve `krediler` adlı ikinci teklif gerekir.

## Info.plist'e girenler

| Alan | Değer |
| --- | --- |
| `NSUserTrackingUsageDescription` | Reklamların ne kadar işe yaradığını ölçmek ve sana daha uygun reklam göstermek için kullanılır. |
| `GADApplicationIdentifier` | AdMob uygulama kimliği. Bu alan yoksa uygulama açılışta kapanır. |
| `FacebookAppID` | Meta uygulama kimliği, `FACEBOOK_APP_ID` ile aynı |
| `FacebookClientToken` | Meta, Ayarlar, Gelişmiş, istemci belirteci |
| `FacebookDisplayName` | Fal Astro |
| `FacebookAutoLogAppEventsEnabled` | false (izin verilince uygulama açar) |
| `FacebookAdvertiserIDCollectionEnabled` | false |
| `FIREBASE_ANALYTICS_COLLECTION_ENABLED` | false (izin verilince uygulama açar) |
| `CFBundleURLTypes` | Google iOS istemcisinin ters kimliği ve `io.supabase.falastro` |

Ayrıca Firebase'den `GoogleService-Info.plist`, Xcode'da Sign in with Apple yetkisi ve en düşük iOS sürümü 14 gerekir.
