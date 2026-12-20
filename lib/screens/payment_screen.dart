// ============================================================
// FUNGSI: Halaman alur pembayaran ongkir adopsi hewan.
// ============================================================

import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/animal.dart';
import '../models/adopsi_manager.dart';

class PaymentScreen extends StatefulWidget {
  final Animal animal;
  const PaymentScreen({super.key, required this.animal});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  // 0 = pilih bank, 1 = VA + invoice, 2 = sukses
  int _tahap = 0;

  String? _bankDipilih;
  String? _nomorVA;
  String? _nomorInvoice;
  bool _sedangCekPembayaran = false;

  late final int _ongkirBase;
  late final int _biayaAdmin;
  late final int _totalBayar;
  late final DateTime _waktuTransaksi;

  final List<Map<String, dynamic>> _daftarBank = [
    {'nama': 'BCA',        'logo': 'assets/img/bca.png',    'warna': const Color(0xFF0055A5)},
    {'nama': 'BNI',        'logo': 'assets/img/bni.png',    'warna': const Color(0xFF009958)},
    {'nama': 'BRI',        'logo': 'assets/img/bri.png',    'warna': const Color(0xFF003082)},
    {'nama': 'Mandiri',    'logo': 'assets/img/mandiri.png','warna': const Color(0xFF003F8A)},
    {'nama': 'BSI',        'logo': 'assets/img/bsi.png',    'warna': const Color(0xFF2E8B57)},
    {'nama': 'CIMB Niaga', 'logo': 'assets/img/cimb.png',  'warna': const Color(0xFFCC0000)},
  ];

  @override
  void initState() {
    super.initState();
    _ongkirBase = _hitungOngkir(widget.animal.location);
    _biayaAdmin = 2500;
    _totalBayar = _ongkirBase + _biayaAdmin;
    _waktuTransaksi = DateTime.now();
  }

  int _hitungOngkir(String lokasi) {
    final lok = lokasi.toLowerCase();
    if (lok.contains('bandung') || lok.contains('jawa barat')) return 15000;
    if (lok.contains('jakarta')) return 20000;
    if (lok.contains('surabaya') || lok.contains('jawa timur')) return 35000;
    if (lok.contains('yogyakarta')) return 25000;
    if (lok.contains('bali')) return 55000;
    return 30000;
  }

  String _generateVA(String bank) {
    final rng = Random();
    final prefix = {
      'BCA': '1234', 'BNI': '8808', 'BRI': '8885',
      'Mandiri': '8884', 'BSI': '9347', 'CIMB Niaga': '9200',
    }[bank] ?? '0000';
    return '$prefix${List.generate(12, (_) => rng.nextInt(10)).join()}';
  }

  String _generateInvoice() {
    final rng = Random();
    return 'INV-FE-${List.generate(8, (_) => rng.nextInt(10)).join()}';
  }

  String _formatRupiah(int nominal) {
    final s = nominal.toString();
    final result = StringBuffer();
    for (int i = 0; i < s.length; i++) {
      if (i > 0 && (s.length - i) % 3 == 0) result.write('.');
      result.write(s[i]);
    }
    return 'Rp ${result.toString()}';
  }

  void _pilihBank(String bank) {
    setState(() {
      _bankDipilih = bank;
      _nomorVA = _generateVA(bank);
      _nomorInvoice = _generateInvoice();
      _tahap = 1;
    });
  }

  Future<void> _cekPembayaran() async {
    setState(() => _sedangCekPembayaran = true);
    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;
    AdopsiManager().tandaiSudahBayarOngkir(widget.animal.id);
    setState(() {
      _sedangCekPembayaran = false;
      _tahap = 2;
    });
  }

  // Warna pastel solid per bank (cocok untuk background logo)
  Color _pastelBank(String bank) {
    switch (bank) {
      case 'BCA':        return const Color(0xFFD6E8F7); // biru muda
      case 'BNI':        return const Color(0xFFD0EDE0); // hijau muda
      case 'BRI':        return const Color(0xFFD0D9ED); // biru navy muda
      case 'Mandiri':    return const Color(0xFFD0D9ED); // biru tua muda
      case 'BSI':        return const Color(0xFFD4EBE0); // hijau sage muda
      case 'CIMB Niaga': return const Color(0xFFF2D5D5); // merah muda
      default:           return const Color(0xFFEEEEEE);
    }
  }

