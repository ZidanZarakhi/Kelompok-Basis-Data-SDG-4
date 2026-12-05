-- MySQL dump 10.13  Distrib 8.0.46, for Linux (x86_64)
--
-- Host: localhost    Database: sdg_simpul_db_evaluasi
-- ------------------------------------------------------
-- Server version	5.5.5-10.4.28-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `cek_paham`
--

DROP TABLE IF EXISTS `cek_paham`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cek_paham` (
  `id_cek_paham` int(11) NOT NULL AUTO_INCREMENT,
  `id_guru` int(11) NOT NULL,
  `id_kelas` int(11) NOT NULL,
  `mapel` varchar(50) NOT NULL,
  `topik` varchar(100) NOT NULL,
  `tujuan_pembelajaran` varchar(255) NOT NULL,
  `judul` varchar(100) NOT NULL,
  `tanggal` date NOT NULL,
  `status` enum('draf','dibuka','ditutup') NOT NULL DEFAULT 'draf',
  PRIMARY KEY (`id_cek_paham`),
  KEY `idx_cek_paham_kelas` (`id_kelas`,`tanggal`),
  KEY `fk_cek_paham_guru` (`id_guru`),
  CONSTRAINT `fk_cek_paham_guru` FOREIGN KEY (`id_guru`) REFERENCES `pengguna` (`id_pengguna`),
  CONSTRAINT `fk_cek_paham_kelas` FOREIGN KEY (`id_kelas`) REFERENCES `kelas` (`id_kelas`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cek_paham`
--

