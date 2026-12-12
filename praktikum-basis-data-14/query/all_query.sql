
/*
-- AKTIVITAS 1
SELECT
    id_siswa,
    COUNT(*) AS total_jawaban,
    SUM(benar) AS total_benar
FROM jawaban_cek_paham
GROUP BY id_siswa;
*/

/*
-- AKTIVITAS 2
EXPLAIN
SELECT
    id_siswa,
    COUNT(*) AS total_jawaban,
    SUM(benar) AS total_benar
FROM jawaban_cek_paham
WHERE waktu_submit > '2026-11-30'
GROUP BY id_siswa;
*/

/*
-- AKTIVITAS 3
CREATE INDEX idx_jawaban_waktu_siswa_benar
ON jawaban_cek_paham(waktu_submit, id_siswa, benar);

EXPLAIN
SELECT s.nama_lengkap,
       COUNT(*) AS total_jawaban,
       SUM(j.benar) AS total_benar
FROM jawaban_cek_paham j
JOIN siswa s ON j.id_siswa = s.id_siswa
WHERE j.waktu_submit >= '2026-11-26'
GROUP BY s.id_siswa, s.nama_lengkap;
*/

-- AKTIVITAS 4

/*
-- Data Testing
INSERT IGNORE INTO kelas (id_kelas, tingkat, nama_kelas, tahun_ajaran, kode_kelas) VALUES
(101, 12, 'XII IPA 4', '2030/2031', 'FOR123'),
(201, 12, 'XII IPS 4', '2030/2031', 'FOR321');

INSERT IGNORE INTO siswa (id_siswa, id_kelas, kode_siswa, nama_lengkap, status) VALUES
(101, 101, 'SIS0101', 'Joko Armadilo', 'aktif'),
(202, 201, 'SIS0202', 'Budi Santoso', 'aktif');

INSERT IGNORE INTO jawaban_cek_paham
  (id_jawaban, id_cek_paham, id_soal, id_siswa, jawaban, benar, waktu_submit) VALUES
  (101, 17, 'soal::17::1', 101, 'C', TRUE,  '2026-12-05 10:00:00'),
  (102, 17, 'soal::17::2', 101, 'A', TRUE,  '2026-12-05 10:01:00'),
  (103, 17, 'soal::17::1', 202, 'D', FALSE, '2026-12-05 10:02:00'),
  (104, 17, 'soal::17::2', 202, 'B', FALSE, '2026-12-05 10:03:00');

SELECT id_jawaban, id_siswa, id_soal, jawaban, benar
FROM jawaban_cek_paham
WHERE id_jawaban BETWEEN 101 AND 199
ORDER BY id_jawaban;


-- Update + Commit
START TRANSACTION;
UPDATE jawaban_cek_paham
SET jawaban = 'D', benar = FALSE
WHERE id_jawaban = 101;

SELECT id_jawaban, jawaban, benar FROM jawaban_cek_paham WHERE id_jawaban = 101;
COMMIT;
SELECT id_jawaban, jawaban, benar FROM jawaban_cek_paham WHERE id_jawaban = 101;


-- Update + Rollback
SELECT id_jawaban, jawaban, benar FROM jawaban_cek_paham WHERE id_jawaban = 102;

START TRANSACTION;
UPDATE jawaban_cek_paham
SET jawaban = 'B', benar = FALSE
WHERE id_jawaban = 102;

SELECT id_jawaban, jawaban, benar FROM jawaban_cek_paham WHERE id_jawaban = 102;
ROLLBACK;
SELECT id_jawaban, jawaban, benar FROM jawaban_cek_paham WHERE id_jawaban = 102;
*/



/*
INSERT INTO respon_kotak_saran
(id_respon, id_kotak_saran, skala_likert, komentar, disembunyikan, tanggal)
VALUES
(21, 2, 5, 'Guru sabar menjawab pertanyaan kami, tolong dipertahankan.', FALSE, '2026-11-06'),
(22, 2, 4, 'Secara umum cara mengajarnya baik, hanya kadang kecepatannya agak cepat.', FALSE, '2026-11-04'),
(23, 2, 4, 'Penjelasan sudah jelas, semoga contoh soalnya ditambah lagi.', FALSE, '2026-11-04'),
(24, 2, 5, 'Suasana kelas menyenangkan dan contoh yang diberikan sangat membantu.', FALSE, '2026-11-06'),
(25, 2, 5, 'Guru sabar menjawab pertanyaan kami, tolong dipertahankan.', FALSE, '2026-11-06'),
*/
