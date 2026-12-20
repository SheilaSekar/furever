// ============================================================
// FILE: lib/screens/adopsi_form_screen.dart
// ============================================================

import 'package:flutter/material.dart';
import '../models/animal.dart';

class AdopsiFormScreen extends StatefulWidget {
  final Animal animal;
  final String namaUser;
  final String emailUser;

  const AdopsiFormScreen({
    super.key,
    required this.animal,
    required this.namaUser,
    required this.emailUser,
  });

  @override
  State<AdopsiFormScreen> createState() => _AdopsiFormScreenState();
}

class _AdopsiFormScreenState extends State<AdopsiFormScreen> {
  int _stepSaatIni = 0;

  // ── STEP 1 ───────────────────────────────────────────────────
  final _namaCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _waCtrl = TextEditingController();
  final _pekerjaanCtrl = TextEditingController();
  final _alamatCtrl = TextEditingController();

  // ── STEP 2 ───────────────────────────────────────────────────
  String? _tipeRumah;
  bool? _adaHalaman;
  bool? _adaPagar;
  final _dewasaCtrl = TextEditingController();
  final _anakCtrl = TextEditingController();
  final _hewanLainCtrl = TextEditingController();

  // ── STEP 3 ───────────────────────────────────────────────────
  bool? _pernahPelihara;
  String? _waktuPerHari;
  final List<String> _penjagaSaatPergi = [];
  final _alasanCtrl = TextEditingController();

  // ── STEP 4: ──────────────────────────────────────────────────
  bool _setujuSyarat = false;
  bool _pernyataanBenar = false;

  @override
  void initState() {
    super.initState();
    _namaCtrl.text = widget.namaUser;
    _emailCtrl.text = widget.emailUser;
  }

  @override
  void dispose() {
    for (final c in [
      _namaCtrl, _emailCtrl, _waCtrl, _pekerjaanCtrl, _alamatCtrl,
      _dewasaCtrl, _anakCtrl, _hewanLainCtrl, _alasanCtrl,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  bool _validasiStep() {
    switch (_stepSaatIni) {
      case 0:
        if (_namaCtrl.text.trim().isEmpty || _waCtrl.text.trim().isEmpty || _alamatCtrl.text.trim().isEmpty) {
          _tampilkanPesan('Mohon isi semua field wajib (*)');
          return false;
        }
        return true;
      case 1:
        if (_tipeRumah == null || _adaHalaman == null || _adaPagar == null || _dewasaCtrl.text.trim().isEmpty) {
          _tampilkanPesan('Mohon lengkapi pilihan dan jumlah penghuni');
          return false;
        }
        return true;
      case 2:
        if (_pernahPelihara == null || _waktuPerHari == null || _alasanCtrl.text.trim().isEmpty) {
          _tampilkanPesan('Mohon lengkapi semua field wajib (*)');
          return false;
        }
        return true;
      default:
        return true;
    }
  }

  void _tampilkanPesan(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg), backgroundColor: const Color(0xFF7B3F1A), duration: const Duration(seconds: 2)),
    );
  }

  void _lanjut() {
    if (!_validasiStep()) return;
    setState(() => _stepSaatIni++);
  }

  void _kembali() {
    if (_stepSaatIni == 0) {
      Navigator.pop(context);
    } else {
      setState(() => _stepSaatIni--);
    }
  }