LOCK TABLES `cek_paham` WRITE;
/*!40000 ALTER TABLE `cek_paham` DISABLE KEYS */;
INSERT INTO `cek_paham` VALUES (1,2,1,'Matematika','Eksponen dan Logaritma','Siswa dapat menyederhanakan bentuk eksponen dan menerapkan sifat logaritma','Cek Paham Eksponen dan Logaritma','2026-11-02','ditutup'),(2,2,2,'Matematika','Eksponen dan Logaritma','Siswa dapat menyederhanakan bentuk eksponen dan menerapkan sifat logaritma','Cek Paham Eksponen dan Logaritma','2026-11-03','ditutup'),(3,5,3,'Matematika','Eksponen dan Logaritma','Siswa dapat menyederhanakan bentuk eksponen dan menerapkan sifat logaritma','Cek Paham Eksponen dan Logaritma','2026-11-04','ditutup'),(4,5,4,'Matematika','Eksponen dan Logaritma','Siswa dapat menyederhanakan bentuk eksponen dan menerapkan sifat logaritma','Cek Paham Eksponen dan Logaritma','2026-11-05','ditutup'),(5,3,1,'Bahasa Indonesia','Teks Deskripsi','Siswa dapat mengidentifikasi struktur dan kaidah kebahasaan teks deskripsi','Cek Paham Teks Deskripsi','2026-11-09','ditutup'),(6,3,2,'Bahasa Indonesia','Teks Deskripsi','Siswa dapat mengidentifikasi struktur dan kaidah kebahasaan teks deskripsi','Cek Paham Teks Deskripsi','2026-11-10','ditutup'),(7,6,3,'Bahasa Indonesia','Teks Deskripsi','Siswa dapat mengidentifikasi struktur dan kaidah kebahasaan teks deskripsi','Cek Paham Teks Deskripsi','2026-11-11','ditutup'),(8,6,4,'Bahasa Indonesia','Teks Deskripsi','Siswa dapat mengidentifikasi struktur dan kaidah kebahasaan teks deskripsi','Cek Paham Teks Deskripsi','2026-11-13','ditutup'),(9,4,1,'Bahasa Inggris','Descriptive Text','Siswa dapat menyebutkan ciri umum dan unsur kebahasaan descriptive text','Cek Paham Descriptive Text','2026-11-16','ditutup'),(10,4,2,'Bahasa Inggris','Descriptive Text','Siswa dapat menyebutkan ciri umum dan unsur kebahasaan descriptive text','Cek Paham Descriptive Text','2026-11-17','ditutup'),(11,7,3,'Bahasa Inggris','Descriptive Text','Siswa dapat menyebutkan ciri umum dan unsur kebahasaan descriptive text','Cek Paham Descriptive Text','2026-11-19','ditutup'),(12,7,4,'Bahasa Inggris','Descriptive Text','Siswa dapat menyebutkan ciri umum dan unsur kebahasaan descriptive text','Cek Paham Descriptive Text','2026-11-20','ditutup'),(13,2,1,'Matematika','Persamaan dan Fungsi Kuadrat','Siswa dapat menentukan akar dan grafik fungsi kuadrat','Cek Paham Persamaan dan Fungsi Kuadrat','2026-11-23','ditutup'),(14,2,2,'Matematika','Persamaan dan Fungsi Kuadrat','Siswa dapat menentukan akar dan grafik fungsi kuadrat','Cek Paham Persamaan dan Fungsi Kuadrat','2026-11-25','ditutup'),(15,5,3,'Matematika','Persamaan dan Fungsi Kuadrat','Siswa dapat menentukan akar dan grafik fungsi kuadrat','Cek Paham Persamaan dan Fungsi Kuadrat','2026-11-26','ditutup'),(16,5,4,'Matematika','Persamaan dan Fungsi Kuadrat','Siswa dapat menentukan akar dan grafik fungsi kuadrat','Cek Paham Persamaan dan Fungsi Kuadrat','2026-11-27','ditutup'),(17,3,1,'Bahasa Indonesia','Teks Prosedur','Siswa dapat menyusun langkah-langkah prosedur secara runtut','Cek Paham Teks Prosedur','2026-12-01','ditutup'),(18,3,2,'Bahasa Indonesia','Teks Prosedur','Siswa dapat menyusun langkah-langkah prosedur secara runtut','Cek Paham Teks Prosedur','2026-12-02','ditutup'),(19,6,3,'Bahasa Indonesia','Teks Prosedur','Siswa dapat menyusun langkah-langkah prosedur secara runtut','Cek Paham Teks Prosedur','2026-12-04','dibuka'),(20,6,4,'Bahasa Indonesia','Teks Prosedur','Siswa dapat menyusun langkah-langkah prosedur secara runtut','Cek Paham Teks Prosedur','2026-12-07','draf');
/*!40000 ALTER TABLE `cek_paham` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jawaban_cek_paham`
--

DROP TABLE IF EXISTS `jawaban_cek_paham`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jawaban_cek_paham` (
  `id_jawaban` int(11) NOT NULL AUTO_INCREMENT,
  `id_cek_paham` int(11) NOT NULL,
  `id_soal` int(11) NOT NULL,
  `id_siswa` int(11) NOT NULL,
  `jawaban` char(1) NOT NULL,
  `benar` tinyint(1) NOT NULL,
  `waktu_submit` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id_jawaban`),
  UNIQUE KEY `id_soal` (`id_soal`,`id_siswa`),
  KEY `idx_jawaban_sesi_siswa` (`id_cek_paham`,`id_siswa`),
  KEY `fk_jawaban_soal_sesi` (`id_soal`,`id_cek_paham`),
  KEY `fk_jawaban_siswa` (`id_siswa`),
  CONSTRAINT `fk_jawaban_siswa` FOREIGN KEY (`id_siswa`) REFERENCES `siswa` (`id_siswa`),
  CONSTRAINT `fk_jawaban_soal_sesi` FOREIGN KEY (`id_soal`, `id_cek_paham`) REFERENCES `soal_cek_paham` (`id_soal_cek_paham`, `id_cek_paham`) ON DELETE CASCADE,
  CONSTRAINT `ck_jawaban_pilihan` CHECK (`jawaban` in ('A','B','C','D'))
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jawaban_cek_paham`
--

LOCK TABLES `jawaban_cek_paham` WRITE;
/*!40000 ALTER TABLE `jawaban_cek_paham` DISABLE KEYS */;
INSERT INTO `jawaban_cek_paham` VALUES (1,17,33,1,'C',1,'2026-12-01 11:17:52'),(2,17,34,1,'A',1,'2026-12-01 11:18:21'),(3,17,33,2,'D',0,'2026-12-01 12:48:36'),(4,17,34,2,'A',1,'2026-12-01 12:49:09'),(5,17,33,3,'C',1,'2026-12-01 11:02:34'),(6,17,34,3,'D',0,'2026-12-01 11:03:22'),(7,17,33,4,'C',1,'2026-12-01 12:34:03'),(8,17,34,4,'A',1,'2026-12-01 12:34:31'),(9,17,33,5,'C',1,'2026-12-01 10:45:29'),(10,17,34,5,'B',0,'2026-12-01 10:46:34'),(11,15,29,11,'C',0,'2026-11-26 11:40:45'),(12,15,30,11,'B',0,'2026-11-26 11:41:50'),(13,15,29,12,'D',1,'2026-11-26 11:05:51'),(14,15,30,12,'D',1,'2026-11-26 11:07:05'),(15,15,29,13,'D',1,'2026-11-26 10:41:31'),(16,15,30,13,'D',1,'2026-11-26 10:42:29'),(17,15,29,14,'D',1,'2026-11-26 11:54:56'),(18,15,30,14,'D',1,'2026-11-26 11:55:26'),(19,15,29,15,'D',1,'2026-11-26 12:17:56'),(20,15,30,15,'A',0,'2026-11-26 12:18:26');
/*!40000 ALTER TABLE `jawaban_cek_paham` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `kelas`
--

DROP TABLE IF EXISTS `kelas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `kelas` (
  `id_kelas` int(11) NOT NULL AUTO_INCREMENT,
  `tingkat` tinyint(3) unsigned NOT NULL,
  `nama_kelas` varchar(20) NOT NULL,
  `tahun_ajaran` varchar(9) NOT NULL,
  `kode_kelas` varchar(10) NOT NULL,
  PRIMARY KEY (`id_kelas`),
  UNIQUE KEY `kode_kelas` (`kode_kelas`),
  UNIQUE KEY `tahun_ajaran` (`tahun_ajaran`,`nama_kelas`),
  CONSTRAINT `ck_kelas_tingkat` CHECK (`tingkat` between 10 and 12)
) ENGINE=InnoDB AUTO_INCREMENT=202 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kelas`
--

LOCK TABLES `kelas` WRITE;
/*!40000 ALTER TABLE `kelas` DISABLE KEYS */;
INSERT INTO `kelas` VALUES (1,10,'X-1','2026/2027','33F5BZ'),(2,10,'X-2','2026/2027','PVS5L2'),(3,10,'X-3','2026/2027','Q7JCYW'),(4,10,'X-4','2026/2027','K6WL76'),(5,10,'X-5','2026/2027','SQJX7R'),(6,10,'X-6','2026/2027','NTVKKR'),(7,11,'XI IPA 1','2026/2027','WYLRWN'),(8,11,'XI IPA 2','2026/2027','SGLGN2'),(9,11,'XI IPA 3','2026/2027','KKVV5T'),(10,11,'XI IPA 4','2026/2027','NGGTP2'),(11,11,'XI IPS 1','2026/2027','7CA35Q'),(12,11,'XI IPS 2','2026/2027','U7BKS3'),(13,11,'XI IPS 3','2026/2027','AR54QQ'),(14,12,'XII IPA 1','2026/2027','MH75WS'),(15,12,'XII IPA 2','2026/2027','G4R3LS'),(16,12,'XII IPA 3','2026/2027','587B4M'),(17,12,'XII IPA 4','2026/2027','WA29GC'),(18,12,'XII IPS 1','2026/2027','SPLNYG'),(19,12,'XII IPS 2','2026/2027','7P8BZX'),(20,12,'XII IPS 3','2026/2027','47PM3H'),(101,12,'XII IPA 4','2030/2031','FOR123'),(201,12,'XII IPS 4','2030/2031','FOR321');
/*!40000 ALTER TABLE `kelas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `kotak_saran`
--

DROP TABLE IF EXISTS `kotak_saran`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `kotak_saran` (
  `id_kotak_saran` int(11) NOT NULL AUTO_INCREMENT,
  `id_guru` int(11) NOT NULL,
  `id_kelas` int(11) NOT NULL,
  `periode` varchar(20) NOT NULL,
  `ambang_minimum` tinyint(3) unsigned NOT NULL DEFAULT 5,
  `status` enum('dibuka','ditutup') NOT NULL DEFAULT 'dibuka',
  PRIMARY KEY (`id_kotak_saran`),
  KEY `idx_kotak_guru_kelas` (`id_guru`,`id_kelas`,`periode`),
  KEY `fk_kotak_kelas` (`id_kelas`),
  CONSTRAINT `fk_kotak_guru` FOREIGN KEY (`id_guru`) REFERENCES `pengguna` (`id_pengguna`),
  CONSTRAINT `fk_kotak_kelas` FOREIGN KEY (`id_kelas`) REFERENCES `kelas` (`id_kelas`),
  CONSTRAINT `ck_kotak_ambang` CHECK (`ambang_minimum` >= 1)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kotak_saran`
--

LOCK TABLES `kotak_saran` WRITE;
/*!40000 ALTER TABLE `kotak_saran` DISABLE KEYS */;
INSERT INTO `kotak_saran` VALUES (1,2,1,'2026-11-M1',5,'ditutup'),(2,3,1,'2026-11-M1',5,'ditutup'),(3,4,1,'2026-11-M1',5,'ditutup'),(4,2,2,'2026-11-M1',5,'ditutup'),(5,3,2,'2026-11-M1',5,'ditutup'),(6,4,2,'2026-11-M1',5,'ditutup'),(7,5,3,'2026-11-M1',5,'ditutup'),(8,6,3,'2026-11-M1',5,'ditutup'),(9,7,3,'2026-11-M1',5,'ditutup'),(10,5,4,'2026-11-M1',5,'ditutup'),(11,6,4,'2026-11-M1',5,'ditutup'),(12,7,4,'2026-11-M1',5,'ditutup'),(13,2,1,'2026-12-M1',5,'dibuka'),(14,3,1,'2026-12-M1',5,'dibuka'),(15,4,1,'2026-12-M1',5,'dibuka'),(16,2,2,'2026-12-M1',5,'dibuka'),(17,3,2,'2026-12-M1',5,'dibuka'),(18,4,2,'2026-12-M1',5,'dibuka'),(19,5,3,'2026-12-M1',5,'dibuka'),(20,6,3,'2026-12-M1',5,'dibuka');
/*!40000 ALTER TABLE `kotak_saran` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mapel`
--

DROP TABLE IF EXISTS `mapel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mapel` (
  `id_mapel` int(11) NOT NULL AUTO_INCREMENT,
  `nama_mapel` varchar(50) NOT NULL,
  PRIMARY KEY (`id_mapel`),
  UNIQUE KEY `nama_mapel` (`nama_mapel`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mapel`
--

LOCK TABLES `mapel` WRITE;
/*!40000 ALTER TABLE `mapel` DISABLE KEYS */;
INSERT INTO `mapel` VALUES (2,'Bahasa Indonesia'),(3,'Bahasa Inggris'),(1,'Matematika');
/*!40000 ALTER TABLE `mapel` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pengguna`
--

DROP TABLE IF EXISTS `pengguna`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pengguna` (
  `id_pengguna` int(11) NOT NULL AUTO_INCREMENT,
  `nama` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `peran` enum('admin','guru','wali') NOT NULL,
  `status_akun` enum('aktif','nonaktif') NOT NULL DEFAULT 'aktif',
  PRIMARY KEY (`id_pengguna`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pengguna`
--

LOCK TABLES `pengguna` WRITE;
/*!40000 ALTER TABLE `pengguna` DISABLE KEYS */;
INSERT INTO `pengguna` VALUES (1,'Dewi Maharani, S.Kom.','dewi.maharani@sma-contoh.example.com','$2y$10$ORA2V.RUQ6NFn7LFdWhDK3BG2nXh37dfX3PzNw2mHc0HZkNRsQeP5','admin','aktif'),(2,'Indah Safitri, S.Pd.','indah.safitri@sma-contoh.example.com','$2y$10$aKw8SaS1xpzXrmJsAp42AvojGMbLIfgDVgO0fxR9nJhFV0HgAJfIa','guru','aktif'),(3,'Ayu Safitri, S.Pd.','ayu.safitri@sma-contoh.example.com','$2y$10$GfN4/pzgODcMSfEVXllYj3UgqAeC/AW6d3L19wlZbpXPxqEO/He1S','guru','aktif'),(4,'Wulan Handayani, S.Pd.','wulan.handayani@sma-contoh.example.com','$2y$10$FIuidjD4VSg3.fsondClZrV.ouI6hXd.JfJQxDwAkkbIRvn9RiQD0','guru','aktif'),(5,'Tiara Safitri, S.Pd.','tiara.safitri@sma-contoh.example.com','$2y$10$PAbIBDPsLu3EAd8f.4GJG6eHfcYb49uH7iDXHQoekP/7F8gKZ8ji5','guru','aktif'),(6,'Satria Prasetyo, S.Pd.','satria.prasetyo@sma-contoh.example.com','$2y$10$55NXlI6Aj4H3gvYYHJQfsOhMsb98wBS.83xkQzqumNo.npwNX/jet','guru','aktif'),(7,'Naufal Hidayat, S.Pd.','naufal.hidayat@sma-contoh.example.com','$2y$10$GwvHs0hEhLEiRdg1mWt0BxYIEy3Pi8EOT6zpikefxck7wNTSHY9a3','guru','aktif'),(8,'Dimas Cahyono','dimas.cahyono@sma-contoh.example.com','$2y$10$o30PWdJUpJmctfXAyvyYugpF9hsOZJgdvx31lAOC068.Hw53dLaRR','wali','aktif'),(9,'Agus Nugroho','agus.nugroho@sma-contoh.example.com','$2y$10$L4ID.ObCkOe1MKHkWvfa./k4hmd6cdBylFAW9zIeb0tb9CpzswX.j','wali','aktif'),(10,'Rani Anggraini','rani.anggraini@sma-contoh.example.com','$2y$10$GY9XlWb5afjL9Va8zFQwEZBQzEFVw3mMIToWV5Cluto2TL.IhIqzN','wali','aktif'),(11,'Dimas Maulana','dimas.maulana@sma-contoh.example.com','$2y$10$Yurl1JE6Xt3Wns6BydxDuC5GFeWGpsgoDfmhk.GBbL65ve19O9V/k','wali','aktif'),(12,'Tiara Wulandari','tiara.wulandari@sma-contoh.example.com','$2y$10$Rcnm4sIXwSdyGC7nS0LHfIYKz93UbPz4cNjjhgtefX2dVdcRiWnGw','wali','aktif'),(13,'Rani Utami','rani.utami@sma-contoh.example.com','$2y$10$edbK5CL.6b3tDjbNEWWHtU3f.LqZCtpQDYeCY/nytVlHYC97GyKwR','wali','aktif'),(14,'Maya Anggraini','maya.anggraini@sma-contoh.example.com','$2y$10$JSwgyilzElrzzAsXwxY.1S0MJxs4SO/EQwJtTQqiSTGLv8XkOD7mE','wali','aktif'),(15,'Satria Aditya','satria.aditya@sma-contoh.example.com','$2y$10$vJSaxX6VZDxSvrNRdWDCnNv4lzld0vt32UA.85c34U6xLGOr1sJ2D','wali','aktif'),(16,'Gita Utami','gita.utami@sma-contoh.example.com','$2y$10$DOImIEuPBGMWO8iTaGqeSnh4Qe7YfcmtCXVxShnuTfMEs3Lewtfut','wali','aktif'),(17,'Wulan Safitri','wulan.safitri@sma-contoh.example.com','$2y$10$QsoI2bUEjelm.CaRj1zsEO8bDAE.rkLraykPYs6SP/dR3KGQgxf/F','wali','aktif'),(18,'Naufal Aditya','naufal.aditya@sma-contoh.example.com','$2y$10$q29dT.DFBxVcSFL/XQyXzUlGkE7.u15I3UaLfbCNofEg1fjZI/Tfc','wali','aktif'),(19,'Yoga Hidayat','yoga.hidayat@sma-contoh.example.com','$2y$10$XSnWvocu66.B1blZwHTQCBMLSqQBBDPDGDGsXGvLdYYMCCJi7KOKY','wali','aktif'),(20,'Sari Anggraini','sari.anggraini@sma-contoh.example.com','$2y$10$jmp0fAqeiEtn6iByB1Kq6EZJiT1.XiE.q8K8V9qfSiZb9TMI8LnrK','wali','aktif');
/*!40000 ALTER TABLE `pengguna` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `respon_kotak_saran`
--

DROP TABLE IF EXISTS `respon_kotak_saran`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `respon_kotak_saran` (
  `id_respon` char(36) NOT NULL,
  `id_kotak_saran` int(11) NOT NULL,
  `skala_likert` tinyint(4) NOT NULL,
  `komentar` varchar(500) DEFAULT NULL,
  `disembunyikan` tinyint(1) NOT NULL DEFAULT 0,
  `tanggal` date NOT NULL DEFAULT curdate(),
  PRIMARY KEY (`id_respon`),
  KEY `idx_respon_sesi_tanggal` (`id_kotak_saran`,`tanggal`),
  CONSTRAINT `fk_respon_kotak` FOREIGN KEY (`id_kotak_saran`) REFERENCES `kotak_saran` (`id_kotak_saran`),
  CONSTRAINT `ck_respon_likert` CHECK (`skala_likert` between 1 and 5)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `respon_kotak_saran`
--

LOCK TABLES `respon_kotak_saran` WRITE;
/*!40000 ALTER TABLE `respon_kotak_saran` DISABLE KEYS */;
INSERT INTO `respon_kotak_saran` VALUES ('1',1,5,'Guru sabar menjawab pertanyaan kami, tolong dipertahankan.',0,'2026-11-06'),('10',4,4,'Latihan di kelas membantu, akan lebih baik jika ada rangkuman di akhir pelajaran.',0,'2026-11-02'),('11',7,3,'Tugas kadang terlalu banyak dalam satu minggu.',0,'2026-11-04'),('12',7,5,'Guru sabar menjawab pertanyaan kami, tolong dipertahankan.',0,'2026-11-02'),('13',7,4,'Secara umum cara mengajarnya baik, hanya kadang kecepatannya agak cepat.',0,'2026-11-04'),('14',7,4,'Penjelasan sudah jelas, semoga contoh soalnya ditambah lagi.',0,'2026-11-05'),('15',7,4,'Secara umum cara mengajarnya baik, hanya kadang kecepatannya agak cepat.',0,'2026-11-04'),('16',10,3,'Contoh soal masih kurang bervariasi.',0,'2026-11-06'),('17',10,4,'Latihan di kelas membantu, akan lebih baik jika ada rangkuman di akhir pelajaran.',0,'2026-11-02'),('18',10,3,'Tugas kadang terlalu banyak dalam satu minggu.',0,'2026-11-05'),('19',10,2,'Penjelasan sering terlalu cepat sehingga sulit untuk diikuti.',0,'2026-11-05'),('2',1,4,'Secara umum cara mengajarnya baik, hanya kadang kecepatannya agak cepat.',0,'2026-11-04'),('20',10,5,'Suasana kelas menyenangkan dan contoh yang diberikan sangat membantu.',0,'2026-11-04'),('3',1,4,'Penjelasan sudah jelas, semoga contoh soalnya ditambah lagi.',0,'2026-11-04'),('4',1,5,'Suasana kelas menyenangkan dan contoh yang diberikan sangat membantu.',0,'2026-11-06'),('5',1,5,'Guru sabar menjawab pertanyaan kami, tolong dipertahankan.',0,'2026-11-06'),('6',4,5,'Guru sabar menjawab pertanyaan kami, tolong dipertahankan.',0,'2026-11-03'),('7',4,3,'Contoh soal masih kurang bervariasi.',0,'2026-11-02'),('8',4,4,'Secara umum cara mengajarnya baik, hanya kadang kecepatannya agak cepat.',0,'2026-11-05'),('9',4,4,'Penjelasan sudah jelas, semoga contoh soalnya ditambah lagi.',0,'2026-11-03');
/*!40000 ALTER TABLE `respon_kotak_saran` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `siswa`
--

DROP TABLE IF EXISTS `siswa`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `siswa` (
  `id_siswa` int(11) NOT NULL AUTO_INCREMENT,
  `id_kelas` int(11) NOT NULL,
  `kode_siswa` varchar(10) NOT NULL,
  `nama_lengkap` varchar(100) NOT NULL,
  `status` enum('aktif','lulus','pindah') NOT NULL DEFAULT 'aktif',
  PRIMARY KEY (`id_siswa`),
  UNIQUE KEY `kode_siswa` (`kode_siswa`),
  KEY `fk_siswa_kelas` (`id_kelas`),
  CONSTRAINT `fk_siswa_kelas` FOREIGN KEY (`id_kelas`) REFERENCES `kelas` (`id_kelas`)
) ENGINE=InnoDB AUTO_INCREMENT=203 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `siswa`
--

LOCK TABLES `siswa` WRITE;
/*!40000 ALTER TABLE `siswa` DISABLE KEYS */;
INSERT INTO `siswa` VALUES (1,1,'SIS0001','Sari Wulandari','aktif'),(2,1,'SIS0002','Ayu Rahmawati','aktif'),(3,1,'SIS0003','Adi Setiawan','aktif'),(4,1,'SIS0004','Sari Marlina','aktif'),(5,1,'SIS0005','Agus Setiawan','aktif'),(6,2,'SIS0006','Kartika Maharani','aktif'),(7,2,'SIS0007','Rizki Aditya','aktif'),(8,2,'SIS0008','Sari Handayani','aktif'),(9,2,'SIS0009','Wahyu Nugroho','aktif'),(10,2,'SIS0010','Bagas Maulana','aktif'),(11,3,'SIS0011','Eko Prasetyo','aktif'),(12,3,'SIS0012','Kartika Lestari','aktif'),(13,3,'SIS0013','Fajar Budiman','aktif'),(14,3,'SIS0014','Agus Maulana','aktif'),(15,3,'SIS0015','Eko Nugroho','aktif'),(16,4,'SIS0016','Putri Marlina','aktif'),(17,4,'SIS0017','Joko Wibowo','aktif'),(18,4,'SIS0018','Adi Wibowo','aktif'),(19,4,'SIS0019','Yoga Budiman','aktif'),(20,4,'SIS0020','Adi Cahyono','aktif'),(101,101,'SIS0101','Joko Armadilo','aktif'),(202,201,'SIS0202','Budi Santoso','aktif');
/*!40000 ALTER TABLE `siswa` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `soal_cek_paham`
--

DROP TABLE IF EXISTS `soal_cek_paham`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `soal_cek_paham` (
  `id_soal_cek_paham` int(11) NOT NULL AUTO_INCREMENT,
  `id_cek_paham` int(11) NOT NULL,
  `nomor_soal` smallint(5) unsigned NOT NULL,
  `teks_soal` varchar(500) NOT NULL,
  `pilihan_a` varchar(255) NOT NULL,
  `pilihan_b` varchar(255) NOT NULL,
  `pilihan_c` varchar(255) NOT NULL,
  `pilihan_d` varchar(255) NOT NULL,
  `kunci_jawaban` char(1) NOT NULL,
  PRIMARY KEY (`id_soal_cek_paham`),
  UNIQUE KEY `uq_sesi_nomor_soal` (`id_cek_paham`,`nomor_soal`),
  UNIQUE KEY `uq_soal_sesi` (`id_soal_cek_paham`,`id_cek_paham`),
  CONSTRAINT `fk_soal_cek_paham_sesi` FOREIGN KEY (`id_cek_paham`) REFERENCES `cek_paham` (`id_cek_paham`) ON DELETE CASCADE,
  CONSTRAINT `ck_soal_kunci` CHECK (`kunci_jawaban` in ('A','B','C','D'))
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `soal_cek_paham`
--

LOCK TABLES `soal_cek_paham` WRITE;
/*!40000 ALTER TABLE `soal_cek_paham` DISABLE KEYS */;
INSERT INTO `soal_cek_paham` VALUES (1,1,1,'Bentuk sederhana dari 2^3 x 2^4 adalah ...','2^7','2^12','4^7','4^12','A'),(2,1,2,'Nilai dari logaritma basis 2 dari 8 (2log 8) adalah ...','2','3','4','8','B'),(3,2,1,'Bentuk sederhana dari 2^3 x 2^4 adalah ...','2^7','2^12','4^7','4^12','A'),(4,2,2,'Nilai dari logaritma basis 2 dari 8 (2log 8) adalah ...','2','3','4','8','B'),(5,3,1,'Bentuk sederhana dari 2^3 x 2^4 adalah ...','2^7','2^12','4^7','4^12','A'),(6,3,2,'Nilai dari logaritma basis 2 dari 8 (2log 8) adalah ...','2','3','4','8','B'),(7,4,1,'Bentuk sederhana dari 2^3 x 2^4 adalah ...','2^7','2^12','4^7','4^12','A'),(8,4,2,'Nilai dari logaritma basis 2 dari 8 (2log 8) adalah ...','2','3','4','8','B'),(9,5,1,'Bagian teks deskripsi yang berisi pengenalan objek yang dideskripsikan disebut ...','Orientasi','Identifikasi','Resume','Reorientasi','B'),(10,5,2,'Kalimat berikut yang mengandung kata sifat (adjektiva) adalah ...','Ia membaca buku di perpustakaan.','Ayah pergi ke kantor pagi-pagi.','Mereka sedang bermain bola.','Pantai itu berpasir putih dan bersih.','D'),(11,6,1,'Bagian teks deskripsi yang berisi pengenalan objek yang dideskripsikan disebut ...','Orientasi','Identifikasi','Resume','Reorientasi','B'),(12,6,2,'Kalimat berikut yang mengandung kata sifat (adjektiva) adalah ...','Ia membaca buku di perpustakaan.','Ayah pergi ke kantor pagi-pagi.','Mereka sedang bermain bola.','Pantai itu berpasir putih dan bersih.','D'),(13,7,1,'Bagian teks deskripsi yang berisi pengenalan objek yang dideskripsikan disebut ...','Orientasi','Identifikasi','Resume','Reorientasi','B'),(14,7,2,'Kalimat berikut yang mengandung kata sifat (adjektiva) adalah ...','Ia membaca buku di perpustakaan.','Ayah pergi ke kantor pagi-pagi.','Mereka sedang bermain bola.','Pantai itu berpasir putih dan bersih.','D'),(15,8,1,'Bagian teks deskripsi yang berisi pengenalan objek yang dideskripsikan disebut ...','Orientasi','Identifikasi','Resume','Reorientasi','B'),(16,8,2,'Kalimat berikut yang mengandung kata sifat (adjektiva) adalah ...','Ia membaca buku di perpustakaan.','Ayah pergi ke kantor pagi-pagi.','Mereka sedang bermain bola.','Pantai itu berpasir putih dan bersih.','D'),(17,9,1,'Which part of a descriptive text tells what or who is being described?','Identification','Description','Complication','Resolution','A'),(18,9,2,'Which sentence is commonly used in a descriptive text?','The cat will sleep soon.','The cat slept all day.','The cat has soft white fur.','The cat was sleeping.','C'),(19,10,1,'Which part of a descriptive text tells what or who is being described?','Identification','Description','Complication','Resolution','A'),(20,10,2,'Which sentence is commonly used in a descriptive text?','The cat will sleep soon.','The cat slept all day.','The cat has soft white fur.','The cat was sleeping.','C'),(21,11,1,'Which part of a descriptive text tells what or who is being described?','Identification','Description','Complication','Resolution','A'),(22,11,2,'Which sentence is commonly used in a descriptive text?','The cat will sleep soon.','The cat slept all day.','The cat has soft white fur.','The cat was sleeping.','C'),(23,12,1,'Which part of a descriptive text tells what or who is being described?','Identification','Description','Complication','Resolution','A'),(24,12,2,'Which sentence is commonly used in a descriptive text?','The cat will sleep soon.','The cat slept all day.','The cat has soft white fur.','The cat was sleeping.','C'),(25,13,1,'Akar-akar persamaan x^2 - 5x + 6 = 0 adalah ...','x = -2 dan x = -3','x = 1 dan x = 6','x = -1 dan x = -6','x = 2 dan x = 3','D'),(26,13,2,'Sumbu simetri grafik fungsi f(x) = x^2 - 6x + 5 adalah ...','x = -3','x = -6','x = 6','x = 3','D'),(27,14,1,'Akar-akar persamaan x^2 - 5x + 6 = 0 adalah ...','x = -2 dan x = -3','x = 1 dan x = 6','x = -1 dan x = -6','x = 2 dan x = 3','D'),(28,14,2,'Sumbu simetri grafik fungsi f(x) = x^2 - 6x + 5 adalah ...','x = -3','x = -6','x = 6','x = 3','D'),(29,15,1,'Akar-akar persamaan x^2 - 5x + 6 = 0 adalah ...','x = -2 dan x = -3','x = 1 dan x = 6','x = -1 dan x = -6','x = 2 dan x = 3','D'),(30,15,2,'Sumbu simetri grafik fungsi f(x) = x^2 - 6x + 5 adalah ...','x = -3','x = -6','x = 6','x = 3','D'),(31,16,1,'Akar-akar persamaan x^2 - 5x + 6 = 0 adalah ...','x = -2 dan x = -3','x = 1 dan x = 6','x = -1 dan x = -6','x = 2 dan x = 3','D'),(32,16,2,'Sumbu simetri grafik fungsi f(x) = x^2 - 6x + 5 adalah ...','x = -3','x = -6','x = 6','x = 3','D'),(33,17,1,'Bagian teks prosedur yang memuat urutan tindakan yang harus dilakukan disebut ...','Tujuan','Alat dan bahan','Langkah-langkah','Penutup','C'),(34,17,2,'Kata yang lazim dipakai untuk menunjukkan urutan langkah pada teks prosedur adalah ...','pertama, kemudian, terakhir','namun, sebaliknya, meskipun','karena, sebab, akibatnya','misalnya, yaitu, contohnya','A'),(35,18,1,'Bagian teks prosedur yang memuat urutan tindakan yang harus dilakukan disebut ...','Tujuan','Alat dan bahan','Langkah-langkah','Penutup','C'),(36,18,2,'Kata yang lazim dipakai untuk menunjukkan urutan langkah pada teks prosedur adalah ...','pertama, kemudian, terakhir','namun, sebaliknya, meskipun','karena, sebab, akibatnya','misalnya, yaitu, contohnya','A'),(37,19,1,'Bagian teks prosedur yang memuat urutan tindakan yang harus dilakukan disebut ...','Tujuan','Alat dan bahan','Langkah-langkah','Penutup','C'),(38,19,2,'Kata yang lazim dipakai untuk menunjukkan urutan langkah pada teks prosedur adalah ...','pertama, kemudian, terakhir','namun, sebaliknya, meskipun','karena, sebab, akibatnya','misalnya, yaitu, contohnya','A'),(39,20,1,'Bagian teks prosedur yang memuat urutan tindakan yang harus dilakukan disebut ...','Tujuan','Alat dan bahan','Langkah-langkah','Penutup','C'),(40,20,2,'Kata yang lazim dipakai untuk menunjukkan urutan langkah pada teks prosedur adalah ...','pertama, kemudian, terakhir','namun, sebaliknya, meskipun','karena, sebab, akibatnya','misalnya, yaitu, contohnya','A');
/*!40000 ALTER TABLE `soal_cek_paham` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `v_perkembangan_siswa`
--

DROP TABLE IF EXISTS `v_perkembangan_siswa`;
