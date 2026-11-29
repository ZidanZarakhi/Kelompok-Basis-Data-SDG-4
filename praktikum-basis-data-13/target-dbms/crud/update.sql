UPDATE `sdg_simpul_db`.`kontent_pembelajaran`.`detail_kuis` USE KEYS "kuis::16"
SET isi_soal.pembahasan = "Jawaban A benar karena ini soal uji.",
    isi_soal.skor = 15
RETURNING isi_soal;
