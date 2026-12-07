-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: proyek_kelompok12
-- ------------------------------------------------------
-- Server version	10.4.32-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `barang`
--

DROP TABLE IF EXISTS `barang`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `barang` (
  `id_barang` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `id_kategori` int(10) unsigned NOT NULL,
  `kode_barang` varchar(20) NOT NULL,
  `nama_barang` varchar(100) NOT NULL,
  `satuan` varchar(20) NOT NULL,
  `harga_saat_ini` decimal(12,2) NOT NULL,
  `stok` int(10) unsigned NOT NULL DEFAULT 0,
  `status_barang` enum('tersedia','habis','nonaktif') NOT NULL DEFAULT 'tersedia',
  PRIMARY KEY (`id_barang`),
  UNIQUE KEY `uk_barang_kode` (`kode_barang`),
  KEY `idx_barang_kategori` (`id_kategori`),
  CONSTRAINT `fk_barang_kategori` FOREIGN KEY (`id_kategori`) REFERENCES `kategori_barang` (`id_kategori`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `barang`
--

LOCK TABLES `barang` WRITE;
/*!40000 ALTER TABLE `barang` DISABLE KEYS */;
INSERT INTO `barang` VALUES (1,1,'brg001','keripik kentang 68g','bungkus',15000.00,50,'tersedia'),(2,1,'brg002','biskuit kelapa 300g','kaleng',18500.00,30,'tersedia'),(3,2,'brg003','air mineral 600ml','botol',4000.00,120,'tersedia'),(4,2,'brg004','teh manis kemasan 350ml','botol',5000.00,80,'tersedia'),(5,3,'brg005','beras premium 5kg','karung',72000.00,25,'tersedia'),(6,3,'brg006','gula pasir 1kg','bungkus',16000.00,40,'tersedia'),(7,3,'brg007','minyak goreng 2l','pouch',38000.00,35,'tersedia'),(8,4,'brg008','kecap manis 520ml','botol',22000.00,45,'tersedia'),(9,5,'brg009','sabun mandi 85g','batang',4500.00,100,'tersedia'),(10,6,'brg010','deterjen bubuk 800g','bungkus',24000.00,0,'habis');
/*!40000 ALTER TABLE `barang` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `detail_pesanan`
--

DROP TABLE IF EXISTS `detail_pesanan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `detail_pesanan` (
  `id_detail` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `id_pesanan` int(10) unsigned NOT NULL,
  `id_barang` int(10) unsigned NOT NULL,
  `jumlah` int(10) unsigned NOT NULL,
  `harga_satuan` decimal(12,2) NOT NULL,
  `subtotal` decimal(12,2) NOT NULL,
  PRIMARY KEY (`id_detail`),
  UNIQUE KEY `uk_detail_pesanan_barang` (`id_pesanan`,`id_barang`),
  KEY `idx_detail_pesanan` (`id_pesanan`),
  KEY `idx_detail_barang` (`id_barang`),
  CONSTRAINT `fk_detail_barang` FOREIGN KEY (`id_barang`) REFERENCES `barang` (`id_barang`) ON UPDATE CASCADE,
  CONSTRAINT `fk_detail_pesanan` FOREIGN KEY (`id_pesanan`) REFERENCES `pesanan` (`id_pesanan`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `chk_detail_subtotal` CHECK (`subtotal` = `jumlah` * `harga_satuan`),
  CONSTRAINT `chk_detail_harga_satuan` CHECK (`harga_satuan` > 0)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detail_pesanan`
--

LOCK TABLES `detail_pesanan` WRITE;
/*!40000 ALTER TABLE `detail_pesanan` DISABLE KEYS */;
INSERT INTO `detail_pesanan` VALUES (1,1,1,2,12000.00,24000.00),(2,1,3,3,3500.00,10500.00),(3,2,2,1,17500.00,17500.00),(4,2,6,2,15000.00,30000.00),(5,3,5,1,68000.00,68000.00),(6,3,7,1,35000.00,35000.00),(7,4,1,1,12000.00,12000.00),(8,4,9,4,4000.00,16000.00),(9,5,2,2,18500.00,37000.00),(10,5,6,1,16000.00,16000.00),(11,6,7,1,38000.00,38000.00),(12,6,8,2,22000.00,44000.00),(13,7,5,2,72000.00,144000.00),(14,8,9,3,4500.00,13500.00),(15,8,4,2,5000.00,10000.00),(16,9,8,1,22000.00,22000.00),(17,10,3,5,4000.00,20000.00);
/*!40000 ALTER TABLE `detail_pesanan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `kategori_barang`
--

DROP TABLE IF EXISTS `kategori_barang`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `kategori_barang` (
  `id_kategori` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `nama_kategori` varchar(50) NOT NULL,
  `deskripsi` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id_kategori`),
  UNIQUE KEY `uk_kategori_nama` (`nama_kategori`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kategori_barang`
--

LOCK TABLES `kategori_barang` WRITE;
/*!40000 ALTER TABLE `kategori_barang` DISABLE KEYS */;
INSERT INTO `kategori_barang` VALUES (1,'makanan_ringan','keripik, biskuit, dan camilan'),(2,'minuman','air mineral, teh, kopi, dan susu'),(3,'sembako','beras, gula, tepung, dan minyak'),(4,'bumbu_dapur','garam, kecap, saus, dan penyedap'),(5,'perawatan_diri','sabun, sampo, dan pasta gigi'),(6,'pembersih_rumah','deterjen dan pembersih lantai'),(7,'produk_bayi','popok dan susu bayi'),(8,'rokok','rokok dan korek api'),(9,'alat_tulis','buku, pulpen, dan pensil'),(10,'kebutuhan_lain','baterai, lilin, dan barang serba guna');
/*!40000 ALTER TABLE `kategori_barang` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pelanggan`
--

DROP TABLE IF EXISTS `pelanggan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `pelanggan` (
  `id_pelanggan` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `nama_pelanggan` varchar(100) NOT NULL,
  `no_telepon` varchar(20) NOT NULL,
  `alamat` varchar(255) DEFAULT NULL,
  `tanggal_daftar` date NOT NULL,
  `status_pelanggan` enum('aktif','nonaktif') NOT NULL DEFAULT 'aktif',
  PRIMARY KEY (`id_pelanggan`),
  UNIQUE KEY `uk_pelanggan_telepon` (`no_telepon`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pelanggan`
--

LOCK TABLES `pelanggan` WRITE;
/*!40000 ALTER TABLE `pelanggan` DISABLE KEYS */;
INSERT INTO `pelanggan` VALUES (1,'budi santoso','081234560001','jalan melati 1','2025-01-05','aktif'),(2,'siti aminah','081234560002','jalan melati 3','2025-01-07','aktif'),(3,'agus firmansyah','081234560003','jalan kenanga 5','2025-01-10','aktif'),(4,'dewi anggraini','081234560004','jalan kenanga 7','2025-01-12','aktif'),(5,'hendra gunawan','081234560005','jalan mawar 2','2025-02-01','aktif'),(6,'lisa permata','081234560006','jalan mawar 4','2025-02-05','aktif'),(7,'yusuf hidayat','081234560007','jalan anggrek 6','2025-02-10','aktif'),(8,'nina kartini','081234560008','jalan anggrek 8','2025-03-01','aktif'),(9,'tono wirawan','081234560009','jalan dahlia 9','2025-03-05','nonaktif'),(10,'rina wulandari','081234560010','jalan dahlia 11','2025-03-10','aktif');
/*!40000 ALTER TABLE `pelanggan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pembayaran`
--

DROP TABLE IF EXISTS `pembayaran`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `pembayaran` (
  `id_pembayaran` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `id_pesanan` int(10) unsigned NOT NULL,
  `tanggal_bayar` datetime NOT NULL,
  `jumlah_bayar` decimal(12,2) NOT NULL,
  `metode_pembayaran` enum('tunai','transfer','qris') NOT NULL,
  `status_pembayaran` enum('berhasil','pending','gagal') NOT NULL DEFAULT 'berhasil',
  `catatan` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id_pembayaran`),
  KEY `idx_pembayaran_pesanan` (`id_pesanan`),
  KEY `idx_pembayaran_tanggal` (`tanggal_bayar`),
  CONSTRAINT `fk_pembayaran_pesanan` FOREIGN KEY (`id_pesanan`) REFERENCES `pesanan` (`id_pesanan`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pembayaran`
--

LOCK TABLES `pembayaran` WRITE;
/*!40000 ALTER TABLE `pembayaran` DISABLE KEYS */;
INSERT INTO `pembayaran` VALUES (1,1,'2025-10-20 10:00:00',20000.00,'tunai','berhasil','pembayaran pertama'),(2,1,'2025-10-21 09:00:00',14500.00,'tunai','berhasil','pelunasan'),(3,2,'2025-12-20 11:00:00',47500.00,'transfer','berhasil','lunas'),(4,3,'2026-01-08 09:30:00',50000.00,'transfer','berhasil','uang muka'),(5,3,'2026-01-20 14:00:00',53000.00,'transfer','berhasil','pelunasan'),(6,4,'2026-01-05 11:30:00',28000.00,'tunai','berhasil','lunas'),(7,5,'2026-02-05 09:00:00',30000.00,'qris','berhasil','cicilan pertama'),(8,5,'2026-02-10 10:15:00',23000.00,'qris','berhasil','pelunasan'),(9,6,'2026-02-20 12:00:00',40000.00,'transfer','berhasil','cicilan pertama'),(10,6,'2026-02-25 13:00:00',42000.00,'transfer','berhasil','pelunasan'),(11,7,'2026-03-10 10:00:00',72000.00,'tunai','berhasil','cicilan pertama'),(12,7,'2026-03-15 09:00:00',72000.00,'transfer','berhasil','pelunasan'),(13,8,'2026-04-02 09:00:00',23500.00,'tunai','berhasil','lunas'),(14,9,'2026-04-15 10:00:00',10000.00,'qris','berhasil','cicilan pertama'),(15,9,'2026-04-16 10:00:00',12000.00,'qris','gagal','saldo tidak cukup'),(16,9,'2026-04-17 10:00:00',12000.00,'transfer','pending','menunggu konfirmasi');
/*!40000 ALTER TABLE `pembayaran` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pesanan`
--

DROP TABLE IF EXISTS `pesanan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `pesanan` (
  `id_pesanan` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `id_pelanggan` int(10) unsigned NOT NULL,
  `tanggal_pesanan` datetime NOT NULL,
  `status_pesanan` enum('baru','diproses','selesai','dibatalkan') NOT NULL DEFAULT 'baru',
  `total_tagihan` decimal(12,2) NOT NULL DEFAULT 0.00,
  `catatan` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id_pesanan`),
  KEY `idx_pesanan_pelanggan` (`id_pelanggan`),
  KEY `idx_pesanan_tanggal` (`tanggal_pesanan`),
  CONSTRAINT `fk_pesanan_pelanggan` FOREIGN KEY (`id_pelanggan`) REFERENCES `pelanggan` (`id_pelanggan`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pesanan`
--

LOCK TABLES `pesanan` WRITE;
/*!40000 ALTER TABLE `pesanan` DISABLE KEYS */;
INSERT INTO `pesanan` VALUES (1,1,'2025-10-20 09:10:00','selesai',34500.00,'pesanan sebelum harga naik'),(2,2,'2025-12-20 10:30:00','selesai',47500.00,NULL),(3,3,'2026-01-08 08:45:00','selesai',103000.00,'belanja bulanan'),(4,4,'2026-01-05 11:00:00','selesai',28000.00,'harga masih harga lama'),(5,5,'2026-02-05 09:20:00','selesai',53000.00,NULL),(6,6,'2026-02-20 10:00:00','diproses',82000.00,'dibayar dua kali'),(7,7,'2026-03-10 13:15:00','diproses',144000.00,'pesanan besar'),(8,8,'2026-04-02 08:30:00','diproses',23500.00,NULL),(9,9,'2026-04-15 15:00:00','baru',22000.00,'pembayaran bertahap'),(10,10,'2026-05-01 09:45:00','dibatalkan',20000.00,'dibatalkan pelanggan');
/*!40000 ALTER TABLE `pesanan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `riwayat_harga`
--

DROP TABLE IF EXISTS `riwayat_harga`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `riwayat_harga` (
  `id_riwayat` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `id_barang` int(10) unsigned NOT NULL,
  `harga_lama` decimal(12,2) DEFAULT NULL,
  `harga_baru` decimal(12,2) NOT NULL,
  `tanggal_berubah` datetime NOT NULL,
  `keterangan` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id_riwayat`),
  KEY `idx_riwayat_barang` (`id_barang`),
  CONSTRAINT `fk_riwayat_barang` FOREIGN KEY (`id_barang`) REFERENCES `barang` (`id_barang`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `riwayat_harga`
--

LOCK TABLES `riwayat_harga` WRITE;
/*!40000 ALTER TABLE `riwayat_harga` DISABLE KEYS */;
INSERT INTO `riwayat_harga` VALUES (1,1,12000.00,15000.00,'2026-01-10 08:00:00','kenaikan harga dari pemasok'),(2,2,17500.00,18500.00,'2026-02-01 08:00:00','penyesuaian harga distributor'),(3,3,3500.00,4000.00,'2025-11-15 08:00:00','kenaikan biaya distribusi'),(4,4,4500.00,5000.00,'2025-10-01 08:00:00','harga baru dari produsen'),(5,5,68000.00,72000.00,'2026-03-01 08:00:00','kenaikan harga beras'),(6,6,15000.00,16000.00,'2026-01-20 08:00:00','penyesuaian harga gula'),(7,7,35000.00,38000.00,'2026-02-10 08:00:00','kenaikan harga minyak'),(8,8,20000.00,22000.00,'2025-12-01 08:00:00','harga baru kecap'),(9,9,4000.00,4500.00,'2026-01-06 08:00:00','kenaikan harga sabun'),(10,10,23000.00,24000.00,'2026-02-15 08:00:00','penyesuaian harga deterjen');
/*!40000 ALTER TABLE `riwayat_harga` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-03 22:47:00
