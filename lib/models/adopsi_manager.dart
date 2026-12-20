// ============================================================
// FUNGSI: Singleton untuk menyimpan status adopsi hewan.
//         - _idSudahDiajukan: hewan yang sudah submit form adopsi
//         - _idSudahBayar: hewan yang sudah lunas bayar ongkir (= diadopsi)
// ============================================================

class AdopsiManager {
  static final AdopsiManager _instance = AdopsiManager._internal();
  factory AdopsiManager() => _instance;
  AdopsiManager._internal();

  final Set<int> _idSudahDiajukan = {};
  final Set<int> _idSudahBayar = {};

  // --- CEK STATUS ---

  bool sudahDiajukan(int id) => _idSudahDiajukan.contains(id);

  bool sudahBayarOngkir(int id) => _idSudahBayar.contains(id);

  // Hewan "diadopsi" = sudah bayar ongkir
  bool sudahDiadopsi(int id) => _idSudahBayar.contains(id);

  // --- UPDATE STATUS ---

  void tandaiSudahDiajukan(int id) {
    _idSudahDiajukan.add(id);
  }

  void tandaiSudahBayarOngkir(int id) {
    _idSudahDiajukan.add(id); // pastikan juga masuk diajukan
    _idSudahBayar.add(id);
  }
}