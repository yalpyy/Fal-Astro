import 'package:flutter/material.dart';

/// Eskiden emoji ile gösterilen simgeleri tek renkli çizgiye çevirir.
/// Burç işaretlerini metin olarak, geri kalanını Material simgesiyle çizer.
class FalIcon extends StatelessWidget {
  final String name;
  final double size;
  final Color? color;

  const FalIcon(this.name, {super.key, this.size = 24, this.color});

  static const _icons = <String, IconData>{
    '👑': Icons.workspace_premium_outlined,
    '🏠': Icons.home_outlined,
    '☕': Icons.coffee_outlined,
    '🌙': Icons.nightlight_outlined,
    '✨': Icons.star_outline_rounded,
    '👤': Icons.person_outline,
    '⚙️': Icons.settings_outlined,
    '🎛️': Icons.tune,
    '🌓': Icons.contrast,
    '🌐': Icons.language,
    '🔔': Icons.notifications_none,
    'ℹ️': Icons.info_outline,
    '🔒': Icons.lock_outline,
    '📜': Icons.description_outlined,
    '🛡️': Icons.shield_outlined,
    '🚪': Icons.logout,
    '🗑️': Icons.delete_outline,
    '⭐': Icons.star_rounded,
    '🌟': Icons.star_outline_rounded,
    '☆': Icons.star_outline_rounded,
    '🎙️': Icons.mic_none,
    '✏️': Icons.edit_outlined,
    '🧠': Icons.search,
    '💡': Icons.lightbulb_outline,
    '🎲': Icons.casino_outlined,
    '🔮': Icons.visibility_outlined,
    '💭': Icons.chat_bubble_outline,
    '🎭': Icons.theater_comedy_outlined,
    '🌌': Icons.public,
    '💕': Icons.favorite_border,
    '💼': Icons.work_outline,
    '📅': Icons.calendar_today_outlined,
    '🎨': Icons.palette_outlined,
    '💎': Icons.toll_outlined,
    '😊': Icons.mood,
    '🍀': Icons.eco_outlined,
    '⚡': Icons.bolt_outlined,
    '🔢': Icons.tag,
    '🔥': Icons.local_fire_department_outlined,
    '🎬': Icons.play_circle_outline,
  };

  @override
  Widget build(BuildContext context) {
    final tint = color ??
        DefaultTextStyle.of(context).style.color ??
        Theme.of(context).colorScheme.onSurface;
    final icon = _icons[name];
    if (icon != null) return Icon(icon, size: size, color: tint);
    // U+FE0E işareti emoji yerine düz yazı biçimini seçer
    return Text(
      '$name\uFE0E',
      style: TextStyle(fontSize: size, height: 1, color: tint, fontFamily: 'Burc'),
    );
  }
}
