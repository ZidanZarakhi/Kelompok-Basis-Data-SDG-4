-- ===== 1. Data induk =====
INSERT IGNORE INTO kelas (id_kelas, nama_kelas, tingkat, tahun_ajaran) VALUES
(1, '7A', 7, '2025/2026'),
(2, '7B', 7, '2025/2026'),
(3, '8A', 8, '2025/2026');

INSERT IGNORE INTO pengguna (id_pengguna, nama, email, password, role) VALUES
(1, 'Admin Simpul',   'admin@simpul.id',      '$2y$10$contohhashadmin',  'admin'),
(2, 'Budi Santoso',   'budi.guru@simpul.id',  '$2y$10$contohhashbudi',   'guru'),
(3, 'Sari Wulandari', 'sari.guru@simpul.id',  '$2y$10$contohhashsari',   'guru');

-- ===== 2. Kuis (induk soal) =====
INSERT IGNORE INTO kuis (id_kuis, id_pengguna, judul_kuis, deskripsi, kode_kuis) VALUES
(1, 2, 'Kuis Pecahan',            'Latihan operasi pecahan dasar',        'KUIS-MTK-01'),
(2, 3, 'Kuis Sistem Tata Surya',  'Pengenalan planet dan rotasi bumi',    'KUIS-IPA-01'),
(3, 2, 'Kuis Teks Deskripsi',     'Memahami ciri dan struktur teks',      'KUIS-IND-01');

-- ===== 3. Detail soal (variasi struktur) =====
INSERT INTO detail_soal_json (id_kuis, nomor_soal, detail_soal) VALUES

-- Kuis 1: pilihan ganda lengkap (ada pembahasan)
(1, 1, JSON_OBJECT(
  'tipe', 'pilihan_ganda',
  'pertanyaan', 'Hasil dari 1/2 + 1/4 adalah ...',
  'pilihan_jawaban', JSON_ARRAY(
      JSON_OBJECT('label','A','teks','3/4'),
      JSON_OBJECT('label','B','teks','2/6'),
      JSON_OBJECT('label','C','teks','1/6'),
      JSON_OBJECT('label','D','teks','2/4')),
  'kunci', 'A',
  'pembahasan', 'Samakan penyebut: 2/4 + 1/4 = 3/4.',
  'skor', 10)),

(1, 2, JSON_OBJECT(
  'tipe', 'pilihan_ganda',
  'pertanyaan', 'Hasil dari 2/3 x 3/5 adalah ...',
  'pilihan_jawaban', JSON_ARRAY(
      JSON_OBJECT('label','A','teks','5/8'),
      JSON_OBJECT('label','B','teks','2/5'),
      JSON_OBJECT('label','C','teks','6/8'),
      JSON_OBJECT('label','D','teks','1/5')),
  'kunci', 'B',
  'pembahasan', 'Kalikan pembilang dan penyebut: (2x3)/(3x5) = 6/15 = 2/5.',
  'skor', 10)),

-- pilihan ganda TANPA pembahasan (kasus field MISSING)
(1, 3, JSON_OBJECT(
  'tipe', 'pilihan_ganda',
  'pertanyaan', 'Manakah pecahan terbesar?',
  'pilihan_jawaban', JSON_ARRAY(
      JSON_OBJECT('label','A','teks','1/2'),
      JSON_OBJECT('label','B','teks','3/4'),
      JSON_OBJECT('label','C','teks','2/5'),
      JSON_OBJECT('label','D','teks','1/3')),
  'kunci', 'B',
  'skor', 10)),

-- uraian: tanpa pilihan_jawaban, ada rubrik bertingkat
(1, 4, JSON_OBJECT(
  'tipe', 'uraian',
  'pertanyaan', 'Ani memiliki 3/4 kg gula dan memakai 1/2 kg untuk membuat kue. Berapa sisa gula Ani? Jelaskan langkahmu.',
  'rubrik', JSON_ARRAY(
      JSON_OBJECT('kriteria','Menyamakan penyebut','skor',3),
      JSON_OBJECT('kriteria','Menghitung pengurangan dengan benar','skor',4),
      JSON_OBJECT('kriteria','Menulis jawaban akhir 1/4 kg','skor',3)),
  'kata_kunci', JSON_ARRAY('penyebut','pengurangan','1/4'),
  'skor_maks', 10)),

