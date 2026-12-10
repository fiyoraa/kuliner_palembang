import 'package:kuliner_palembang/models/asal_usul.dart';
import 'package:kuliner_palembang/models/makanan.dart';

// Catatan kelompok ACKM:
// - rating 0.0 = belum diisi dari survei (jangan dikarang untuk laporan).
// - Harga & tempat: kombinasi data kelompok + sumber umum (bisa berubah).
// - Teks "(verifikasi)" = disarankan cek langsung sebelum presentasi.
// - asalUsul: hanya berisi hal yang tercatat di sumber yang disebutkan.
//   Kalau sumber resmi dan cerita populer berbeda, perbedaannya ditulis
//   di catatanPerdebatan, bukan dipilih salah satu.

const _sumberDisbud = Sumber(
  judul: 'Koreksi sejarah asal pempek',
  penerbit: 'Dinas Kebudayaan Kota Palembang / ANTARA, 2021',
);
const _sumberEthnicFoods = Sumber(
  judul:
      'Pempek Palembang: history, food making tradition, and ethnic identity',
  penerbit: 'Journal of Ethnic Foods (Springer), 2023',
);
const _sumberWikipedia = Sumber(
  judul: 'Hidangan Palembang',
  penerbit: 'Wikipedia bahasa Indonesia',
);
const _sumberKompasMaksuba = Sumber(
  judul: 'Kisah Kue Maksuba, Makanan Khas Palembang',
  penerbit: 'Kompas.com, 2024',
);
const _sumberKompasHariSpesial = Sumber(
  judul: 'Maksuba dan Lapan Jam, kue sakral dari Palembang',
  penerbit: 'Kompas.id',
);
const _sumberJurnalMaksuba = Sumber(
  judul: 'Filosofi dan Sejarah Kuliner Kue Maksubah',
  penerbit: 'Karmawibangga, Universitas PGRI Yogyakarta',
);
const _sumberKompasHar = Sumber(
  judul: 'Martabak HAR, sudah ada sejak 1947',
  penerbit: 'Kompas.com, 2023',
);
const _sumberKik = Sumber(
  judul: 'Pencatatan Kekayaan Intelektual Komunal Palembang',
  penerbit: 'Pemerintah Kota Palembang / iNews',
);
const _sumberDetikBurgo = Sumber(
  judul: '10 Makanan Khas Palembang Selain Pempek',
  penerbit: 'detikSumbagsel',
);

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
    varian: [
      'Kapal selam',
      'Lenjer',
      'Adaan',
      'Kulit',
      'Pistel',
      'Keriting',
      'Submarin',
    ],
    asalUsul: AsalUsul(
      akarBudaya: 'Melayu & Tionghoa',
      narasi:
          'Sebelum dikenal sebagai pempek, kudapan ini bernama kelesan, dari '
          'kata "ditekan-tekan", sesuai cara membuatnya dengan piri\'an, '
          'mangkok berlubang. Dulu ia makanan rumahan perempuan Palembang. '
          'Sekitar 1916 penjual Tionghoa mulai menjajakannya berkeliling '
          'dengan sepeda di sekitar Masjid Agung; pembeli memanggil "pek, '
          'empek", dan nama itu melekat sampai sekarang.',
      sumber: [_sumberEthnicFoods, _sumberDisbud],
      catatanPerdebatan:
          'Beredar anggapan bahwa pempek berasal dari Tiongkok. Dinas '
          'Kebudayaan Kota Palembang menegaskan pempek asli buatan orang '
          'Palembang, sementara penjual Tionghoalah yang mengomersialkannya '
          'pada awal abad ke-20. Kedua versi ini sama-sama beredar, jadi '
          'ditampilkan apa adanya.',
    ),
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
    varian: ['Tekwan kuah', 'Tekwan goreng'],
    asalUsul: AsalUsul(
      akarBudaya: 'Melayu & Tionghoa',
      narasi:
          'Tekwan lahir dari adonan dasar yang sama dengan pempek, tetapi '
          'disajikan berkuah. Perkembangannya tercatat sebagai bagian dari '
          'tradisi olahan ikan Tionghoa yang menetap di Palembang, lalu '
          'disesuaikan dengan selera setempat yang menyukai kuah udang. '
          'Nama tekwan diyakini berasal dari kebiasaan berkumpul: "berkotek '
          'samo kawan", duduk bercakap bersama kawan.',
      sumber: [_sumberEthnicFoods, _sumberWikipedia],
    ),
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
    asalUsul: AsalUsul(
      akarBudaya: 'Melayu',
      narasi:
          'Model termasuk keluarga besar olahan ikan dan sagu Palembang. '
          'Yang membedakannya adalah tahu sebagai isi dan kuah berempah, '
          'bukan cuko. Ukurannya lebih besar dari tekwan, dari situlah '
          'namanya dikaitkan dengan kata "model", bentuk besarnya.',
      sumber: [_sumberEthnicFoods, _sumberWikipedia],
    ),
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
    asalUsul: AsalUsul(
      akarBudaya: 'Melayu',
      narasi:
          'Laksan adalah pempek lenjer yang diiris, lalu diguyur kuah santan '
          'berbumbu dan ditaburi ebi bubuk. Ia satu dari beberapa hidangan '
          'yang lahir dari pengembangan adonan dasar pempek, bersama '
          'celimpungan dan tekwan. Kuah santannya menjadikannya pilihan '
          'sarapan yang mengenyangkan.',
      sumber: [_sumberEthnicFoods, _sumberWikipedia],
    ),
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
    asalUsul: AsalUsul(
      akarBudaya: 'Melayu',
      narasi:
          'Celimpungan memakai bola adonan sebesar tekwan, bukan irisan '
          'lenjer seperti laksan. Kuahnya santan pekat yang direbus bersama '
          'kunyit, merica, dan daun salam, bumbu yang membuat kuahnya '
          'berwarna kuning dan beraroma kuat.',
      sumber: [_sumberEthnicFoods, _sumberWikipedia],
    ),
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
    asalUsul: AsalUsul(
      akarBudaya: 'Tionghoa',
      narasi:
          'Mie celor termasuk hidangan Palembang yang berakar dari masakan '
          'Tionghoa, bersama pempek dan tekwan. Perbedaannya, kuahnya memakai '
          'santan kental dan kaldu udang, bukan kuah bening. Warung Mie Celor '
          '26 Ilir yang disebut di atas sudah berjualan sejak 1953 dan masih '
          'dijalankan keluarga.',
      sumber: [_sumberWikipedia],
    ),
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
    asalUsul: AsalUsul(
      akarBudaya: 'Melayu',
      narasi:
          'Mie lakso memakai mi dari sagu, bukan terigu, bahan yang sudah '
          'dikenal di Palembang sejak masa Sriwijaya. Kuah santannya '
          'berkerabat dengan kuah laksan dan celimpungan, dan biasanya '
          'disantap pagi hari di sekitar pasar dan alun-alun kota.',
      sumber: [_sumberWikipedia],
    ),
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
    varian: ['Pindang kuah bening', 'Pindang kuah kuning', 'Pindang tempoyak'],
    asalUsul: AsalUsul(
      akarBudaya: 'Melayu',
      narasi:
          'Pindang adalah cara memasak ikan berkuah asam-pedas yang menjadi '
          'penanda dapur Palembang. Ikan patin diambil dari Sungai Musi, dan '
          'rasa asamnya datang dari nanas serta tomat, bukan cuka. Pindang '
          'Palembang tercatat sebagai salah satu Kekayaan Intelektual '
          'Komunal kota ini.',
      sumber: [_sumberKik, _sumberWikipedia],
    ),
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
    asalUsul: AsalUsul(
      akarBudaya: 'Melayu',
      narasi:
          'Bumbu pindang yang sama dipakai untuk ikan dan untuk tulang sapi, '
          'sehingga pindang tulang terasa seperti versi darat dari pindang '
          'patin: pedas, asam, dan berkuah bening. Sumsum yang masih menempel '
          'di iga adalah bagian yang paling dicari.',
      sumber: [_sumberKik],
    ),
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
    asalUsul: AsalUsul(
      akarBudaya: 'Melayu & Jawa',
      narasi:
          'Istilah brengkes berasal dari bahasa Jawa dan merujuk pada cara '
          'memasak dalam bungkus daun. Di Palembang ia dipakai untuk ikan '
          'sungai berbumbu, sering bersama tempoyak, durian fermentasi yang '
          'juga tercatat sebagai kekayaan kuliner kota ini.',
      sumber: [_sumberWikipedia, _sumberKik],
    ),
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
    asalUsul: AsalUsul(
      akarBudaya: 'Melayu',
      narasi:
          'Burgo sudah ada sejak masa Kesultanan Palembang Darussalam pada '
          'abad ke-17. Adonannya dari tepung beras dan sagu, digulung tipis, '
          'dipotong, lalu disiram kuah santan berempah dengan ikan gabus. '
          'Seperti banyak hidangan Palembang lain, ia disantap pagi hari.',
      sumber: [_sumberDetikBurgo, _sumberKik],
    ),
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
    asalUsul: AsalUsul(
      akarBudaya: 'Melayu',
      narasi:
          'Lenggang memakai adonan ikan yang sama dengan pempek, tetapi '
          'dicampur telur lalu dipanggang dalam daun. Karena telurnya, '
          'teksturnya lebih lembut daripada pempek, dan tetap disantap '
          'dengan cuko.',
      sumber: [_sumberWikipedia],
    ),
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
    asalUsul: AsalUsul(
      akarBudaya: 'India',
      narasi:
          'HAR adalah inisial Haji Abdul Rozak, perantau dari Kerala, India '
          'Selatan. Ia membuka rumah makan martabaknya pada 1947 di kawasan '
          'Masjid Agung, dan sejak itu nama itu menjadi nama hidangannya '
          'sendiri. Yang membedakannya dari martabak biasa adalah kuah kari '
          'kentang yang disiram di atasnya.',
      sumber: [_sumberKompasHar],
    ),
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
    asalUsul: AsalUsul(
      akarBudaya: 'Melayu',
      narasi:
          'Otak-otak memakai cacahan ikan segar yang dicampur tapioka, '
          'santan, dan bumbu, lalu dibungkus daun pisang dan dipanggang di '
          'atas bara arang. Cara memasak ini membuatnya beraroma asap, '
          'berbeda dari pempek yang direbus atau digoreng.',
      sumber: [_sumberWikipedia],
    ),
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
    asalUsul: AsalUsul(
      akarBudaya: 'Melayu',
      narasi:
          'Kemplang dibuat dari adonan ikan dan sagu yang dikeringkan, lalu '
          'dipanggang atau digoreng hingga mengembang. Karena tahan lama, ia '
          'menjadi oleh-oleh yang paling mudah dibawa pulang, dan Kampung '
          'Kemplang di Pipa Reja masih menjadi sentra pembuatannya.',
      sumber: [_sumberWikipedia],
    ),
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
    asalUsul: AsalUsul(
      akarBudaya: 'Melayu & Belanda',
      narasi:
          'Maksuba lahir dari perpaduan budaya Melayu dengan pengaruh '
          'kolonial Belanda: cara memanggangnya berlapis-lapis menyerupai '
          'spekkoek, tetapi bahannya diubah mengikuti selera dan aturan '
          'setempat. Dahulu ia dipanggang di atas gendok dengan kayu bakar, '
          'dan kemampuan membuatnya menjadi ukuran kesiapan seorang '
          'perempuan Palembang untuk berumah tangga.',
      sumber: [_sumberJurnalMaksuba, _sumberKompasMaksuba],
    ),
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
    asalUsul: AsalUsul(
      akarBudaya: 'Melayu',
      narasi:
          'Namanya persis menggambarkan prosesnya: kue ini harus dikukus '
          'delapan jam, tidak kurang dan tidak lebih. Angka itu dimaknai '
          'sebagai keseimbangan hidup, delapan jam bekerja, delapan jam '
          'beristirahat, delapan jam beribadah. Dahulu kue ini hanya untuk '
          'kalangan bangsawan Kesultanan Palembang, kini lazim di hari besar.',
      sumber: [_sumberKompasHariSpesial, _sumberKik],
    ),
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
    asalUsul: AsalUsul(
      akarBudaya: 'Melayu',
      narasi:
          'Ragit termasuk kue basah dan kering yang selalu hadir dalam '
          'acara adat Palembang, salah satunya tradisi Kambangan. Ia '
          'dipanggang tipis di atas cetakan hingga renyah, lalu disusun '
          'dalam toples sebagai oleh-oleh.',
      sumber: [_sumberKompasHariSpesial],
    ),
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
    asalUsul: AsalUsul(
      akarBudaya: 'Melayu',
      narasi:
          'Lempok dibuat dari daging durian dan gula yang dimasak berjam-jam '
          'sampai mengental, sehingga tahan lama tanpa pengawet. Cara '
          'memasaknya mirip dodol di Jawa, tetapi aromanya berasal dari '
          'durian Sumatera. Tempoyak, durian fermentasi, juga tercatat '
          'sebagai kekayaan kuliner komunal Palembang.',
      sumber: [_sumberKik],
    ),
  ),
];

/// Jumlah item untuk cek syarat minimal 15.
int get jumlahMakanan => daftarMakanan.length;
