// ============================================================
// FUNGSI: Menyimpan semua data hewan dummy (palsu/contoh).
//         File ini menggantikan database — tidak ada koneksi internet.
//         Data ini terinspirasi dari konten aplikasi web FurEver.
//         Foto menggunakan URL gambar gratis dari placecats.com & placedog.net
// ============================================================

import 'animal.dart';

final List<Animal> dummyAnimals = [

  const Animal(
    id: 1,
    name: 'Mochi',
    species: 'kucing',
    breed: 'Domestic Shorthair',
    gender: 'betina',
    age: 2,
    ageUnit: 'tahun',
    weight: 3.2,
    color: 'Oranye & Putih',
    origin: 'Bandung',
    description:
        'Mochi adalah kucing betina yang sangat manja dan suka bermain. '
        'Dia akan selalu mengejar mainan apapun yang bergerak dan sangat suka '
        'tidur di pangkuan pemiliknya. Cocok untuk keluarga dengan anak-anak.',
    traits: ['Manja', 'Aktif', 'Suka bermain', 'Ramah'],
    vaccinated: 'ya',
    sterilized: true,
    healthNotes: 'Sehat, sudah vaksin lengkap dan disterilkan.',
    status: 'available',
    location: 'Bandung, Jawa Barat',
    shelterName: 'Shelter Sayang Hewan Bandung',
    photoUrl: 'assets/img/Mochi.jpg',
  ),

  const Animal(
    id: 2,
    name: 'Oreo',
    species: 'kucing',
    breed: 'Domestic Longhair',
    gender: 'jantan',
    age: 8,
    ageUnit: 'bulan',
    weight: 2.1,
    color: 'Hitam & Putih',
    origin: 'Jakarta',
    description:
        'Oreo adalah anak kucing yang penuh rasa ingin tahu. Warna bulunya '
        'hitam-putih seperti biskuit Oreo. Dia sedang dalam masa tumbuh dan '
        'sangat energetik. Butuh rumah yang sabar dan penuh kasih sayang.',
    traits: ['Penasaran', 'Energetik', 'Lucu', 'Suka eksplorasi'],
    vaccinated: 'sebagian',
    sterilized: false,
    healthNotes: 'Vaksin pertama sudah, jadwal vaksin kedua bulan depan.',
    status: 'available',
    location: 'Jakarta Selatan',
    shelterName: 'Paw Rescue Jakarta',
    photoUrl: 'assets/img/Oreo.jpg',
  ),

  const Animal(
    id: 3,
    name: 'Macaroon',
    species: 'kucing',
    breed: 'Scottish Fold',
    gender: 'betina',
    age: 4,
    ageUnit: 'tahun',
    weight: 4.5,
    color: 'Abu-abu Belang',
    origin: 'Surabaya',
    description:
        'Macaroon adalah kucing Scottish Fold dengan bulu halus berwarna abu-abu belang. '
        'Dia sangat kalem dan lebih suka bersantai daripada bermain aktif. '
        'Cocok untuk hunian apartemen atau rumah yang tenang.',
    traits: ['Kalem', 'Mandiri', 'Bersih', 'Elegan'],
    vaccinated: 'ya',
    sterilized: true,
    healthNotes: 'Bulu perlu disisir rutin 2x seminggu.',
    status: 'available',
    location: 'Surabaya, Jawa Timur',
    shelterName: 'Cat Haven Surabaya',
    photoUrl: 'assets/img/Macaroon.jpg',
  ),

  const Animal(
    id: 4,
    name: 'Kopi',
    species: 'kucing',
    breed: 'Tabby',
    gender: 'jantan',
    age: 3,
    ageUnit: 'tahun',
    weight: 3.8,
    color: 'Coklat Belang',
    origin: 'Yogyakarta',
    description:
        'Kopi adalah kucing tabby coklat dengan motif belang yang unik. '
        'Namanya terinspirasi dari warna bulunya yang mirip kopi susu. '
        'Dia sangat pintar dan bisa belajar trik sederhana dengan cepat.',
    traits: ['Pintar', 'Penurut', 'Playful', 'Suka diajak berbicara'],
    vaccinated: 'ya',
    sterilized: true,
    healthNotes: 'Sehat sempurna, tidak ada riwayat penyakit.',
    status: 'available',
    location: 'Yogyakarta',
    shelterName: 'Jogja Cat Rescue',
    photoUrl: 'assets/img/Kopi.jpg',
  ),

  const Animal(
    id: 5,
    name: 'Bimo',
    species: 'anjing',
    breed: 'Beagle Mix',
    gender: 'jantan',
    age: 3,
    ageUnit: 'tahun',
    weight: 12.5,
    color: 'Coklat & Putih',
    origin: 'Bandung',
    description:
        'Bimo adalah anjing campuran Beagle yang sangat loyal dan penyayang. '
        'Dia sangat cocok untuk keluarga aktif karena suka berolahraga dan '
        'bermain di luar ruangan. Sudah terlatih perintah dasar seperti duduk dan diam.',
    traits: ['Loyal', 'Aktif', 'Ramah', 'Terlatih'],
    vaccinated: 'ya',
    sterilized: true,
    healthNotes: 'Sehat, rutin cek ke dokter hewan setiap 6 bulan.',
    status: 'available',
    location: 'Bandung, Jawa Barat',
    shelterName: 'Shelter Sayang Hewan Bandung',
    photoUrl: 'assets/img/Bimo.jpg',
  ),

  const Animal(
    id: 6,
    name: 'Puffy',
    species: 'anjing',
    breed: 'Spitz',
    gender: 'betina',
    age: 1,
    ageUnit: 'tahun',
    weight: 5.2,
    color: 'Putih Bersih',
    origin: 'Semarang',
    description:
        'Puffy adalah anjing Spitz muda dengan bulu putih bersih yang menggemaskan. '
        'Dia baru saja berulang tahun pertama dan sedang dalam fase belajar. '
        'Sangat cocok untuk pemilik pertama kali karena berkarakter lembut.',
    traits: ['Lembut', 'Imut', 'Suka dipeluk', 'Mudah dirawat'],
    vaccinated: 'sebagian',
    sterilized: false,
    healthNotes: 'Masih dalam proses vaksinasi, jadwal terakhir bulan depan.',
    status: 'available',
    location: 'Semarang, Jawa Tengah',
    shelterName: 'Semarang Animal Care',
    photoUrl: 'assets/img/Puffy.jpg',
  ),

  const Animal(
    id: 7,
    name: 'Baxter',
    species: 'anjing',
    breed: 'German Shepherd Mix',
    gender: 'jantan',
    age: 5,
    ageUnit: 'tahun',
    weight: 28.0,
    color: 'Hitam & Coklat',
    origin: 'Malang',
    description:
        'Baxter adalah anjing campuran German Shepherd yang dewasa dan berwibawa. '
        'Dia punya insting penjaga yang kuat dan sangat protektif terhadap keluarga. '
        'Cocok untuk rumah dengan halaman dan pemilik berpengalaman.',
    traits: ['Protektif', 'Cerdas', 'Berani', 'Setia'],
    vaccinated: 'ya',
    sterilized: true,
    healthNotes: 'Sehat, perlu aktivitas fisik minimal 1 jam per hari.',
    status: 'available',
    location: 'Malang, Jawa Timur',
    shelterName: 'Malang Dog Shelter',
    photoUrl: 'assets/img/Baxter.jpg',
  ),

  const Animal(
    id: 8,
    name: 'Thumper',
    species: 'kelinci',
    breed: 'Holland Lop',
    gender: 'betina',
    age: 1,
    ageUnit: 'tahun',
    weight: 1.8,
    color: 'Putih & Abu',
    origin: 'Jakarta',
    description:
        'Thumper adalah kelinci Holland Lop dengan telinga terkulai yang menggemaskan. '
        'Dia sangat suka dibelai dan tidak akan menggigit jika diperlakukan '
        'dengan lembut. Sangat cocok sebagai hewan peliharaan anak-anak.',
    traits: ['Jinak', 'Lucu', 'Suka dibelai', 'Tenang'],
    vaccinated: 'tidak',
    sterilized: false,
    healthNotes: 'Butuh kandang bersih dan makanan pelet khusus kelinci.',
    status: 'available',
    location: 'Jakarta Timur',
    shelterName: 'Bunny Land Jakarta',
    photoUrl: 'assets/img/Thumper.jpg',
  ),

  const Animal(
    id: 9,
    name: 'Mr. Snow',
    species: 'kelinci',
    breed: 'Angora',
    gender: 'jantan',
    age: 8,
    ageUnit: 'bulan',
    weight: 2.3,
    color: 'Putih Bersalju',
    origin: 'Bandung',
    description:
        'Mr. Snow adalah kelinci Angora berbulu panjang berwarna putih bersih. '
        'Bulunya yang tebal membutuhkan perawatan ekstra dengan sisiran rutin. '
        'Karakternya sangat kalem dan senang dibawa jalan-jalan.',
    traits: ['Kalem', 'Imut', 'Butuh perawatan', 'Bersih'],
    vaccinated: 'tidak',
    sterilized: false,
    healthNotes: 'Bulu perlu disisir 3x seminggu agar tidak kusut.',
    status: 'available',
    location: 'Bandung, Jawa Barat',
    shelterName: 'Rabbit House Bandung',
    photoUrl: 'assets/img/Mr. Snow.jpg',
  ),

  const Animal(
    id: 10,
    name: 'Cici',
    species: 'burung',
    breed: 'Kenari',
    gender: 'betina',
    age: 2,
    ageUnit: 'tahun',
    weight: 0.02,
    color: 'Kuning Cerah',
    origin: 'Surabaya',
    description:
        'Cici adalah burung kenari betina dengan suara merdu yang menenangkan. '
        'Meski betina tidak semerdu jantan, Cici tetap berkicau riang sepanjang pagi. '
        'Mudah dirawat dan cocok untuk pemula.',
    traits: ['Merdu', 'Aktif', 'Mudah dirawat', 'Ceria'],
    vaccinated: 'tidak',
    sterilized: false,
    healthNotes: 'Butuh sangkar bersih dan biji-bijian segar setiap hari.',
    status: 'available',
    location: 'Surabaya, Jawa Timur',
    shelterName: 'Bird Paradise Surabaya',
    photoUrl: 'assets/img/Cici.jpg',
  ),

  const Animal(
    id: 11,
    name: 'Binky',
    species: 'burung',
    breed: 'Lovebird',
    gender: 'jantan',
    age: 1,
    ageUnit: 'tahun',
    weight: 0.05,
    color: 'Biru & Kuning',
    origin: 'Semarang',
    description:
        'Binky adalah Lovebird jantan dengan bulu biru cerah dan kepala kuning. '
        'Seperti namanya, Lovebird sangat suka berpasangan dan perlu banyak perhatian. '
        'Jika dirawat dengan kasih sayang, bisa menjadi teman yang setia.',
    traits: ['Sosial', 'Warna-warni', 'Perlu perhatian', 'Cerdas'],
    vaccinated: 'tidak',
    sterilized: false,
    healthNotes: 'Sebaiknya dipelihara berpasangan agar tidak stres.',
    status: 'available',
    location: 'Semarang, Jawa Tengah',
    shelterName: 'Semarang Bird Center',
    photoUrl: 'assets/img/Binky.jpg',
  ),

  const Animal(
    id: 12,
    name: 'Filian',
    species: 'kucing',
    breed: 'Ragdoll Mix',
    gender: 'betina',
    age: 6,
    ageUnit: 'tahun',
    weight: 4.8,
    color: 'Krem & Abu Kecoklatan',
    origin: 'Jakarta',
    description:
        'Filian adalah kucing senior campuran Ragdoll yang sangat penurut. '
        'Usianya sudah 6 tahun namun masih sangat sehat dan aktif. '
        'Dia butuh rumah yang tenang dan pemilik yang sabar dan penyayang.',
    traits: ['Penurut', 'Sabar', 'Butuh ketenangan', 'Penyayang'],
    vaccinated: 'ya',
    sterilized: true,
    healthNotes: 'Sehat untuk usianya, cek rutin setiap 3 bulan.',
    status: 'available',
    location: 'Jakarta Barat',
    shelterName: 'Senior Pet Home Jakarta',
    photoUrl: 'assets/img/Filian.jpg',
  ),
];