-- benar/salah: struktur lain lagi
(1, 5, JSON_OBJECT(
  'tipe', 'benar_salah',
  'pernyataan', '3/6 senilai dengan 1/2.',
  'kunci', true,
  'pembahasan', 'Bagi pembilang dan penyebut dengan 3, hasilnya 1/2.',
  'skor', 5)),

-- Kuis 2
(2, 1, JSON_OBJECT(
  'tipe', 'pilihan_ganda',
  'pertanyaan', 'Planet yang paling dekat dengan Matahari adalah ...',
  'pilihan_jawaban', JSON_ARRAY(
      JSON_OBJECT('label','A','teks','Venus'),
      JSON_OBJECT('label','B','teks','Merkurius'),
      JSON_OBJECT('label','C','teks','Mars'),
      JSON_OBJECT('label','D','teks','Bumi')),
  'kunci', 'B',
  'pembahasan', 'Merkurius adalah planet dengan orbit terdekat dari Matahari.',
  'skor', 10)),

(2, 2, JSON_OBJECT(
  'tipe', 'pilihan_ganda',
  'pertanyaan', 'Berapa jumlah planet di tata surya kita?',
  'pilihan_jawaban', JSON_ARRAY(
      JSON_OBJECT('label','A','teks','7'),
      JSON_OBJECT('label','B','teks','8'),
      JSON_OBJECT('label','C','teks','9'),
      JSON_OBJECT('label','D','teks','10')),
  'kunci', 'B',
  'skor', 10)),

(2, 3, JSON_OBJECT(
  'tipe', 'uraian',
  'pertanyaan', 'Jelaskan mengapa di Bumi terjadi siang dan malam!',
  'rubrik', JSON_ARRAY(
      JSON_OBJECT('kriteria','Menyebut rotasi Bumi','skor',5),
      JSON_OBJECT('kriteria','Menghubungkan dengan sisi yang terkena cahaya Matahari','skor',5)),
  'skor_maks', 10)),

-- isian singkat: punya beberapa jawaban benar
(2, 4, JSON_OBJECT(
  'tipe', 'isian_singkat',
  'pertanyaan', 'Planet yang terkenal memiliki cincin adalah ...',
  'jawaban_benar', JSON_ARRAY('Saturnus','saturnus'),
  'huruf_besar_kecil_berpengaruh', false,
  'skor', 5)),

-- Kuis 3
(3, 1, JSON_OBJECT(
  'tipe', 'pilihan_ganda',
  'pertanyaan', 'Teks deskripsi bertujuan untuk ...',
  'pilihan_jawaban', JSON_ARRAY(
      JSON_OBJECT('label','A','teks','Menggambarkan objek secara rinci'),
      JSON_OBJECT('label','B','teks','Membujuk pembaca'),
      JSON_OBJECT('label','C','teks','Menceritakan urutan kejadian'),
      JSON_OBJECT('label','D','teks','Memberi petunjuk langkah')),
  'kunci', 'A',
  'pembahasan', 'Teks deskripsi melukiskan objek sehingga pembaca seolah melihatnya langsung.',
  'skor', 10)),

(3, 2, JSON_OBJECT(
  'tipe', 'uraian',
  'pertanyaan', 'Tulislah satu paragraf deskripsi tentang suasana kelasmu!',
  'rubrik', JSON_ARRAY(
      JSON_OBJECT('kriteria','Menggunakan kata sifat yang tepat','skor',4),
      JSON_OBJECT('kriteria','Kalimat runtut dan jelas','skor',3),
      JSON_OBJECT('kriteria','Ejaan dan tanda baca','skor',3)),
  'skor_maks', 10)),

(3, 3, JSON_OBJECT(
  'tipe', 'benar_salah',
  'pernyataan', 'Teks deskripsi harus selalu memuat tokoh dan alur cerita.',
  'kunci', false,
  'pembahasan', 'Alur dan tokoh ciri teks narasi, bukan deskripsi.',
  'skor', 5));

