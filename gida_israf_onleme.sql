CREATE DATABASE  IF NOT EXISTS `gida_israf_onleme` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_turkish_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `gida_israf_onleme`;
-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: gida_israf_onleme
-- ------------------------------------------------------
-- Server version	8.0.46

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `isletmeler`
--

DROP TABLE IF EXISTS `isletmeler`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `isletmeler` (
  `isletme_id` int NOT NULL AUTO_INCREMENT,
  `isletme_adi` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_turkish_ci NOT NULL,
  `isletme_turu` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_turkish_ci NOT NULL,
  `ilce` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_turkish_ci NOT NULL,
  PRIMARY KEY (`isletme_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `isletmeler`
--

LOCK TABLES `isletmeler` WRITE;
/*!40000 ALTER TABLE `isletmeler` DISABLE KEYS */;
INSERT INTO `isletmeler` VALUES (1,'Kadikoy Semt Marketi','Market','Kadikoy'),(2,'Uskudar Ogrenci Yemekhanesi','Yemekhane','Uskudar'),(3,'Besiktas Artisanal Firin','Firin_Pastane','Besiktas'),(4,'Sisli Taze Mutfak Restoran','Restoran','Sisli'),(5,'Atasehir Mahalle Marketi','Market','Atasehir'),(6,'Bakirkoy Sahil Pastanesi','Firin_Pastane','Bakirkoy'),(7,'Umraniye Kurumsal Yemekhane','Yemekhane','Umraniye'),(8,'Moda Gastronomi Bistro','Restoran','Kadikoy'),(9,'Maltepe Merkez Market','Market','Maltepe'),(10,'Fatih Tarihi Lokanta','Restoran','Fatih');
/*!40000 ALTER TABLE `isletmeler` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `kategoriler`
--

DROP TABLE IF EXISTS `kategoriler`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `kategoriler` (
  `kategori_id` int NOT NULL AUTO_INCREMENT,
  `kategori_adi` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_turkish_ci NOT NULL,
  `kritik_gun` int NOT NULL,
  PRIMARY KEY (`kategori_id`),
  UNIQUE KEY `kategori_adi` (`kategori_adi`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kategoriler`
--

LOCK TABLES `kategoriler` WRITE;
/*!40000 ALTER TABLE `kategoriler` DISABLE KEYS */;
INSERT INTO `kategoriler` VALUES (1,'Sut ve Sut Urunleri',2),(2,'Unlu Mamuller',1),(3,'Sebze ve Meyve',2),(4,'Hazir Yemek ve Porsiyon',1),(5,'Et ve Tavuk Urunleri',2),(6,'Kahvaltilik ve Sarkuteri',3),(7,'Tatli ve Pastane Urunleri',2),(8,'Taze Icecek ve Sular',3),(9,'Bakliyat ve Kuru Gida',5),(10,'Sos ve Mezeler',2);
/*!40000 ALTER TABLE `kategoriler` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `urunler`
--

DROP TABLE IF EXISTS `urunler`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `urunler` (
  `urun_id` int NOT NULL AUTO_INCREMENT,
  `isletme_id` int NOT NULL,
  `kategori_id` int NOT NULL,
  `urun_adi` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_turkish_ci NOT NULL,
  `birim` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_turkish_ci NOT NULL,
  `birim_maliyet` decimal(10,2) NOT NULL,
  PRIMARY KEY (`urun_id`),
  KEY `fk_urun_isletme` (`isletme_id`),
  KEY `fk_urun_kategori` (`kategori_id`),
  CONSTRAINT `fk_urun_isletme` FOREIGN KEY (`isletme_id`) REFERENCES `isletmeler` (`isletme_id`),
  CONSTRAINT `fk_urun_kategori` FOREIGN KEY (`kategori_id`) REFERENCES `kategoriler` (`kategori_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `urunler`
--

LOCK TABLES `urunler` WRITE;
/*!40000 ALTER TABLE `urunler` DISABLE KEYS */;
INSERT INTO `urunler` VALUES (1,1,1,'Tam Yagli Sut 1L','Lt',28.50),(2,2,2,'Tereyagli Pogaca','Adet',12.00),(3,3,2,'Eksi Mayali Koy Ekmegi','Adet',35.00),(4,4,3,'Akdeniz Yesillik Kasasi','Kg',42.00),(5,5,6,'Ezine Beyaz Peynir 500g','Paket',95.00),(6,6,7,'Cilekli Magnolia Kuplu','Adet',68.00),(7,7,4,'Sebzeli Tavuk Sote Porsiyon','Adet',55.00),(8,8,10,'Ev Yapimi Humus Kasesi','Adet',48.00),(9,9,5,'Taze Tavuk Bonfile 1Kg','Kg',135.00),(10,10,8,'Sikma Portakal Suyu 1L','Lt',52.00);
/*!40000 ALTER TABLE `urunler` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `parti_stoklari`
--

DROP TABLE IF EXISTS `parti_stoklari`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `parti_stoklari` (
  `parti_id` int NOT NULL AUTO_INCREMENT,
  `urun_id` int NOT NULL,
  `parti_kodu` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_turkish_ci NOT NULL,
  `skt_tarihi` date NOT NULL,
  `miktar` decimal(10,2) NOT NULL,
  `durum` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_turkish_ci NOT NULL,
  PRIMARY KEY (`parti_id`),
  KEY `fk_parti_urun` (`urun_id`),
  CONSTRAINT `fk_parti_urun` FOREIGN KEY (`urun_id`) REFERENCES `urunler` (`urun_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `parti_stoklari`
--

LOCK TABLES `parti_stoklari` WRITE;
/*!40000 ALTER TABLE `parti_stoklari` DISABLE KEYS */;
INSERT INTO `parti_stoklari` VALUES (1,1,'PRT-2026-01','2026-12-15',24.00,'Indirimde'),(2,2,'PRT-2026-02','2026-12-14',40.00,'Bagis_Aksiyonu'),(3,3,'PRT-2026-03','2026-12-14',18.00,'Zayi'),(4,4,'PRT-2026-04','2026-12-15',14.00,'Indirimde'),(5,5,'PRT-2026-05','2026-12-16',16.00,'Aktif'),(6,6,'PRT-2026-06','2026-12-14',11.00,'Indirimde'),(7,7,'PRT-2026-07','2026-12-14',22.00,'Bagis_Aksiyonu'),(8,8,'PRT-2026-08','2026-12-15',19.00,'Indirimde'),(9,9,'PRT-2026-09','2026-12-14',9.00,'Zayi'),(10,10,'PRT-2026-10','2026-12-15',15.00,'Indirimde');
/*!40000 ALTER TABLE `parti_stoklari` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `aksiyon_kayitlari`
--

DROP TABLE IF EXISTS `aksiyon_kayitlari`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `aksiyon_kayitlari` (
  `aksiyon_id` int NOT NULL AUTO_INCREMENT,
  `parti_id` int NOT NULL,
  `aksiyon_turu` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_turkish_ci NOT NULL,
  `miktar` decimal(10,2) NOT NULL,
  `indirim_orani` decimal(5,2) NOT NULL,
  `aciklama` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_turkish_ci NOT NULL,
  PRIMARY KEY (`aksiyon_id`),
  KEY `fk_aksiyon_parti` (`parti_id`),
  CONSTRAINT `fk_aksiyon_parti` FOREIGN KEY (`parti_id`) REFERENCES `parti_stoklari` (`parti_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `aksiyon_kayitlari`
--

LOCK TABLES `aksiyon_kayitlari` WRITE;
/*!40000 ALTER TABLE `aksiyon_kayitlari` DISABLE KEYS */;
INSERT INTO `aksiyon_kayitlari` VALUES (1,1,'Erken_Indirim_Satis',12.00,30.00,'SKT yaklastigi icin %30 indirim uygulandi'),(2,2,'Kurumsal_Bagis',30.00,0.00,'Artan pogacalar yerel asevine bagislandi'),(3,3,'Zayi_Israf',8.00,0.00,'Raf omru doldugu icin zayi kaydi acildi'),(4,4,'Ileri_Donusum',7.00,0.00,'Mutfak hazirliginda sos ve garnitur yapildi'),(5,5,'Erken_Indirim_Satis',6.00,20.00,'Hafta sonu kampanyasi ile %20 indirim yapildi'),(6,6,'Erken_Indirim_Satis',8.00,35.00,'Aksam kapanis oncesi %35 indirimle satildi'),(7,7,'Kurumsal_Bagis',18.00,0.00,'Fazla yemek porsiyonlari gida bankasina verildi'),(8,8,'Ileri_Donusum',10.00,0.00,'Meze tabaklarinda degerlendirildi'),(9,9,'Zayi_Israf',4.00,0.00,'Soguk zincir kontrolunde standart disi bulundu'),(10,10,'Erken_Indirim_Satis',9.00,25.00,'SKT 2 gun kaldigi icin %25 indirim uygulandi');
/*!40000 ALTER TABLE `aksiyon_kayitlari` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-13 23:22:03
