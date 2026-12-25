import 'package:flutter/material.dart';
import '../../../router/route_names.dart';

/// Ana sayfadaki resimli fal mozaiği
class FortuneMosaic extends StatelessWidget {
  final void Function(String route, {String? type}) onOpen;

  const FortuneMosaic({super.key, required this.onOpen});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AspectRatio(
          aspectRatio: 1.75,
          child: _Tile('kahve', 'Kahve falı', () => onOpen(RouteNames.fortuneUpload), big: true),
        ),
        const SizedBox(height: 10),
        _row([
          _Tile('tarot', 'Günlük tarot', () => onOpen(RouteNames.tarot)),
          _Tile('ruya', 'Rüya yorumu', () => onOpen(RouteNames.dreams)),
          _Tile('burclar', 'Burçlar', () => onOpen(RouteNames.dailyHoroscope)),
        ]),
        const SizedBox(height: 10),
        _row([
          _Tile('uyum', 'Burç uyumu', () => onOpen(RouteNames.synastry)),
          _Tile('harita', 'Doğum haritası', () => onOpen(RouteNames.astroReport, type: 'natal')),
          _Tile('ask', 'Aşk', () => onOpen(RouteNames.astroReport, type: 'love')),
        ]),
        const SizedBox(height: 10),
        AspectRatio(
          aspectRatio: 2.62,
          child: Row(
            children: [
              Expanded(
                child: _Tile('kariyer', 'Kariyer', () => onOpen(RouteNames.astroReport, type: 'career')),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _Tile('buay', 'Bu ay', () => onOpen(RouteNames.astroReport, type: 'monthly')),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _row(List<Widget> tiles) => AspectRatio(
        aspectRatio: 2.3,
        child: Row(
          children: [
            for (var i = 0; i < tiles.length; i++) ...[
              if (i > 0) const SizedBox(width: 10),
              Expanded(child: tiles[i]),
            ],
          ],
        ),
      );
}

class _Tile extends StatelessWidget {
  final String image;
  final String title;
  final VoidCallback onTap;
  final bool big;

  const _Tile(this.image, this.title, this.onTap, {this.big = false});

  @override
  Widget build(BuildContext context) {
    return Material(
      borderRadius: BorderRadius.circular(18),
      clipBehavior: Clip.antiAlias,
      child: Ink.image(
        image: ResizeImage(AssetImage('assets/images/$image.jpg'), width: big ? 960 : 450),
        fit: BoxFit.cover,
        child: InkWell(
          onTap: onTap,
          child: Container(
            alignment: Alignment.bottomLeft,
            padding: EdgeInsets.all(big ? 18 : 10),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment(0, .1),
                end: Alignment.bottomCenter,
                colors: [Color(0x000B0730), Color(0xCC0B0730)],
              ),
            ),
            child: Text(
              title,
              style: TextStyle(
                fontFamily: 'Lora',
                fontWeight: FontWeight.w700,
                color: Colors.white,
                fontSize: big ? 32 : 16,
                height: 1.1,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
