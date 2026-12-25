import 'package:flutter/material.dart';

/// Privacy policy screen
class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Gizlilik Politikası'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.privacy_tip,
                    size: 32,
                    color: colorScheme.primary,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Gizlilik Politikası',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                        Text(
                          'Taslak metin, yayından önce hukukçu kontrol edecek',
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: colorScheme.onSurfaceVariant,
                              ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            _buildSection(
              context,
              'Veri Toplama',
              '''Fal & Astro uygulaması, hizmetlerimizi sunabilmek için aşağıdaki verileri toplar:

• E-posta adresi (hesap oluşturma)
• Doğum tarihi ve saati (astroloji hesaplamaları)
• Doğum yeri (astroloji hesaplamaları)
• Fal fotoğrafları (fal yorumlama)
• Rüya metinleri (rüya yorumlama)

Bu veriler falını ve yorumlarını hazırlamak için kullanılır. Fincan fotoğrafın, yalnızca gönderirken ayrıca onay verirsen yapay zekâ hizmetine iletilir.''',
            ),

            _buildSection(
              context,
              'Veri Kullanımı',
              '''Topladığımız veriler şu amaçlarla kullanılır:

• Kişiselleştirilmiş fal ve astroloji yorumları sunmak
• Hesap güvenliğini sağlamak
• Uygulama deneyimini iyileştirmek
• Teknik sorunları çözmek

Yorumlar yapay zekâ ile hazırlanır. Gönderdiğin fallar ve sonuçları, geçmişinde görebilmen için hesabında saklanır.''',
            ),

            _buildSection(
              context,
              'Veri Güvenliği',
              '''Verilerinizin güvenliği bizim için önceliktir:

• Uygulama ile sunucu arasındaki iletişim şifrelidir
• Veritabanına erişim yetkiyle sınırlıdır''',
            ),

            _buildSection(
              context,
              'Reklam ve Ölçüm',
              '''İzleme izni verirsen üyelik ve satın alma bilgisi, reklamların ne kadar işe yaradığını ölçmek için Meta (Facebook), TikTok ve Google ile paylaşılır. İzin vermezsen paylaşılmaz.

Fal içeriğin, fotoğrafların, rüya metinlerin, e-postan ve doğum bilgilerin reklam şirketlerine gönderilmez. İznini telefonunun ayarlarından geri alabilirsin.''',
            ),

            _buildSection(
              context,
              'KVKK ve GDPR Uyumu',
              '''Kişisel Verilerin Korunması Kanunu (KVKK) ve Genel Veri Koruma Yönetmeliği (GDPR) kapsamında haklarınız:

• Verilerinize erişim hakkı
• Verilerinizin düzeltilmesini isteme hakkı
• Verilerinizin silinmesini isteme hakkı
• Veri işlemeye itiraz hakkı
• Veri taşınabilirliği hakkı

Bu haklarınızı kullanmak için uygulama içinden hesabınızı silebilir veya bizimle iletişime geçebilirsiniz.''',
            ),

            _buildSection(
              context,
              'İletişim',
              '''Gizlilik politikamız hakkında sorularınız için:

E-posta: privacy@falastro.app
Adres: İstanbul, Türkiye

Politikamızda yapılacak değişiklikler uygulama üzerinden bildirilecektir.''',
            ),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(BuildContext context, String title, String content) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 8),
        Text(
          content,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                height: 1.6,
              ),
        ),
        const SizedBox(height: 24),
      ],
    );
  }
}