  static const _orange = Color(0xFFE8742A);
  static const _coklatMuda = Color(0xFF9C7455);
  static const _bg = Color(0xFFFDF6ED);
  static const _bgKartu = Color(0xFFFFF3E8);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      appBar: AppBar(
        backgroundColor: _orange,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: _kembali,
        ),
        title: const Text('Formulir Pengajuan Adopsi',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800)),
      ),
      body: Column(
        children: [
          _buildHeader(),
          _buildStepIndicator(),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: _buildKontenStep(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      child: RichText(
        text: TextSpan(
          style: const TextStyle(fontSize: 13, color: Color(0xFF3D1F0A)),
          children: [
            const TextSpan(text: 'Lengkapi data di bawah ini untuk memulai proses adopsi untuk '),
            TextSpan(text: widget.animal.name, style: const TextStyle(fontWeight: FontWeight.w800)),
            const TextSpan(text: '.'),
          ],
        ),
      ),
    );
  }

  Widget _buildStepIndicator() {
    final steps = ['Informasi\nPribadi', 'Lingkungan\nRumah', 'Pengalaman\n& Alasan', 'Konfirmasi'];
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      child: Row(
        children: List.generate(steps.length * 2 - 1, (i) {
          if (i.isOdd) {
            final selesai = _stepSaatIni > i ~/ 2;
            return Expanded(child: Container(height: 2, color: selesai ? Colors.green : Colors.grey.shade300));
          }
          final idx = i ~/ 2;
          final aktif = idx == _stepSaatIni;
          final selesai = idx < _stepSaatIni;
          return Column(
            children: [
              Container(
                width: 34, height: 34,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: selesai ? Colors.green : aktif ? _orange : Colors.grey.shade200,
                ),
                child: Center(
                  child: selesai
                      ? const Icon(Icons.check, color: Colors.white, size: 18)
                      : Text('${idx + 1}', style: TextStyle(fontWeight: FontWeight.w800, color: aktif ? Colors.white : _coklatMuda)),
                ),
              ),
              const SizedBox(height: 4),
              Text(steps[idx],
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 10,
                  fontWeight: aktif ? FontWeight.w700 : FontWeight.w400,
                  color: aktif ? _orange : selesai ? Colors.green : _coklatMuda),
              ),
            ],
          );
        }),
      ),
    );
  }

  Widget _buildKontenStep() {
    switch (_stepSaatIni) {
      case 0: return _buildStep1();
      case 1: return _buildStep2();
      case 2: return _buildStep3();
      case 3: return _buildStep4();
      default: return const SizedBox.shrink();
    }
  }

  // ============================================================
  // STEP 1
  // ============================================================
  Widget _buildStep1() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _judulStep('Informasi Pribadi', 'Pastikan data yang Anda masukkan adalah data terbaru dan valid untuk mempermudah tim verifikasi kami.'),
        const SizedBox(height: 16),
        _kartuForm(children: [
          Row(children: [
            Expanded(child: _fieldInput(label: 'Nama Lengkap Sesuai KTP *', ctrl: _namaCtrl, hint: 'Nama lengkap')),
            const SizedBox(width: 12),
            Expanded(child: _fieldInput(label: 'Alamat Email *', ctrl: _emailCtrl, hint: 'email@contoh.com', keyboard: TextInputType.emailAddress)),
          ]),
          const SizedBox(height: 12),
          Row(children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _labelField('Nomor WhatsApp *'),
                  const SizedBox(height: 6),
                  Row(children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF5ECD7),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: const Color(0xFFE8D5C4)),
                      ),
                      child: const Text('+62', style: TextStyle(fontWeight: FontWeight.w700, color: Color(0xFF3D1F0A))),
                    ),
                    const SizedBox(width: 8),
                    Expanded(child: TextField(controller: _waCtrl, keyboardType: TextInputType.phone, decoration: _inputDeco('812-3456-7890'))),
                  ]),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Expanded(child: _fieldInput(label: 'Pekerjaan Saat Ini *', ctrl: _pekerjaanCtrl, hint: 'Contoh: Digital Designer')),
          ]),
          const SizedBox(height: 12),
          _fieldInput(label: 'Alamat Lengkap *', ctrl: _alamatCtrl, hint: 'Jl. Nama Jalan No. XX, Kelurahan, Kecamatan, Kota'),
        ]),
        const SizedBox(height: 16),
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _kartuInfo('💡', 'Tips Pengisian', 'Sertakan informasi selengkap mungkin. Tim kami memprioritaskan calon adopter yang memberikan gambaran jelas mengenai kesiapan mereka.'),
              const SizedBox(width: 12),
              _kartuInfo('🛡️', 'Data Aman', 'Data Anda dijamin aman dan hanya digunakan untuk proses seleksi adopsi hewan.'),
            ],
          ),
        ),
        const SizedBox(height: 20),
        _tombolNavigasi(kiri: 'Batalkan', kanan: 'Selanjutnya', onKiri: _kembali, onKanan: _lanjut),
      ],
    );
  }

  // ============================================================
  // STEP 2
  // ============================================================
  Widget _buildStep2() {
    final tipeOptions = [
      {'key': 'tapak', 'label': 'Rumah Tapak', 'sub': 'Memiliki area luar ruangan atau taman.', 'icon': '🏡'},
      {'key': 'apartemen', 'label': 'Apartemen / Kondominium', 'sub': 'Lantai bertingkat dengan akses terbatas.', 'icon': '🏢'},
      {'key': 'kost', 'label': 'Kost / Kontrakan', 'sub': 'Tempat tinggal sewa per kamar/unit.', 'icon': '🏘️'},
      {'key': 'lainnya', 'label': 'Lainnya', 'sub': 'Tipe hunian lainnya.', 'icon': '📍'},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _judulStep('Lingkungan Rumah', 'Bantu kami memastikan bahwa rumah Anda adalah tempat yang aman dan nyaman bagi calon anggota keluarga baru.'),
        const SizedBox(height: 16),
        _kartuForm(children: [
          _subJudul('Tipe Kediaman *'),
          const SizedBox(height: 10),
          GridView.count(
            crossAxisCount: 2, shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 10, mainAxisSpacing: 10, childAspectRatio: 3.0,
            children: tipeOptions.map((opt) {
              final dipilih = _tipeRumah == opt['key'];
              return GestureDetector(
                onTap: () => setState(() => _tipeRumah = opt['key'] as String),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                  decoration: BoxDecoration(
                    color: dipilih ? const Color(0xFFFFF3E8) : Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: dipilih ? _orange : Colors.grey.shade300, width: dipilih ? 2 : 1),
                  ),
                  child: Row(children: [
                    Text(opt['icon'] as String, style: const TextStyle(fontSize: 22)),
                    const SizedBox(width: 8),
                    Expanded(child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(opt['label'] as String, style: TextStyle(fontWeight: FontWeight.w700, fontSize: 12, color: dipilih ? _orange : const Color(0xFF3D1F0A))),
                        Text(opt['sub'] as String, style: const TextStyle(fontSize: 10, color: Color(0xFF9C7455)), maxLines: 1, overflow: TextOverflow.ellipsis),
                      ],
                    )),
                  ]),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 16),
          _divider('Keamanan & Area Luar'),
          const SizedBox(height: 10),
          Row(children: [
            Expanded(child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _labelField('Ada Halaman / Taman? *'),
                const SizedBox(height: 8),
                Row(children: [
                  _tombolPilih('Ya', _adaHalaman == true, () => setState(() => _adaHalaman = true)),
                  const SizedBox(width: 8),
                  _tombolPilih('Tidak', _adaHalaman == false, () => setState(() => _adaHalaman = false)),
                ]),
              ],
            )),
            const SizedBox(width: 12),
            Expanded(child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _labelField('Ada Pagar Pengaman? *'),
                const SizedBox(height: 8),
                Row(children: [
                  _tombolPilih('Ya', _adaPagar == true, () => setState(() => _adaPagar = true)),
                  const SizedBox(width: 8),
                  _tombolPilih('Tidak', _adaPagar == false, () => setState(() => _adaPagar = false)),
                ]),
              ],
            )),
          ]),
          const SizedBox(height: 16),
          _divider('Penghuni Rumah'),
          const SizedBox(height: 10),
          Row(children: [
            Expanded(child: _fieldInput(label: 'Jumlah Orang Dewasa *', ctrl: _dewasaCtrl, hint: 'Misal: 2', keyboard: TextInputType.number)),
            const SizedBox(width: 12),
            Expanded(child: _fieldInput(label: 'Jumlah Anak-anak (< 12 thn) *', ctrl: _anakCtrl, hint: '0', keyboard: TextInputType.number)),
          ]),
          const SizedBox(height: 12),
          _fieldInput(label: 'Hewan Peliharaan Lain Saat Ini *', ctrl: _hewanLainCtrl, hint: 'Sebutkan jenis, umur, dan temperamen', maxLines: 3),
        ]),
        const SizedBox(height: 20),
        _tombolNavigasi(kiri: 'Kembali', kanan: 'Selanjutnya', onKiri: _kembali, onKanan: _lanjut),
      ],
    );
  }

  // ============================================================
  // STEP 3
  // ============================================================
  Widget _buildStep3() {
    final durasiOptions = ['< 2 jam', '2–4 jam', '4–6 jam', '> 6 jam'];
    final penjagaOptions = [
      {'key': 'Keluarga'},
      {'key': 'Pet Hotel'},
      {'key': 'Teman'},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _judulStep('Pengalaman & Alasan', 'Bantu kami memahami pengalaman dan gaya hidup Anda untuk memastikan kecocokan terbaik.'),
        const SizedBox(height: 16),
        _kartuForm(children: [
          _labelField('Pernah memelihara hewan sebelumnya? *'),
          const SizedBox(height: 8),
          Row(children: [
            Expanded(child: _tombolPilih('Ya, Pernah', _pernahPelihara == true, () => setState(() => _pernahPelihara = true))),
            const SizedBox(width: 12),
            Expanded(child: _tombolPilih('Belum Pernah', _pernahPelihara == false, () => setState(() => _pernahPelihara = false))),
          ]),
          const SizedBox(height: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _labelField('Waktu untuk hewan setiap hari? *'),
              const SizedBox(height: 6),
              DropdownButtonFormField<String>(
                value: _waktuPerHari,
                decoration: _inputDeco('Pilih durasi...'),
                items: durasiOptions.map((d) => DropdownMenuItem(value: d, child: Text(d))).toList(),
                onChanged: (val) => setState(() => _waktuPerHari = val),
              ),
              const SizedBox(height: 16),
              _labelField('Siapa yang jaga hewan saat bepergian? *'),
              const SizedBox(height: 8),
              Row(
                children: penjagaOptions.map((opt) {
                  final key = opt['key'] as String;
                  final dipilih = _penjagaSaatPergi.contains(key);
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: GestureDetector(
                      onTap: () => setState(() {
                        dipilih ? _penjagaSaatPergi.remove(key) : _penjagaSaatPergi.add(key);
                      }),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: dipilih ? const Color(0xFFFFF3E8) : Colors.white,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: dipilih ? _orange : Colors.grey.shade300, width: dipilih ? 2 : 1),
                        ),
                        child: Column(children: [
                          const SizedBox(height: 4),
                          Text(key, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: dipilih ? _orange : const Color(0xFF3D1F0A))),
                        ]),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _labelField('Mengapa Anda ingin mengadopsi ${widget.animal.name}? *'),
          const SizedBox(height: 6),
          TextField(
            controller: _alasanCtrl,
            maxLines: 5,
            decoration: _inputDeco('Ceritakan motivasi Anda...'),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF8E1),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: const Color(0xFFFFD54F)),
            ),
            child: const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('💡', style: TextStyle(fontSize: 16)),
                SizedBox(width: 8),
                Expanded(child: Text(
                  'Kejujuran Anda membantu kami menemukan kecocokan yang tepat. Kami mencari komitmen jangka panjang, bukan kesempurnaan.',
                  style: TextStyle(fontSize: 12, color: Color(0xFF7B3F1A), height: 1.4),
                )),
              ],
            ),
          ),
        ]),
        const SizedBox(height: 20),
        _tombolNavigasi(kiri: 'Kembali', kanan: 'Selanjutnya', onKiri: _kembali, onKanan: _lanjut),
      ],
    );
  }

  // ============================================================
  // STEP 4 — Konfirmasi
  // ============================================================
  Widget _buildStep4() {
    // Baca langsung dari state, bukan dari parameter widget
    final sudahSetuju = _setujuSyarat;
    final sudahBenar = _pernyataanBenar;
    final bisaKirim = sudahSetuju && sudahBenar;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(children: [
          const SizedBox(width: 8),
          const Text('Konfirmasi Pengajuan', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: Color(0xFF3D1F0A))),
        ]),
        const SizedBox(height: 4),
        const Text('Hampir selesai! Mohon periksa kembali data Anda sebelum mengirim pengajuan.',
            style: TextStyle(fontSize: 13, color: Color(0xFF9C7455))),
        const SizedBox(height: 16),
        _kartuKonfirmasi(
          judul: 'Data Profil',
          onUbah: () => setState(() => _stepSaatIni = 0),
          rows: [
            ['Nama Lengkap', _namaCtrl.text],
            ['Email', _emailCtrl.text],
            ['No. WhatsApp', '+62 ${_waCtrl.text}'],
            if (_pekerjaanCtrl.text.isNotEmpty) ['Pekerjaan', _pekerjaanCtrl.text],
            ['Alamat', _alamatCtrl.text],
          ],
        ),
        const SizedBox(height: 12),
        _kartuKonfirmasi(
          judul: 'Hunian & Lingkungan',
          onUbah: () => setState(() => _stepSaatIni = 1),
          rows: [
            ['Tipe Rumah', _labelTipeRumah()],
            ['Halaman Luar', _adaHalaman == true ? 'Ada' : 'Tidak ada'],
            ['Pagar', _adaPagar == true ? 'Ada' : 'Tidak ada'],
            ['Penghuni', '${_dewasaCtrl.text} Dewasa, ${_anakCtrl.text.isEmpty ? '0' : _anakCtrl.text} Anak-anak'],
            if (_hewanLainCtrl.text.isNotEmpty) ['Hewan Lain', _hewanLainCtrl.text],
          ],
        ),
        const SizedBox(height: 12),
        _kartuKonfirmasi(
          judul: 'Pengalaman Peliharaan',
          onUbah: () => setState(() => _stepSaatIni = 2),
          rows: [
            ['Pernah pelihara hewan?', _pernahPelihara == true ? 'Ya, Pernah' : 'Belum Pernah'],
            ['Waktu per hari', _waktuPerHari ?? '-'],
            if (_penjagaSaatPergi.isNotEmpty) ['Penjaga saat pergi', _penjagaSaatPergi.join(', ')],
            ['Alasan adopsi', _alasanCtrl.text],
          ],
        ),
        const SizedBox(height: 20),

        // ── Checkbox 1 ──────────────────────────────────────────
        GestureDetector(
          onTap: () => setState(() => _setujuSyarat = !_setujuSyarat),
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: sudahSetuju ? _orange : Colors.grey.shade300, width: sudahSetuju ? 1.5 : 1),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(sudahSetuju ? Icons.check_box : Icons.check_box_outline_blank,
                    color: sudahSetuju ? _orange : Colors.grey.shade400, size: 24),
                const SizedBox(width: 10),
                const Expanded(child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Saya menyetujui Syarat & Ketentuan Adopsi Furever',
                        style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF3D1F0A))),
                    SizedBox(height: 2),
                    Text('Termasuk komitmen untuk memberikan perawatan medis rutin dan lingkungan hidup yang layak bagi hewan yang diadopsi.',
                        style: TextStyle(fontSize: 12, color: Color(0xFF9C7455), height: 1.4)),
                  ],
                )),
              ],
            ),
          ),
        ),
        const SizedBox(height: 10),

        // ── Checkbox 2 ──────────────────────────────────────────
        GestureDetector(
          onTap: () => setState(() => _pernyataanBenar = !_pernyataanBenar),
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: sudahBenar ? _orange : Colors.grey.shade300, width: sudahBenar ? 1.5 : 1),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(sudahBenar ? Icons.check_box : Icons.check_box_outline_blank,
                    color: sudahBenar ? _orange : Colors.grey.shade400, size: 24),
                const SizedBox(width: 10),
                const Expanded(child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Saya menyatakan bahwa semua informasi yang diberikan adalah benar',
                        style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF3D1F0A))),
                    SizedBox(height: 2),
                    Text('Pemalsuan data dapat mengakibatkan pembatalan otomatis proses adopsi.',
                        style: TextStyle(fontSize: 12, color: Color(0xFF9C7455), height: 1.4)),
                  ],
                )),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),

        Row(
          children: [
            OutlinedButton(
              onPressed: _kembali,
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                side: const BorderSide(color: Color(0xFFE8D5C4)),
              ),
              child: const Text('Kembali', style: TextStyle(color: Color(0xFF7B3F1A), fontWeight: FontWeight.w700)),
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: () {
                print(
                    'setuju: $_setujuSyarat, benar: $_pernyataanBenar, bisa: $bisaKirim');
                if (!bisaKirim) {
                  _tampilkanPesan('Centang kedua pernyataan sebelum mengirim');
                  return;
                }
                Navigator.pop(context, true);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: bisaKirim ? const Color(0xFFE8742A) : const Color.fromARGB(255, 189, 189, 189),
                padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text('Kirim Pengajuan', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800)),
            ),
          ],
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  // ============================================================
  // WIDGET HELPER
  // ============================================================

  Widget _judulStep(String judul, String sub) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(judul, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: Color(0xFF3D1F0A))),
        const SizedBox(height: 4),
        Text(sub, style: const TextStyle(fontSize: 13, color: Color(0xFF9C7455), height: 1.4)),
      ],
    );
  }

  Widget _kartuForm({required List<Widget> children}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: children),
    );
  }

  Widget _fieldInput({required String label, required TextEditingController ctrl, required String hint, TextInputType keyboard = TextInputType.text, int maxLines = 1}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _labelField(label),
        const SizedBox(height: 6),
        TextField(controller: ctrl, keyboardType: keyboard, maxLines: maxLines, decoration: _inputDeco(hint)),
      ],
    );
  }

  Widget _labelField(String text) => Text(text, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Color(0xFF3D1F0A)));
  Widget _subJudul(String text) => Text(text, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: Color(0xFF7B3F1A)));

  Widget _divider(String label) {
    return Row(children: [
      Text(label, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: Color(0xFF7B3F1A))),
      const SizedBox(width: 8),
      const Expanded(child: Divider(color: Color(0xFFE8D5C4))),
    ]);
  }

  InputDecoration _inputDeco(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: Color(0xFFBFA98A), fontSize: 13),
      filled: true, fillColor: const Color(0xFFFAF5EE),
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: Color(0xFFE8D5C4))),
      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: Color(0xFFE8D5C4))),
      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: _orange, width: 1.5)),
    );
  }

  Widget _tombolPilih(String label, bool dipilih, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: dipilih ? const Color(0xFFFFF3E8) : Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: dipilih ? _orange : Colors.grey.shade300, width: dipilih ? 2 : 1),
        ),
        child: Text(label, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: dipilih ? _orange : const Color(0xFF3D1F0A))),
      ),
    );
  }

  Widget _kartuInfo(String ikon, String judul, String isi) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: _bgKartu,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFE8D5C4)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(ikon, style: const TextStyle(fontSize: 20)),
            const SizedBox(height: 4),
            Text(judul, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: _orange)),
            const SizedBox(height: 4),
            Text(isi, style: const TextStyle(fontSize: 12, color: Color(0xFF7B3F1A), height: 1.4)),
          ],
        ),
      ),
    );
  }

  Widget _kartuKonfirmasi({required String judul, required VoidCallback onUbah, required List<List<String>> rows}) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 6)],
      ),
      child: Column(children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(judul, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: Color(0xFF3D1F0A))),
            GestureDetector(
              onTap: onUbah,
              child: const Text('Ubah', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: _orange, decoration: TextDecoration.underline)),
            ),
          ],
        ),
        const Divider(height: 16),
        ...rows.map((row) => Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(width: 120, child: Text(row[0], style: const TextStyle(fontSize: 13, color: Color(0xFF9C7455)))),
              Expanded(child: Text(row[1], textAlign: TextAlign.right, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Color(0xFF3D1F0A)))),
            ],
          ),
        )),
      ]),
    );
  }

  Widget _tombolNavigasi({required String kiri, required String kanan, required VoidCallback onKiri, required VoidCallback onKanan, Color warnaTombolKanan = const Color(0xFFE8742A)}) {
    return Row(
      children: [
        OutlinedButton(
          onPressed: onKiri,
          style: OutlinedButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            side: const BorderSide(color: Color(0xFFE8D5C4)),
          ),
          child: Text(kiri, style: const TextStyle(color: Color(0xFF7B3F1A), fontWeight: FontWeight.w700)),
        ),
        const Spacer(),
        ElevatedButton(
          onPressed: onKanan,
          style: ElevatedButton.styleFrom(
            backgroundColor: warnaTombolKanan,
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
          child: Text(kanan, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800)),
        ),
      ],
    );
  }

  String _labelTipeRumah() {
    switch (_tipeRumah) {
      case 'tapak': return 'Rumah Tapak';
      case 'apartemen': return 'Apartemen / Kondominium';
      case 'kost': return 'Kost / Kontrakan';
      case 'lainnya': return 'Lainnya';
      default: return '-';
    }
  }
}