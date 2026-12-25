import 'package:flutter/material.dart';

/// Büyük arkana kartı ve Türkçe anlamları
class TarotCard {
  final String name;
  final IconData icon;
  final String upright;
  final String reversed;

  const TarotCard(this.name, this.icon, this.upright, this.reversed);
}

const tarotDeck = <TarotCard>[
  TarotCard('Deli', Icons.local_florist_outlined, 'yeni bir başlangıç, cesur bir adım', 'acele ve hesapsız risk'),
  TarotCard('Büyücü', Icons.all_inclusive, 'elindeki imkânları kullanma gücü', 'dağılmış dikkat, tutulmayan söz'),
  TarotCard('Azize', Icons.visibility_outlined, 'sezgi ve saklı bilgi', 'iç sesini duymazdan gelmek'),
  TarotCard('İmparatoriçe', Icons.park_outlined, 'bereket ve şefkat', 'kendini ihmal etmek'),
  TarotCard('İmparator', Icons.workspace_premium_outlined, 'düzen ve kararlılık', 'katılık, kontrol isteği'),
  TarotCard('Aziz', Icons.key_outlined, 'gelenek ve iyi bir akıl hocası', 'kalıpları sorgulama ihtiyacı'),
  TarotCard('Aşıklar', Icons.favorite_border, 'yakınlık ve kalpten bir seçim', 'kararsızlık, uyumsuz beklentiler'),
  TarotCard('Savaş Arabası', Icons.flag_outlined, 'irade ve ilerleme', 'yönünü şaşırmak, zorlamak'),
  TarotCard('Güç', Icons.local_fire_department_outlined, 'sakin cesaret ve sabır', 'özgüven dalgalanması'),
  TarotCard('Ermiş', Icons.light_outlined, 'içe dönüş ve kendi ışığını bulma', 'gereğinden uzun yalnızlık'),
  TarotCard('Kader Çarkı', Icons.brightness_7_outlined, 'dönüm noktası, şansın dönmesi', 'geciken değişim'),
  TarotCard('Adalet', Icons.balance, 'denge ve hakkını alma', 'taraflı bir karar'),
  TarotCard('Asılan Adam', Icons.hourglass_bottom, 'bekleyiş ve yeni bakış açısı', 'boşa uzayan erteleme'),
  TarotCard('Ölüm', Icons.autorenew, 'bir dönemin kapanıp yenisinin açılması', 'bitmiş olana tutunmak'),
  TarotCard('Denge', Icons.wine_bar_outlined, 'ölçü, uyum ve iyileşme', 'aşırıya kaçmak'),
  TarotCard('Şeytan', Icons.link, 'seni bağlayan alışkanlık', 'zincirden kurtulmaya başlamak'),
  TarotCard('Kule', Icons.castle_outlined, 'ani sarsıntı ve gerçeğin ortaya çıkışı', 'ertelenen yüzleşme'),
  TarotCard('Yıldız', Icons.star_outline_rounded, 'umut ve ilham', 'inancın zayıflaması'),
  TarotCard('Ay', Icons.nightlight_outlined, 'belirsizlik ve rüyalar', 'sislerin dağılması'),
  TarotCard('Güneş', Icons.wb_sunny_outlined, 'neşe, başarı ve açıklık', 'gecikmeli gelen sevinç'),
  TarotCard('Mahkeme', Icons.campaign_outlined, 'uyanış ve güzel bir çağrı', 'kendini fazla yargılamak'),
  TarotCard('Dünya', Icons.public, 'tamamlanma ve hak edilmiş mutluluk', 'son adımı bekleyen iş'),
];
