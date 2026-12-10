import 'package:kuliner_palembang/models/makanan.dart';

// Catatan kelompok ACKM:
// - rating 0.0 = belum diisi dari survei (jangan dikarang untuk laporan).
// - Harga & tempat: kombinasi data kelompok + sumber umum (bisa berubah).
// - Teks "(verifikasi)" = disarankan cek langsung sebelum presentasi.

const List<Makanan> daftarMakanan = [
  Makanan(
    nama: 'Pempek',
    gambar: 'assets/images/pempek.jpg',
    rating: 0.0,
    deskripsi:
        'Olahan ikan dan sagu yang kenyal, disajikan dengan kuah cuko yang '
        'asam, manis, gurih, dan pedas. Variannya antara lain kapal selam, '
        'lenjer, adaan, kulit, dan pistel.',
    kategori: 'Makanan utama',
    bahanUtama: 'Ikan tenggiri, sagu/tapioka, kuah cuko',
    kisaranHarga: 'Rp4.500 per butir (kecil) hingga Rp110.000 per paket',
    rekomendasiTempat:
        'Pempek Candy (Jl. Rajawali No. 550), Pempek Pak Raden, Sentra '
        'Pempek 26 Ilir',
  ),
  Makanan(
    nama: 'Tekwan',
    gambar: 'assets/images/tekwan.jpg',
    rating: 0.0,
    deskripsi:
        'Bola-bola kecil adonan ikan dan sagu dalam kuah kaldu udang, '
        'dilengkapi bihun, jamur, dan bengkuang. Nama tekwan konon berasal '
        'dari ungkapan "berkotek samo kawan".',
    kategori: 'Makanan utama',
    bahanUtama: 'Ikan tenggiri, sagu, udang, bihun, jamur, bengkuang',
    kisaranHarga: 'Sekitar Rp16.000-Rp22.000 per porsi (verifikasi)',
    rekomendasiTempat:
        'Pempek Pak Raden; Warung Kopi H. Madina (Jl. Dr. M. Isa No. 1116, '
        'Kuto Batu)',
  ),
  Makanan(
    nama: 'Model',
    gambar: 'assets/images/model.jpg',
    rating: 0.0,
    deskripsi:
        'Tahu yang dibalut adonan ikan dan tapioka, lalu disajikan dengan '
        'kuah udang. Ukurannya lebih besar daripada tekwan.',
    kategori: 'Makanan utama',
    bahanUtama: 'Ikan, tapioka, tahu, kuah udang',
    kisaranHarga: 'Sekitar Rp18.000-Rp25.000 per porsi (verifikasi)',
    rekomendasiTempat:
        'Warung Model Wak Cik (Lorong Muhajirin IV, Lorok Pakjo)',
  ),
  Makanan(
    nama: 'Laksan',
    gambar: 'assets/images/laksan.jpg',
    rating: 0.0,
    deskripsi:
        'Kudapan berbentuk lonjong dari ikan dan sagu dengan kuah santan '
        'gurih. Biasa jadi menu sarapan dan hidangan hari raya.',
    kategori: 'Makanan utama',
    bahanUtama: 'Ikan, sagu, santan',
    kisaranHarga: 'Sekitar Rp12.000 per porsi',
    rekomendasiTempat: 'Laksan Kaito (Jl. Kapten Anwar Arsyad No. 999)',
  ),
  Makanan(
    nama: 'Celimpungan',
    gambar: 'assets/images/celimpungan.jpg',
    rating: 0.0,
    deskripsi:
        'Mirip laksan tetapi berbentuk bulat pipih, dengan kuah santan '
        'kuning pekat yang bercita rasa pedas-manis.',
    kategori: 'Makanan utama',
    bahanUtama: 'Ikan, sagu, santan',
    kisaranHarga: 'Sekitar Rp12.000-Rp15.000 per porsi (verifikasi)',
    rekomendasiTempat: 'Warung Aba (Jl. Dr. M. Isa, Kuto Batu)',
  ),
  Makanan(
    nama: 'Mie Celor',
    gambar: 'assets/images/mie_celor.jpg',
    rating: 0.0,
    deskripsi:
        'Mi kuning tebal dengan kuah kental santan dan kaldu udang, '
        'ditambah telur rebus, tauge, dan udang. Populer sebagai sarapan.',
    kategori: 'Makanan utama',
    bahanUtama: 'Mi kuning, santan, udang, telur, tauge',
    kisaranHarga: 'Rp22.000 - Rp50.000 per porsi',
    rekomendasiTempat:
        'Mie Celor 26 Ilir H.M. Syafei Z. (Jl. KH. Ahmad Dahlan No. 2, '
        '26 Ilir), berdiri sejak 1953',
  ),
  Makanan(
    nama: 'Mie Lakso',
    gambar: 'assets/images/mie_lakso.jpg',
    rating: 0.0,
    deskripsi:
        'Mi tebal dari adonan sagu berkuah santan, dilengkapi telur rebus, '
        'udang, dan taburan bawang goreng. Tekstur mi kenyal dan kuah gurih.',
    kategori: 'Makanan utama',
    bahanUtama: 'Tepung sagu, santan, udang, telur, bawang goreng',
    kisaranHarga: 'Sekitar Rp15.000-Rp28.000 per porsi (verifikasi)',
    rekomendasiTempat:
        'Pasar 16 Ilir dan warung mie lakso di sekitar Alun-Alun (verifikasi)',
  ),
  Makanan(
    nama: 'Pindang Patin',
    gambar: 'assets/images/pindang_patin.jpg',
    rating: 0.0,
    deskripsi:
        'Ikan patin berkuah bening pedas dan asam segar dari nanas, tomat, '
        'dan kemangi. Ada versi kuah kuning, kuah merah, dan tempoyak.',
    kategori: 'Makanan utama',
    bahanUtama: 'Ikan patin, nanas, tomat, bumbu pindang',
    kisaranHarga: 'Sekitar Rp40.000 per porsi (pindang ekor patin)',
    rekomendasiTempat:
        'RM Pindang Musi Rawas (Jl. Angkatan 45 No. 18, Lorok Pakjo)',
  ),
  Makanan(
    nama: 'Pindang Tulang',
    gambar: 'assets/images/pindang_tulang.jpg',
    rating: 0.0,
    deskripsi:
        'Tulang iga sapi yang masih menyisakan daging dan sumsum, direbus '
        'dalam kuah pindang yang gurih, pedas, dan asam.',
    kategori: 'Makanan utama',
    bahanUtama: 'Tulang iga sapi, cabai hijau, lengkuas, serai, kunyit',
    kisaranHarga: 'Sekitar Rp50.000 per porsi',
    rekomendasiTempat:
        'RM Pindang Musi Rawas (Jl. Angkatan 45 No. 18, Lorok Pakjo)',
  ),
  Makanan(
    nama: 'Brengkes Patin',
    gambar: 'assets/images/brengkes_patin.jpg',
    rating: 0.0,
    deskripsi:
        'Ikan patin dibungkus daun pisang dengan bumbu kuning, cabai, dan '
        'serai, lalu dikukus atau dibakar. Aromanya khas dan gurih.',
    kategori: 'Makanan utama',
    bahanUtama: 'Ikan patin, cabai, serai, lengkuas, daun pisang',
    kisaranHarga: 'Sekitar Rp35.000-Rp60.000 per porsi (verifikasi)',
    rekomendasiTempat:
        'Rumah makan berkuah di sepanjang Sungai Musi & Pindang Musi Rawas',
  ),
  Makanan(
    nama: 'Burgo',
    gambar: 'assets/images/burgo.jpg',
    rating: 0.0,
    deskripsi:
        'Gulungan adonan tepung beras berbentuk seperti telur gulung, '
        'disiram kuah santan kunyit yang gurih. Lazim jadi menu sarapan.',
    kategori: 'Makanan utama',
    bahanUtama: 'Tepung beras, ikan, santan, kunyit',
    kisaranHarga: 'Mulai sekitar Rp3.000 per buah (verifikasi)',
    rekomendasiTempat: 'Warung Aba (Jl. Dr. M. Isa No. 26/15, Kuto Batu)',
  ),
  Makanan(
    nama: 'Lenggang',
    gambar: 'assets/images/lenggang.jpg',
    rating: 0.0,
    deskripsi:
        'Olahan ikan dan telur yang dipanggang atau digoreng, disajikan '
        'dengan kuah cuko seperti pempek.',
    kategori: 'Makanan utama',
    bahanUtama: 'Telur, ikan, sagu, kuah cuko',
    kisaranHarga: 'Sekitar Rp35.000 per porsi (lenggang panggang)',
    rekomendasiTempat: 'Sarinande Tempo Doeloe, Palembang',
  ),
  Makanan(
    nama: 'Martabak HAR',
    gambar: 'assets/images/martabak_har.jpg',
    rating: 0.0,
    deskripsi:
        'Martabak telur dengan kuah kari kentang dan irisan daging, '
        'ditemani cabai hijau. Dirintis tahun 1947 oleh Haji Abdul Rozak '
        '(HAR), perantau asal India.',
    kategori: 'Makanan utama',
    bahanUtama: 'Telur ayam/bebek, daging, kentang, kuah kari',
    kisaranHarga: 'Rp25.000 - Rp45.000 per porsi',
    rekomendasiTempat:
        'Martabak HAR Simpang Sekip (Jl. Jend. Sudirman No. 597)',
  ),
  Makanan(
    nama: 'Katupek Pitalah',
    gambar: 'assets/images/katupek_pitalah.jpg',
    rating: 0.0,
    deskripsi:
        'Ketupat lembut disajikan dengan sambal dan taburan ikan '
        'pitalah (serutan ikan kering berbumbu) yang gurih dan pedas.',
    kategori: 'Makanan utama',
    bahanUtama: 'Beras ketupat, ikan kering, cabai, bawang, kelapa',
    kisaranHarga: 'Sekitar Rp12.000-Rp20.000 per porsi (verifikasi)',
    rekomendasiTempat:
        'Pedagang katupek di Pasar 16 Ilir & Kuto Baru (verifikasi)',
  ),
  Makanan(
    nama: 'Otak-otak Bakar',
    gambar: 'assets/images/otak_otak.jpg',
    rating: 0.0,
    deskripsi:
        'Adonan ikan dibungkus daun pisang lalu dibakar, disantap dengan '
        'cuko atau sambal. Banyak dijajakan di tepian Sungai Musi.',
    kategori: 'Camilan',
    bahanUtama: 'Ikan tenggiri, tepung, bumbu, daun pisang',
    kisaranHarga: 'Sekitar Rp3.000-Rp8.000 per tusuk/bungkus (verifikasi)',
    rekomendasiTempat:
        'Warung tepi sungai Musi & Taman Kambang Iwak Besak (verifikasi)',
  ),
  Makanan(
    nama: 'Kemplang',
    gambar: 'assets/images/kemplang.jpg',
    rating: 0.0,
    deskripsi:
        'Kerupuk ikan renyah yang dipanggang atau digoreng, biasa jadi '
        'teman makan pempek dan oleh-oleh khas Palembang.',
    kategori: 'Camilan',
    bahanUtama: 'Ikan, sagu',
    kisaranHarga: 'Rp15.000-Rp45.000 per kemasan (ukuran bervariasi)',
    rekomendasiTempat: 'Kampung Kemplang Pipa Reja, Kemuning',
  ),
  Makanan(
    nama: 'Kue Maksuba',
    gambar: 'assets/images/maksuba.jpg',
    rating: 0.0,
    deskripsi:
        'Kue berlapis tanpa tepung yang manis dan legit, dibuat dari telur '
        'bebek dalam jumlah banyak. Sering hadir di hajatan.',
    kategori: 'Kue',
    bahanUtama: 'Telur bebek, susu kental manis, mentega',
    kisaranHarga: 'Rp50.000 - Rp150.000 per loyang',
    rekomendasiTempat: 'Rumah Oncak (toko oleh-oleh khas Palembang)',
  ),
  Makanan(
    nama: 'Kue Delapan Jam',
    gambar: 'assets/images/kue_delapan_jam.jpg',
    rating: 0.0,
    deskripsi:
        'Kue tidak berlapis yang dikukus sekitar delapan jam sehingga '
        'bertekstur padat dan legit. Dahulu hidangan kaum bangsawan.',
    kategori: 'Kue',
    bahanUtama: 'Telur, susu kental manis, mentega, gula',
    kisaranHarga: 'Rp50.000 - Rp100.000 per loyang',
    rekomendasiTempat:
        'Toko oleh-oleh khas Palembang, mis. Rumah Oncak (verifikasi)',
  ),
  Makanan(
    nama: 'Kue Ragit',
    gambar: 'assets/images/kue_ragit.jpg',
    rating: 0.0,
    deskripsi:
        'Kue kering renyah dari adonan telur, gula, dan tepung yang '
        'dipanggang tipis. Favorit sebagai oleh-oleh dan teman minum teh.',
    kategori: 'Kue',
    bahanUtama: 'Telur, gula, tepung terigu, mentega',
    kisaranHarga: 'Rp25.000-Rp60.000 per toples (verifikasi)',
    rekomendasiTempat:
        'Pengrajin kue di Ilir Timur & toko oleh-oleh Palembang (verifikasi)',
  ),
  Makanan(
    nama: 'Lempok Durian',
    gambar: 'assets/images/lempok_durian.jpg',
    rating: 0.0,
    deskripsi:
        'Penganan mirip dodol dari daging durian dan gula yang dimasak '
        'lama hingga legit dan awet, populer sebagai oleh-oleh.',
    kategori: 'Camilan',
    bahanUtama: 'Daging durian, gula',
    kisaranHarga: 'Rp40.000 - Rp70.000 per kotak',
    rekomendasiTempat: 'Toko Wongkito, Palembang',
  ),
];

/// Jumlah item untuk cek syarat minimal 15.
int get jumlahMakanan => daftarMakanan.length;
