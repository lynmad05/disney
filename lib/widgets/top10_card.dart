import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';

class Top10Card extends StatelessWidget {
  final Map<String, dynamic> item;
  final int rank;

  const Top10Card({super.key, required this.item, required this.rank});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 140,
      margin: const EdgeInsets.only(right: 16),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: CachedNetworkImage(
              imageUrl: item['imageUrl'],
              height: 200,
              width: 140,
              fit: BoxFit.cover,
              placeholder: (_, __) => Container(
                height: 200,
                color: const Color(0xFF1A2333),
              ),
              errorWidget: (_, __, ___) => Container(
                height: 200,
                color: const Color(0xFF1A2333),
                child: Center(
                  child: Text(item['title'],
                    textAlign: TextAlign.center,
                    style: GoogleFonts.roboto(fontSize: 11, color: Colors.white70),
                  ),
                ),
              ),
            ),
          ),
          // Número del ranking
          Positioned(
            top: 8,
            left: 8,
            child: Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: const Color(0xFF00D4FF),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Center(
                child: Text(
                  '$rank',
                  style: GoogleFonts.oswald(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Colors.black,
                  ),
                ),
              ),
            ),
          ),
          // Rating
          Positioned(
            bottom: 36,
            left: 8,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: Colors.black54,
                borderRadius: BorderRadius.circular(3),
              ),
              child: Text(
                item['rating'],
                style: GoogleFonts.roboto(fontSize: 10, color: Colors.white),
              ),
            ),
          ),
          // Título abajo
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.all(6),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [Colors.black87, Colors.transparent],
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(8),
                  bottomRight: Radius.circular(8),
                ),
              ),
              child: Text(
                item['title'],
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.roboto(fontSize: 10, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}