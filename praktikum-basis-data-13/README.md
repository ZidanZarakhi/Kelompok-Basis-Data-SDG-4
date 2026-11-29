# Praktikum Modul 13 - Migrasi Selektif MySQL ke Couchbase

Kelompok: SDG 4 (Pendidikan Berkualitas)
Proyek: Simpul
DBMS sumber: MySQL
DBMS tujuan: Couchbase (Document Database)

## Data yang dimigrasikan
- detail_kuis -> collection detail_kuis (bucket sdg_simpul_db, scope kontent_pembelajaran)
- materi_pembelajaran -> collection materi_pembelajaran

## Data yang tetap di MySQL
pengguna, kelas, siswa, kuis, hasil_kuis, umpan_balik

## Isi repository
- mysql/ : skema dan data sumber
- migration/ : ekstraksi, transformasi, loading
- target-dbms/ : struktur, CRUD, query workload Couchbase
- evidence/screenshots/ : bukti hasil

## Hasil
Jumlah data sumber = jumlah data hasil migrasi. Operasi Create, Read, Update, Delete berhasil.
