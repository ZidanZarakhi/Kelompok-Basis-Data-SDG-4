-- INSERT
INSERT INTO `sdg_simpul_db_evaluasi`.`umpan_balik`.`kotak_saran` (KEY, VALUE)
VALUES ("21", {
  "type": "kotak_saran",
  "id_kotak_saran": 21, "id_guru": 2, "id_kelas": 1,
  "periode": "2026-12-M2", "ambang_minimum": 5, "status": "dibuka",
  "respons": [
    {"id_respon": "21", "skala_likert": 4,
     "komentar": "Penjelasan jelas, mohon tambah latihan soal.",
     "disembunyikan": false, "tanggal": "2026-12-10"}
  ]
});

-- SELECT 
SELECT id_kotak_saran, periode, ARRAY_LENGTH(respons) AS jumlah_respons
FROM `sdg_simpul_db`.`umpan_balik`.`kotak_saran`
ORDER BY id_kotak_saran;

-- UPDATE
UPDATE `sdg_simpul_db`.`umpan_balik`.`kotak_saran` AS k
USE KEYS "21"
SET k.respons = ARRAY_APPEND(k.respons, {
  "id_respon": "22", "skala_likert": 5,
  "komentar": "Suasana kelas menyenangkan.",
  "disembunyikan": false, "tanggal": "2026-12-10"
})
RETURNING ARRAY_LENGTH(k.respons) AS jumlah_respons;

-- DELETE
DELETE FROM `sdg_simpul_db`.`umpan_balik`.`kotak_saran`
USE KEYS "kotak_saran::21"
RETURNING META().id;