  // Helper: tampilkan logo bank, fallback ke initial teks kalau gagal load
  Widget _logoBank(String assetPath, {double size = 28}) {
    return Image.asset(
      assetPath,
      width: size,
      height: size,
      fit: BoxFit.contain,
      errorBuilder: (_, __, ___) {
        // fallback: kotak warna dengan huruf awal bank
        final namaBank = assetPath
            .split('/')
            .last
            .replaceAll('.png', '')
            .toUpperCase();
        return Text(
          namaBank.isNotEmpty ? namaBank[0] : '?',
          style: TextStyle(
              fontSize: size * 0.6,
              fontWeight: FontWeight.w900,
              color: Colors.white),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF6ED),
      appBar: AppBar(
        backgroundColor: const Color(0xFFE8742A),
        leading: _tahap < 2
            ? IconButton(
                icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
                onPressed: () {
                  if (_tahap == 0) {
                    Navigator.pop(context);
                  } else {
                    setState(() => _tahap = 0);
                  }
                },
              )
            : null,
        automaticallyImplyLeading: false,
        title: Text(
          _tahap == 0
              ? 'Pilih Metode Pembayaran'
              : _tahap == 1
                  ? 'Detail Pembayaran'
                  : 'Pembayaran Berhasil!',
          style: const TextStyle(
              color: Colors.white, fontWeight: FontWeight.w800, fontSize: 18),
        ),
      ),
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        child: _tahap == 0
            ? _buildPilihBank()
            : _tahap == 1
                ? _buildVADanInvoice()
                : _buildSukses(),
      ),
    );
  }

