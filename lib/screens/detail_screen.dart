// ============================================================
// FUNGSI: Halaman detail hewan yang menampilkan semua informasi lengkap.
//         Tombol bawah berubah sesuai status:
//           - "Ajukan Adopsi"   → saat hewan available dan belum diajukan
//           - "Bayar Ongkir"    → setelah form adopsi berhasil dikirim
//           - "Diadopsi ✓"      → setelah ongkir lunas (disabled)
// ============================================================

import 'package:flutter/material.dart';
import '../models/animal.dart';
import '../models/wishlist_manager.dart';
import 'adopsi_form_screen.dart';
import 'payment_screen.dart';
import '../models/adopsi_manager.dart';
import '../models/user_session.dart';

class DetailScreen extends StatefulWidget {
  final Animal animal;

  const DetailScreen({super.key, required this.animal});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  final AdopsiManager _adopsiManager = AdopsiManager();
  final WishlistManager _wishlistManager = WishlistManager();

  bool get _sudahDiWishlist => _wishlistManager.sudahDiWishlist(widget.animal);
  bool get _sudahDiajukan => _adopsiManager.sudahDiajukan(widget.animal.id);
  bool get _sudahDiadopsi => _adopsiManager.sudahDiadopsi(widget.animal.id);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF6ED),
      appBar: AppBar(
        backgroundColor: const Color(0xFFE8742A),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          widget.animal.name,
          style: const TextStyle(
              color: Colors.white, fontWeight: FontWeight.w800, fontSize: 20),
        ),
        actions: [
          IconButton(
            icon: Icon(
                _sudahDiWishlist ? Icons.favorite : Icons.favorite_border,
                color: Colors.white),
            onPressed: () {
              final bool sekarangDiWishlist =
                  _wishlistManager.toggleWishlist(widget.animal);
              setState(() {});
              ScaffoldMessenger.of(context).clearSnackBars();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(sekarangDiWishlist
                      ? ' ${widget.animal.name} ditambahkan ke wishlist!'
                      : ' ${widget.animal.name} dihapus dari wishlist.'),
                  duration: const Duration(seconds: 2),
                  backgroundColor: const Color(0xFF7B3F1A),
                ),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildFotoHewan(),
            _buildInfoCepat(),
            _buildNamaDanRas(),
            _buildTraits(),
            _buildDeskripsi(),
            _buildInfoDetail(),
            _buildInfoKesehatan(),
            _buildInfoShelter(),
            _buildTombolBawah(),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildFotoHewan() {
    return Stack(
      children: [
        SizedBox(
          width: double.infinity,
          height: 485,
          child: Image.network(
            widget.animal.photoUrl,
            fit: BoxFit.cover,
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) return child;
              return Container(
                color: const Color(0xFFF5ECD7),
                child: const Center(
                    child:
                        CircularProgressIndicator(color: Color(0xFFE8742A))),
              );
            },
            errorBuilder: (context, error, stackTrace) {
              return Container(
                color: const Color(0xFFF5ECD7),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(widget.animal.speciesIcon,
                          style: const TextStyle(fontSize: 80)),
                      const Text('Foto tidak tersedia',
                          style: TextStyle(color: Color(0xFF9C7455))),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        // Badge "Diadopsi" di atas foto jika sudah diadopsi
        if (_sudahDiadopsi)
          Positioned(
            top: 16,
            left: 16,
            child: Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
              decoration: BoxDecoration(
                color: Colors.green.shade600,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                      color: Colors.black26,
                      blurRadius: 6,
                      offset: const Offset(0, 2))
                ],
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.check_circle, color: Colors.white, size: 16),
                  SizedBox(width: 6),
                  Text(
                    'Sudah Diadopsi',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.w800),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildInfoCepat() {
    // Tentukan teks & ikon status
    String statusIkon;
    String statusNilai;

    if (_sudahDiadopsi) {
      statusIkon = '🏠';
      statusNilai = 'Diadopsi';
    } else if (_sudahDiajukan) {
      statusIkon = '⏳';
      statusNilai = 'Diproses';
    } else if (widget.animal.status == 'available') {
      statusIkon = '✅';
      statusNilai = 'Tersedia';
    } else {
      statusIkon = '⏳';
      statusNilai = 'Diproses';
    }

    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _kartuInfoCepat(ikon: statusIkon, label: 'Status', nilai: statusNilai),
          _kartuInfoCepat(
              ikon: widget.animal.gender == 'jantan' ? '♂' : '♀',
              label: 'Gender',
              nilai: widget.animal.gender == 'jantan' ? 'Jantan' : 'Betina'),
          _kartuInfoCepat(
              ikon: '🎂', label: 'Umur', nilai: widget.animal.ageText),
          _kartuInfoCepat(
              ikon: '⚖️',
              label: 'Berat',
              nilai: '${widget.animal.weight} kg'),
        ],
      ),
    );
  }

  Widget _kartuInfoCepat(
      {required String ikon,
      required String label,
      required String nilai}) {
    return Column(
      children: [
        Text(ikon, style: const TextStyle(fontSize: 22)),
        const SizedBox(height: 4),
        Text(label,
            style: const TextStyle(fontSize: 11, color: Color(0xFF9C7455))),
        Text(nilai,
            style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: Color(0xFF3D1F0A))),
      ],
    );
  }

  Widget _buildNamaDanRas() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(widget.animal.name,
              style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF3D1F0A))),
          const SizedBox(height: 4),
          Text(widget.animal.breed,
              style: const TextStyle(
                  fontSize: 15,
                  color: Color(0xFF9C7455),
                  fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  Widget _buildTraits() {
    if (widget.animal.traits.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Sifat & Karakter',
              style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF7B3F1A))),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: widget.animal.traits
                .map((trait) => Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 5),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF5ECD7),
                        borderRadius: BorderRadius.circular(20),
                        border:
                            Border.all(color: const Color(0xFFE8D5C4)),
                      ),
                      child: Text(trait,
                          style: const TextStyle(
                              fontSize: 12,
                              color: Color(0xFF7B3F1A),
                              fontWeight: FontWeight.w600)),
                    ))
                .toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildDeskripsi() =>
      _buildSection(judul: 'Tentang ${widget.animal.name}', isi: widget.animal.description);

  Widget _buildInfoDetail() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Informasi Detail',
              style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF7B3F1A))),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12)),
            child: Column(children: [
              _barisInfo('Warna', widget.animal.color),
              _barisInfo('Asal', widget.animal.origin),
              _barisInfo('Lokasi', widget.animal.location),
            ]),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoKesehatan() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Informasi Kesehatan',
              style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF7B3F1A))),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12)),
            child: Column(children: [
              _barisInfoDenganIkon(
                label: 'Vaksinasi',
                nilai: widget.animal.vaccinated == 'ya'
                    ? 'Sudah Lengkap'
                    : widget.animal.vaccinated == 'sebagian'
                        ? 'Sebagian'
                        : 'Belum',
                ikon: widget.animal.vaccinated == 'ya'
                    ? Icons.check_circle
                    : widget.animal.vaccinated == 'sebagian'
                        ? Icons.warning_amber_rounded
                        : Icons.cancel,
                warnaIkon: widget.animal.vaccinated == 'ya'
                    ? Colors.green
                    : widget.animal.vaccinated == 'sebagian'
                        ? Colors.orange
                        : Colors.red,
              ),
              _barisInfoDenganIkon(
                label: 'Sterilisasi',
                nilai: widget.animal.sterilized ? 'Sudah' : 'Belum',
                ikon: widget.animal.sterilized
                    ? Icons.check_circle
                    : Icons.cancel,
                warnaIkon:
                    widget.animal.sterilized ? Colors.green : Colors.red,
              ),
              if (widget.animal.healthNotes.isNotEmpty)
                _barisInfo('Catatan', widget.animal.healthNotes),
            ]),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoShelter() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: const Color(0xFFFFF3E8),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFE8D5C4)),
        ),
        child: Row(children: [
          const Text('🏠', style: TextStyle(fontSize: 28)),
          const SizedBox(width: 12),
          Expanded(
              child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Shelter / Penampungan',
                  style: TextStyle(fontSize: 12, color: Color(0xFF9C7455))),
              Text(widget.animal.shelterName,
                  style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF7B3F1A))),
              Text(widget.animal.location,
                  style: const TextStyle(
                      fontSize: 12, color: Color(0xFF9C7455))),
            ],
          )),
        ]),
      ),
    );
  }

  // ── TOMBOL BAWAH (berubah sesuai status) ──────────────────────
  Widget _buildTombolBawah() {
    if (_sudahDiadopsi) {
      // Status: Sudah diadopsi — tombol disabled hijau
      return _buildTombol(
        label: '✓ ${widget.animal.name} Sudah Diadopsi',
        warna: Colors.green.shade500,
        aktif: false,
        onTap: null,
      );
    }

    if (_sudahDiajukan) {
      // Status: Form sudah diajukan, belum bayar ongkir — tombol bayar ongkir
      return _buildTombol(
        label: 'Bayar Ongkir ${widget.animal.name}',
        warna: const Color(0xFFE8742A),
        aktif: true,
        onTap: () => _kePaymentScreen(context),
      );
    }

    // Status: belum diajukan
    final bool bisaDiadopsi = widget.animal.status == 'available';
    return _buildTombol(
      label: bisaDiadopsi
          ? 'Ajukan Adopsi ${widget.animal.name}'
          : 'Sedang Diproses',
      warna: const Color(0xFFE8742A),
      aktif: bisaDiadopsi,
      onTap: bisaDiadopsi ? () => _tampilkanDialogAdopsi(context) : null,
    );
  }

  Widget _buildTombol({
    required String label,
    required Color warna,
    required bool aktif,
    required VoidCallback? onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      child: SizedBox(
        width: double.infinity,
        height: 54,
        child: ElevatedButton(
          onPressed: aktif ? onTap : null,
          style: ElevatedButton.styleFrom(
            backgroundColor: warna,
            disabledBackgroundColor:
                aktif ? warna : Colors.grey.shade300,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14)),
          ),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w800,
              color: aktif ? Colors.white : Colors.grey.shade500,
            ),
          ),
        ),
      ),
    );
  }

  // ── NAVIGASI ──────────────────────────────────────────────────

  void _kePaymentScreen(BuildContext context) {
    Navigator.push<bool>(
      context,
      MaterialPageRoute(
          builder: (_) => PaymentScreen(animal: widget.animal)),
    ).then((sukses) {
      if (sukses == true && mounted) {
        setState(() {}); 
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
                'Selamat! ${widget.animal.name} resmi jadi bagian keluargamu!'),
            backgroundColor: Colors.green.shade700,
            duration: const Duration(seconds: 3),
          ),
        );
      }
    });
  }

  void _tampilkanDialogAdopsi(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text('Adopsi ${widget.animal.name}?',
            style: const TextStyle(fontWeight: FontWeight.w800)),
        content: Text(
          'Kamu akan mengajukan permintaan adopsi untuk ${widget.animal.name} '
          '(${widget.animal.breed}) dari ${widget.animal.shelterName}.\n\n'
          'Apakah kamu sudah siap memberikan rumah yang penuh cinta?',
          style: const TextStyle(height: 1.5),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Batal',
                style: TextStyle(color: Color(0xFF9C7455))),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              Navigator.push<bool>(
                context,
                MaterialPageRoute(
                  builder: (_) => AdopsiFormScreen(
                    animal: widget.animal,
                    namaUser: UserSession().nama,
                    emailUser: UserSession().email,
                  ),
                ),
              ).then((berhasil) {
                if (berhasil == true && mounted) {
                  _adopsiManager.tandaiSudahDiajukan(widget.animal.id);
                  setState(() {});
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                          'Pengajuan adopsi ${widget.animal.name} berhasil, jangan lupa untuk membayar Ongkir!'),
                      backgroundColor: const Color(0xFF7B3F1A),
                      duration: const Duration(seconds: 3),
                    ),
                  );
                }
              });
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFE8742A),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
            ),
            child: const Text('Ya, Ajukan!',
                style: TextStyle(
                    color: Colors.white, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  // ── WIDGET HELPERS ─────────────────────────────────────────────

  Widget _buildSection({required String judul, required String isi}) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(judul,
              style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF7B3F1A))),
          const SizedBox(height: 6),
          Text(isi,
              style: const TextStyle(
                  fontSize: 14, color: Color(0xFF3D1F0A), height: 1.6)),
        ],
      ),
    );
  }

  Widget _barisInfo(String label, String nilai) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
              width: 90,
              child: Text(label,
                  style: const TextStyle(
                      fontSize: 13, color: Color(0xFF9C7455)))),
          const Text(': ',
              style: TextStyle(color: Color(0xFF9C7455))),
          Expanded(
              child: Text(nilai,
                  style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF3D1F0A)))),
        ],
      ),
    );
  }

  Widget _barisInfoDenganIkon({
    required String label,
    required String nilai,
    required IconData ikon,
    required Color warnaIkon,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(children: [
        SizedBox(
            width: 90,
            child: Text(label,
                style: const TextStyle(
                    fontSize: 13, color: Color(0xFF9C7455)))),
        const Text(': ',
            style: TextStyle(color: Color(0xFF9C7455))),
        Icon(ikon, size: 16, color: warnaIkon),
        const SizedBox(width: 4),
        Text(nilai,
            style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: warnaIkon)),
      ]),
    );
  }
}