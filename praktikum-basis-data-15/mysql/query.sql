-- INSERT
INSERT INTO sdg_simpul_db_evaluasi.kotak_saran (
    id_kotak_saran,
    id_guru,
    id_kelas,
    periode,
    ambang_minimum,
    status,
    respons
)
VALUES (
    21,
    2,
    1,
    '2026-12-M2',
    5,
    'dibuka',
    JSON_ARRAY(
        JSON_OBJECT(
            'id_respon', '21',
            'skala_likert', 4,
            'komentar', 'Penjelasan jelas, mohon tambah latihan soal.',
            'disembunyikan', false,
            'tanggal', '2026-12-10'
        )
    )
);

-- SELECT
SELECT
    id_kotak_saran,
    periode,
    JSON_LENGTH(respons) AS jumlah_respons
FROM sdg_simpul_db_evaluasi.kotak_saran
ORDER BY id_kotak_saran;


-- UPDATE
UPDATE sdg_simpul_db_evaluasi.kotak_saran
SET respons = JSON_ARRAY_APPEND(
    respons,
    '$',
    JSON_OBJECT(
        'id_respon', '22',
        'skala_likert', 5,
        'komentar', 'Suasana kelas menyenangkan.',
        'disembunyikan', false,
        'tanggal', '2026-12-10'
    )
)
WHERE id_kotak_saran = 21;

-- DELETE
DELETE FROM sdg_simpul_db_evaluasi.kotak_saran
WHERE id_kotak_saran = 21;