  // ── TAHAP 0: Pilih Bank ───────────────────────────────────────
  Widget _buildPilihBank() {
    return SingleChildScrollView(
      key: const ValueKey(0),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildRingkasanHewan(),
          const SizedBox(height: 16),
          _buildKartuOngkir(),
          const SizedBox(height: 20),
          const Text(
            'Pilih Bank Transfer',
            style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: Color(0xFF7B3F1A)),
          ),
          const SizedBox(height: 12),
          ...(_daftarBank.map((bank) => _itemBank(bank))),
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  Widget _buildRingkasanHewan() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
              color: Colors.brown.withOpacity(0.08),
              blurRadius: 8,
              offset: const Offset(0, 3)),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.network(
              widget.animal.photoUrl,
              width: 64, height: 64, fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                width: 64, height: 64,
                color: const Color(0xFFF5ECD7),
                child: Center(
                    child: Text(widget.animal.speciesIcon,
                        style: const TextStyle(fontSize: 32))),
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(widget.animal.name,
                    style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF3D1F0A))),
                Text(widget.animal.breed,
                    style: const TextStyle(
                        fontSize: 12, color: Color(0xFF9C7455))),
                const SizedBox(height: 4),
                Text(widget.animal.shelterName,
                    style: const TextStyle(
                        fontSize: 11, color: Color(0xFF9C7455))),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildKartuOngkir() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF3E8),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE8D5C4)),
      ),
      child: Column(
        children: [
          _barisRingkas('Ongkos Kirim', _formatRupiah(_ongkirBase)),
          const Divider(height: 14, color: Color(0xFFE8D5C4)),
          _barisRingkas('Biaya Admin', _formatRupiah(_biayaAdmin)),
          const Divider(height: 14, color: Color(0xFFE8D5C4)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Total Bayar',
                  style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF3D1F0A))),
              Text(_formatRupiah(_totalBayar),
                  style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFFE8742A))),
            ],
          ),
        ],
      ),
    );
  }

  Widget _barisRingkas(String label, String nilai) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label,
            style: const TextStyle(fontSize: 13, color: Color(0xFF9C7455))),
        Text(nilai,
            style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: Color(0xFF3D1F0A))),
      ],
    );
  }

  Widget _itemBank(Map<String, dynamic> bank) {
    return GestureDetector(
      onTap: () => _pilihBank(bank['nama'] as String),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
                color: Colors.brown.withOpacity(0.07),
                blurRadius: 6,
                offset: const Offset(0, 2)),
          ],
        ),
        child: Row(
          children: [
            // Logo bank dalam kotak warna
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: _pastelBank(bank['nama'] as String),
                borderRadius: BorderRadius.circular(10),
              ),
              padding: const EdgeInsets.all(6),
              child: _logoBank(bank['logo'] as String, size: 32),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                'Transfer ${bank['nama']}',
                style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF3D1F0A)),
              ),
            ),
            const Icon(Icons.chevron_right, color: Color(0xFF9C7455)),
          ],
        ),
      ),
    );
  }

  // ── TAHAP 1: VA + Invoice + Tombol Cek Bayar (satu halaman) ──
  Widget _buildVADanInvoice() {
    final bankInfo = _daftarBank.firstWhere((b) => b['nama'] == _bankDipilih);
    final warna = bankInfo['warna'] as Color;
    final now = _waktuTransaksi;
    final tglStr =
        '${now.day.toString().padLeft(2, '0')}/${now.month.toString().padLeft(2, '0')}/${now.year}';
    final jamStr =
        '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')} WIB';

    return SingleChildScrollView(
      key: const ValueKey(1),
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Header bank pakai logo asli ──────────────────────
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 20),
            decoration: BoxDecoration(
              color: warna,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                // Logo bank di header — bg warna pastel brand
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: _pastelBank(_bankDipilih ?? ''),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  padding: const EdgeInsets.all(8),
                  child: _logoBank(bankInfo['logo'] as String, size: 32),
                ),
                const SizedBox(width: 14),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Transfer ${bankInfo['nama']}',
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 17,
                            fontWeight: FontWeight.w800)),
                    const Text('Virtual Account',
                        style: TextStyle(
                            color: Colors.white70, fontSize: 12)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // ── Kartu Nomor VA ────────────────────────────────────
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                    color: Colors.brown.withOpacity(0.08),
                    blurRadius: 8,
                    offset: const Offset(0, 3))
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Nomor Virtual Account',
                    style: TextStyle(
                        fontSize: 12, color: Color(0xFF9C7455))),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        _nomorVA ?? '',
                        style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w900,
                            color: Color(0xFF3D1F0A),
                            letterSpacing: 1.8),
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Clipboard.setData(
                            ClipboardData(text: _nomorVA ?? ''));
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Nomor VA disalin!'),
                            duration: Duration(seconds: 1),
                            backgroundColor: Color(0xFF7B3F1A),
                          ),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: const Color(0xFFE8742A).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.copy,
                                size: 14, color: Color(0xFFE8742A)),
                            SizedBox(width: 4),
                            Text('Salin',
                                style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFFE8742A))),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const Divider(height: 20, color: Color(0xFFF0E4D4)),
                _barisRingkas('Total Bayar', _formatRupiah(_totalBayar)),
                const SizedBox(height: 4),
                _barisRingkas('Untuk adopsi', widget.animal.name),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // ── Cara Bayar ────────────────────────────────────────
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF8F0),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFE8D5C4)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Cara Bayar:',
                    style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF7B3F1A))),
                const SizedBox(height: 8),
                _langkahBayar('1', 'Buka app $_bankDipilih atau ATM'),
                _langkahBayar(
                    '2', 'Pilih menu Transfer → Virtual Account'),
                _langkahBayar('3', 'Masukkan nomor VA di atas'),
                _langkahBayar('4',
                    'Konfirmasi jumlah ${_formatRupiah(_totalBayar)}'),
                _langkahBayar('5', 'Selesaikan pembayaran'),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // ── Invoice ───────────────────────────────────────────
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                    color: Colors.brown.withOpacity(0.08),
                    blurRadius: 8,
                    offset: const Offset(0, 3))
              ],
            ),
            child: Column(
              children: [
                // Header invoice dengan logo bank kecil
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                      vertical: 14, horizontal: 18),
                  decoration: const BoxDecoration(
                    color: Color(0xFFFFF3E8),
                    borderRadius:
                        BorderRadius.vertical(top: Radius.circular(16)),
                  ),
                  child: Row(
                    children: [
                      // Logo bank kecil di invoice
                      Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: _pastelBank(_bankDipilih ?? ''),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        padding: const EdgeInsets.all(4),
                        child: _logoBank(bankInfo['logo'] as String,
                            size: 24),
                      ),
                      const SizedBox(width: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Invoice Pembayaran',
                              style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w800,
                                  color: Color(0xFF7B3F1A))),
                          Text(_nomorInvoice ?? '',
                              style: const TextStyle(
                                  fontSize: 11,
                                  color: Color(0xFF9C7455))),
                        ],
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.orange.shade100,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text('⏳ Pending',
                            style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                                color: Colors.orange.shade700)),
                      ),
                    ],
                  ),
                ),

                // Detail invoice
                Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    children: [
                      _barisInvoice('Tanggal', tglStr),
                      _barisInvoice('Waktu', jamStr),
                      _barisInvoice(
                          'Metode', 'VA ${_bankDipilih ?? ''}'),
                      _barisInvoice('No. VA', _nomorVA ?? ''),
                      const Divider(
                          height: 20, color: Color(0xFFF0E4D4)),
                      _barisInvoice('Hewan', widget.animal.name),
                      _barisInvoice('Ras', widget.animal.breed),
                      _barisInvoice(
                          'Shelter', widget.animal.shelterName),
                      const Divider(
                          height: 20, color: Color(0xFFF0E4D4)),
                      _barisInvoice(
                          'Ongkos Kirim', _formatRupiah(_ongkirBase)),
                      _barisInvoice(
                          'Biaya Admin', _formatRupiah(_biayaAdmin)),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('TOTAL',
                              style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w900,
                                  color: Color(0xFF3D1F0A))),
                          Text(_formatRupiah(_totalBayar),
                              style: const TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.w900,
                                  color: Color(0xFFE8742A))),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // ── Tombol Cek Pembayaran ─────────────────────────────
          SizedBox(
            width: double.infinity,
            height: 54,
            child: ElevatedButton.icon(
              onPressed:
                  _sedangCekPembayaran ? null : _cekPembayaran,
              icon: _sedangCekPembayaran
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                          strokeWidth: 2, color: Colors.white))
                  : const Icon(Icons.refresh, color: Colors.white),
              label: Text(
                _sedangCekPembayaran
                    ? 'Mengecek Pembayaran...'
                    : 'Cek Pembayaran',
                style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: Colors.white),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFE8742A),
                disabledBackgroundColor: Colors.grey.shade300,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _langkahBayar(String nomor, String teks) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 20, height: 20,
            decoration: BoxDecoration(
              color: const Color(0xFFE8742A),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Center(
              child: Text(nomor,
                  style: const TextStyle(
                      fontSize: 10,
                      color: Colors.white,
                      fontWeight: FontWeight.bold)),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(teks,
                style: const TextStyle(
                    fontSize: 12, color: Color(0xFF7B3F1A))),
          ),
        ],
      ),
    );
  }

  Widget _barisInvoice(String label, String nilai) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 90,
            child: Text(label,
                style: const TextStyle(
                    fontSize: 12, color: Color(0xFF9C7455))),
          ),
          const Text(': ',
              style: TextStyle(fontSize: 12, color: Color(0xFF9C7455))),
          Expanded(
            child: Text(nilai,
                style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF3D1F0A))),
          ),
        ],
      ),
    );
  }

  // ── TAHAP 2: Sukses ───────────────────────────────────────────
  Widget _buildSukses() {
    return Center(
      key: const ValueKey(2),
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 120, height: 120,
              decoration: BoxDecoration(
                color: Colors.green.shade50,
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.check_circle_rounded,
                  size: 80, color: Colors.green.shade500),
            ),
            const SizedBox(height: 24),
            const Text(
              'Pembayaran Berhasil! 🎉',
              style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF3D1F0A)),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            Text(
              '${widget.animal.name} resmi menjadi anggota keluargamu!\n'
              'Ongkir sebesar ${_formatRupiah(_totalBayar)} telah diterima.\n'
              'Tim Furever akan segera menghubungimu untuk proses pengiriman.',
              style: const TextStyle(
                  fontSize: 14,
                  color: Color(0xFF9C7455),
                  height: 1.6),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.green.shade50,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                'No. Invoice: ${_nomorInvoice ?? ''}',
                style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: Colors.green.shade700),
              ),
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              height: 54,
              child: ElevatedButton.icon(
                onPressed: () => Navigator.pop(context, true),
                icon: const Icon(Icons.home, color: Colors.white),
                label: const Text(
                  'Kembali ke Detail Hewan',
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: Colors.white),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green.shade500,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}