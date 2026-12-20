// ============================================================
// FUNGSI: Menyimpan data user yang sedang login/daftar.
//         Menggunakan pola Singleton agar data bisa diakses
//         dari mana saja tanpa perlu passing lewat constructor.
// ============================================================

class UserSession {
  static final UserSession _instance = UserSession._internal();
  factory UserSession() => _instance;
  UserSession._internal();

  String nama     = '';
  String email    = '';
  String password = '';
  String noHp     = '';


  void simpanDariRegistrasi({
    required String nama,
    required String email,
    required String password,
    required String noHp,
  }) {
    this.nama     = nama;
    this.email    = email;
    this.password = password;
    this.noHp     = noHp;
  }

  void simpanDariLogin({
    required String email,
    required String password,
  }) {
    this.email    = email;
    this.password = password;
  }

  void updateProfil({
    required String nama,
    required String email,
    required String password,
  }) {
    this.nama     = nama;
    this.email    = email;
    this.password = password;
  }

  void logout() {
    nama     = '';
    email    = '';
    password = '';
    noHp     = '';
  }
}