-- ===== 4. Detail materi (jumlah subbab bervariasi) =====
INSERT INTO detail_materi_json (id_pengguna, id_kelas, judul_materi, detail_materi) VALUES

-- 1 subbab, tanpa materi_pendukung
(2, 1, 'Pengenalan Pecahan', JSON_OBJECT(
  'tipe', 'teks',
  'subbab', JSON_ARRAY(
      JSON_OBJECT('judul','Apa itu pecahan','isi','Pecahan menyatakan bagian dari suatu keseluruhan.')))),

-- 4 subbab + materi pendukung campuran
(2, 1, 'Operasi Hitung Pecahan', JSON_OBJECT(
  'tipe', 'teks',
  'subbab', JSON_ARRAY(
      JSON_OBJECT('judul','Penjumlahan','isi','Samakan penyebut terlebih dahulu, lalu jumlahkan pembilang.'),
      JSON_OBJECT('judul','Pengurangan','isi','Samakan penyebut, lalu kurangkan pembilang.'),
      JSON_OBJECT('judul','Perkalian','isi','Kalikan pembilang dengan pembilang dan penyebut dengan penyebut.'),
      JSON_OBJECT('judul','Pembagian','isi','Kalikan dengan kebalikan pecahan pembagi.')),
  'materi_pendukung', JSON_ARRAY(
      JSON_OBJECT('jenis','video','judul','Operasi pecahan','url','https://contoh.id/video/pecahan'),
      JSON_OBJECT('jenis','pdf','judul','Latihan soal pecahan','url','https://contoh.id/pdf/latihan-pecahan.pdf')),
  'estimasi_menit', 45)),

-- 3 subbab, materi pendukung 1
(3, 2, 'Sistem Tata Surya', JSON_OBJECT(
  'tipe', 'teks',
  'subbab', JSON_ARRAY(
      JSON_OBJECT('judul','Matahari sebagai pusat','isi','Matahari adalah bintang pusat tata surya.'),
      JSON_OBJECT('judul','Planet dalam','isi','Merkurius, Venus, Bumi, dan Mars.'),
      JSON_OBJECT('judul','Planet luar','isi','Jupiter, Saturnus, Uranus, dan Neptunus.')),
  'materi_pendukung', JSON_ARRAY(
      JSON_OBJECT('jenis','gambar','judul','Diagram orbit planet','url','https://contoh.id/img/orbit.png')))),

-- 2 subbab, ada tingkat kesulitan
(3, 2, 'Rotasi dan Revolusi Bumi', JSON_OBJECT(
  'tipe', 'teks',
  'subbab', JSON_ARRAY(
      JSON_OBJECT('judul','Rotasi','isi','Perputaran Bumi pada porosnya menyebabkan siang dan malam.'),
      JSON_OBJECT('judul','Revolusi','isi','Peredaran Bumi mengelilingi Matahari menyebabkan pergantian musim.')),
  'tingkat_kesulitan', 'sedang')),

-- subbab bertingkat (anak subbab)
(2, 3, 'Teks Deskripsi', JSON_OBJECT(
  'tipe', 'teks',
  'subbab', JSON_ARRAY(
      JSON_OBJECT('judul','Pengertian','isi','Teks yang menggambarkan objek secara rinci.'),
      JSON_OBJECT('judul','Struktur teks','isi','Terdiri dari identifikasi dan deskripsi bagian.',
          'anak_subbab', JSON_ARRAY(
              JSON_OBJECT('judul','Identifikasi','isi','Pengenalan objek yang dideskripsikan.'),
              JSON_OBJECT('judul','Deskripsi bagian','isi','Penjelasan ciri-ciri objek.'))),
      JSON_OBJECT('judul','Kaidah kebahasaan','isi','Memakai kata sifat dan majas perbandingan.')))),

-- 1 subbab, tanpa field tambahan sama sekali
(3, 3, 'Majas dalam Teks Deskripsi', JSON_OBJECT(
  'tipe', 'teks',
  'subbab', JSON_ARRAY(
      JSON_OBJECT('judul','Majas perbandingan','isi','Contoh: perumpamaan, metafora, personifikasi.'))));
