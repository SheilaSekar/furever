// ============================================================
// FUNGSI: Widget kartu hewan yang dapat digunakan berulang kali.
//         Badge status sekarang support 4 kondisi:
//           ✅ Tersedia    -> belum diajukan, available
//           ⏳ Diproses    -> form sudah diajukan, belum bayar ongkir
//           🚚 Bayar Ongkir -> sudah diajukan, menunggu pembayaran
//           🏠 Diadopsi   -> sudah lunas bayar ongkir
// ============================================================

import 'package:flutter/material.dart';
import '../models/animal.dart';
import '../screens/detail_screen.dart';

class AnimalCard extends StatelessWidget {
  final Animal animal;
  final bool sudahDiajukan;
  final bool sudahDiadopsi;

  const AnimalCard({
    super.key,
    required this.animal,
    this.sudahDiajukan = false,
    this.sudahDiadopsi = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailScreen(animal: animal),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.0),
          boxShadow: [
            BoxShadow(
              color: Colors.brown.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── FOTO dengan overlay badge "Diadopsi" ──────────────
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(16.0),
                    topRight: Radius.circular(16.0),
                  ),
                  child: Image.network(
                    animal.photoUrl,
                    height: 150,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return Container(
                        height: 150,
                        color: const Color(0xFFF5ECD7),
                        child: const Center(
                          child: CircularProgressIndicator(
                            color: Color(0xFFE8742A),
                          ),
                        ),
                      );
                    },
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        height: 150,
                        color: const Color(0xFFF5ECD7),
                        child: Center(
                          child: Text(
                            animal.speciesIcon,
                            style: const TextStyle(fontSize: 60),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                // Overlay gelap + ikon centang saat sudah diadopsi
                if (sudahDiadopsi)
                  ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(16.0),
                      topRight: Radius.circular(16.0),
                    ),
                    child: Container(
                      height: 150,
                      width: double.infinity,
                      color: Colors.black.withOpacity(0.35),
                      child: const Center(
                        child: Icon(
                          Icons.check_circle_rounded,
                          color: Colors.white,
                          size: 48,
                        ),
                      ),
                    ),
                  ),
              ],
            ),

            // ── INFO HEWAN ────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          animal.name,
                          style: const TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 15,
                            color: Color(0xFF3D1F0A),
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Text(
                        animal.gender == 'jantan' ? '♂' : '♀',
                        style: TextStyle(
                          fontSize: 16,
                          color: animal.gender == 'jantan'
                              ? Colors.blue.shade400
                              : Colors.pink.shade300,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 4),

                  Text(
                    animal.breed,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF9C7455),
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),

                  const SizedBox(height: 6),

                  Row(
                    children: [
                      const Icon(Icons.cake_outlined,
                          size: 12, color: Color(0xFF9C7455)),
                      const SizedBox(width: 3),
                      Text(
                        animal.ageText,
                        style: const TextStyle(
                            fontSize: 11, color: Color(0xFF9C7455)),
                      ),
                      const SizedBox(width: 8),
                      const Icon(Icons.location_on_outlined,
                          size: 12, color: Color(0xFF9C7455)),
                      const SizedBox(width: 2),
                      Expanded(
                        child: Text(
                          animal.location.split(',').first,
                          style: const TextStyle(
                              fontSize: 11, color: Color(0xFF9C7455)),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  // ── BADGE STATUS ──────────────────────────────
                  _buildBadgeStatus(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBadgeStatus() {
    late String teks;
    late Color bgColor;
    late Color textColor;

    if (sudahDiadopsi) {
      teks = '🏠 Diadopsi';
      bgColor = Colors.green.shade50;
      textColor = Colors.green.shade700;
    } else if (sudahDiajukan) {
      teks = '🚚 Bayar Ongkir';
      bgColor = Colors.orange.shade50;
      textColor = Colors.orange.shade700;
    } else if (animal.status == 'available') {
      teks = '✅ Tersedia';
      bgColor = Colors.green.shade50;
      textColor = Colors.green.shade700;
    } else if (animal.status == 'pending') {
      teks = '⏳ Diproses';
      bgColor = Colors.orange.shade50;
      textColor = Colors.orange.shade700;
    } else {
      teks = '🏠 Teradopsi';
      bgColor = Colors.grey.shade100;
      textColor = Colors.grey.shade600;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(50),
      ),
      child: Text(
        teks,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.bold,
          color: textColor,
        ),
      ),
    );
  }
}