-- Q1. Ambil satu soal lengkap lewat key (Document: dokumen beserta informasi terkait)
SELECT d.isi_soal.pertanyaan, d.isi_soal.pilihan_jawaban, d.isi_soal.kunci, d.isi_soal.pembahasan
FROM `sdg_simpul_db`.`kontent_pembelajaran`.`detail_kuis` d USE KEYS "kuis::1";

-- Q2. Cari soal berdasarkan atribut
SELECT META().id AS doc_key, isi_soal.pertanyaan
FROM `sdg_simpul_db`.`kontent_pembelajaran`.`detail_kuis`
WHERE isi_soal.tipe = "uraian";

-- Q3. Soal tanpa pembahasan (bukti skema fleksibel)
SELECT META().id AS doc_key
FROM `sdg_simpul_db`.`kontent_pembelajaran`.`detail_kuis`
WHERE isi_soal.pembahasan IS MISSING;

-- Q4. Telusuri array bertingkat (rubrik soal uraian kuis 1)
SELECT META(d).id AS doc_key, r.kriteria, r.skor
FROM `sdg_simpul_db`.`kontent_pembelajaran`.`detail_kuis` d
UNNEST d.isi_soal.rubrik r
WHERE d.isi_soal.tipe = "uraian" AND d.id_kuis = 1;

-- Q5. Distribusi jenis soal
SELECT isi_soal.tipe AS tipe_soal, COUNT(*) AS jumlah
FROM `sdg_simpul_db`.`kontent_pembelajaran`.`detail_kuis`
GROUP BY isi_soal.tipe;

-- Q6. Materi dengan jumlah subbab berbeda
SELECT judul_materi, ARRAY_LENGTH(isi_materi.subbab) AS jumlah_subbab
FROM `sdg_simpul_db`.`kontent_pembelajaran`.`materi_pembelajaran`
ORDER BY jumlah_subbab DESC;

-- Q7. Struktur bersarang di dalam materi (anak subbab)
SELECT s.judul AS subbab, ARRAY_LENGTH(s.anak_subbab) AS jumlah_anak
FROM `sdg_simpul_db`.`kontent_pembelajaran`.`materi_pembelajaran` m
USE KEYS "materi::4"
UNNEST m.isi_materi.subbab s
WHERE s.anak_subbab IS NOT MISSING;
