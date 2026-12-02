-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: localhost    Database: shoe_store
-- ------------------------------------------------------
-- Server version	8.0.45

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
-- Table structure for table `cart_items`
--

DROP TABLE IF EXISTS `cart_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cart_items` (
  `id` int NOT NULL AUTO_INCREMENT,
  `cart_id` int NOT NULL,
  `shoe_id` int NOT NULL,
  `selected_size` varchar(20) DEFAULT NULL,
  `quantity` int NOT NULL DEFAULT '1',
  `unit_price_usd` decimal(10,2) NOT NULL,
  `added_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_cart_shoe_size` (`cart_id`,`shoe_id`,`selected_size`),
  KEY `fk_cart_item_shoe` (`shoe_id`),
  CONSTRAINT `fk_cart_item_cart` FOREIGN KEY (`cart_id`) REFERENCES `shopping_carts` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_cart_item_shoe` FOREIGN KEY (`shoe_id`) REFERENCES `shoes` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `chk_cart_qty` CHECK ((`quantity` > 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cart_items`
--

LOCK TABLES `cart_items` WRITE;
/*!40000 ALTER TABLE `cart_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `cart_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `customers`
--

DROP TABLE IF EXISTS `customers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customers` (
  `id` int NOT NULL AUTO_INCREMENT,
  `customer_code` varchar(30) DEFAULT NULL,
  `first_name` varchar(100) NOT NULL,
  `last_name` varchar(100) NOT NULL,
  `id_number` varchar(50) NOT NULL,
  `email` varchar(150) NOT NULL,
  `phone_number` varchar(30) DEFAULT NULL,
  `password_hash` varchar(255) DEFAULT NULL,
  `sex` enum('Male','Female','Other','Prefer not to say') NOT NULL,
  `date_of_birth` date NOT NULL,
  `location` varchar(150) DEFAULT NULL,
  `address_line` varchar(255) DEFAULT NULL,
  `city` varchar(100) DEFAULT NULL,
  `country` varchar(100) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `last_login_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_number` (`id_number`),
  UNIQUE KEY `email` (`email`),
  UNIQUE KEY `customer_code` (`customer_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customers`
--

LOCK TABLES `customers` WRITE;
/*!40000 ALTER TABLE `customers` DISABLE KEYS */;
/*!40000 ALTER TABLE `customers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_items`
--

DROP TABLE IF EXISTS `order_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_items` (
  `id` int NOT NULL AUTO_INCREMENT,
  `order_id` int NOT NULL,
  `shoe_id` int NOT NULL,
  `selected_size` varchar(20) DEFAULT NULL,
  `quantity` int NOT NULL,
  `unit_price_usd` decimal(10,2) NOT NULL,
  `line_total_usd` decimal(10,2) GENERATED ALWAYS AS ((`quantity` * `unit_price_usd`)) STORED,
  PRIMARY KEY (`id`),
  KEY `fk_order_item_order` (`order_id`),
  KEY `fk_order_item_shoe` (`shoe_id`),
  CONSTRAINT `fk_order_item_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_order_item_shoe` FOREIGN KEY (`shoe_id`) REFERENCES `shoes` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_items`
--

LOCK TABLES `order_items` WRITE;
/*!40000 ALTER TABLE `order_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `order_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `id` int NOT NULL AUTO_INCREMENT,
  `order_number` varchar(40) NOT NULL,
  `customer_id` int NOT NULL,
  `cart_id` int DEFAULT NULL,
  `delivery_status` enum('pending','processing','out_for_delivery','delivered','cancelled') NOT NULL DEFAULT 'pending',
  `payment_status` enum('unpaid','paid','refunded') NOT NULL DEFAULT 'unpaid',
  `total_items` int NOT NULL DEFAULT '0',
  `total_amount_usd` decimal(10,2) NOT NULL DEFAULT '0.00',
  `delivery_location` varchar(150) DEFAULT NULL,
  `delivery_city` varchar(100) DEFAULT NULL,
  `delivery_notes` varchar(255) DEFAULT NULL,
  `ordered_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `delivered_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `order_number` (`order_number`),
  KEY `fk_order_customer` (`customer_id`),
  KEY `fk_order_cart` (`cart_id`),
  CONSTRAINT `fk_order_cart` FOREIGN KEY (`cart_id`) REFERENCES `shopping_carts` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_order_customer` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `shoes`
--

DROP TABLE IF EXISTS `shoes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `shoes` (
  `id` int NOT NULL AUTO_INCREMENT,
  `sku` varchar(50) NOT NULL,
  `model_name` varchar(150) NOT NULL,
  `brand` varchar(100) NOT NULL,
  `category` varchar(100) NOT NULL,
  `colorway` varchar(120) NOT NULL,
  `primary_color` varchar(60) NOT NULL,
  `size_range` varchar(50) NOT NULL,
  `available_sizes` varchar(150) NOT NULL,
  `material` varchar(120) NOT NULL,
  `price_usd` decimal(10,2) NOT NULL,
  `stock_quantity` int NOT NULL DEFAULT '0',
  `featured` tinyint(1) NOT NULL DEFAULT '0',
  `image_url` longtext NOT NULL,
  `description` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `sku` (`sku`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `shoes`
--

LOCK TABLES `shoes` WRITE;
/*!40000 ALTER TABLE `shoes` DISABLE KEYS */;
INSERT INTO `shoes` VALUES (1,'SL-001','AeroPulse Cobalt X','SneakyLab','Running','Cobalt / Obsidian','Blue','US 7-12','7,8,9,10,11,12','Engineered Mesh',165.00,2,1,'https://example.com/images/sl-001.jpg','Featherweight carbon-plated road runner tuned for daily tempo sessions.','2026-12-01 12:03:00'),(2,'SL-002','StrideMax Volt Pro','SneakyLab','Running','Volt / Slate','Green','US 7-12','7,8,9,10,11,12','Knit Mesh',150.00,8,1,'https://example.com/images/sl-002.jpg','High-rebound cushioning built for long-distance pavement mileage.','2026-12-01 12:03:00'),(3,'SL-003','CourtKing Retro Low','ApexKicks','Basketball','Summit White / Crimson','White','US 8-13','8,9,10,11,12,13','Full-Grain Leather',140.00,14,1,'https://example.com/images/sl-003.jpg','Low-top court classic with herringbone traction and ankle lockdown.','2026-12-01 12:03:00'),(4,'SL-004','TerraGrip Ridge GTX','TrailForge','Trail Running','Moss / Charcoal','Green','US 7-12','7,8,9,11,12','Ripstop Mesh',175.00,5,0,'https://example.com/images/sl-004.jpg','Aggressive lugs and weather-resistant upper for muddy mountain trails.','2026-12-01 12:03:00'),(5,'SL-005','MetroGlide Slip-On','UrbanStep','Lifestyle','Triple Black','Black','US 6-12','6,7,8,9,10,11,12','Primeknit',110.00,19,0,'https://example.com/images/sl-005.jpg','Everyday slip-on commuter sneaker with soft EVA midsole.','2026-12-01 12:03:00'),(6,'SL-006','HoopsAscent Mid 2','ApexKicks','Basketball','University Gold / Onyx','Yellow','US 8-13','8,9,10,11,12','Synthetic Leather',155.00,6,0,'https://example.com/images/sl-006.jpg','Responsive forefoot zoom unit for quick cuts and vertical lift.','2026-12-01 12:03:00'),(7,'SL-007','FlexLift Metcon 9','IronSole','Training','Iron Grey / Crimson','Grey','US 7-13','7,8,9,10,11,12,13','Ballistic Mesh',135.00,11,0,'https://example.com/images/sl-007.jpg','Wide flat heel for heavy lifts paired with flexible forefoot for sprints.','2026-12-01 12:03:00'),(8,'SL-008','CloudDrift Recovery','AeroFlow','Recovery','Ice Blue / Cloud','Blue','US 6-12','6,7,8,9,10,11,12','Dual-Density Foam',95.00,22,0,'https://example.com/images/sl-008.jpg','Plush post-run recovery shoe designed to relieve tired feet.','2026-12-01 12:03:00'),(9,'SL-009','SkatePro Vulc Gum','GrindHouse','Skateboarding','Jet Black / Gum','Black','US 7-12','7,8,9,10,11','Suede',105.00,9,0,'https://example.com/images/sl-009.jpg','Abrasion-resistant suede upper with sticky vulcanized gum outsole.','2026-12-01 12:03:00'),(10,'SL-010','VelocityTrack Spike','SneakyLab','Track','Solar Flare / White','Orange','US 7-12','7,8,9,10,11,12','Woven Mesh',180.00,4,1,'https://example.com/images/sl-010.jpg','Snug racing last with removable traction pins for sprint events.','2026-12-01 12:03:00'),(11,'SL-011','BreezeWalk Knit','UrbanStep','Walking','Sandstone / Cream','Beige','US 6-11','6,7,8,9,10,11','Breathable Mesh',115.00,16,0,'https://example.com/images/sl-011.jpg','All-day walking silhouette with contoured arch support.','2026-12-01 12:03:00'),(12,'SL-012','SummitHike Mid WP','TrailForge','Hiking','Espresso / Rust','Brown','US 8-13','8,9,10,11,12,13','Nubuck Leather',190.00,7,0,'https://example.com/images/sl-012.jpg','Supportive mid-cut hiking boot built for rocky backroads.','2026-12-01 12:03:00'),(13,'SL-013','AeroPulse Crimson X','SneakyLab','Running','Crimson / Carbon','Red','US 7-12','7,8,9,10,11,12','Engineered Mesh',165.00,3,1,'https://example.com/images/sl-013.jpg','High-visibility race colorway of the AeroPulse carbon trainer.','2026-12-01 12:03:00'),(14,'SL-014','HeritageCourt 88','ApexKicks','Lifestyle','Sail / Navy','White','US 7-12','7,8,9,10,11,12','Smooth Leather',125.00,12,0,'https://example.com/images/sl-014.jpg','Clean retro court profile that pairs easily with denim or chinos.','2026-12-01 12:03:00'),(15,'SL-015','TurfBlitz Speed','IronSole','Training','Steel / Electric Blue','Grey','US 8-13','8,9,10,12,13','TPU Mesh',130.00,10,0,'https://example.com/images/sl-015.jpg','Multi-surface agility trainer built for ladder drills and sled pushes.','2026-12-01 12:03:00'),(16,'SL-016','DuneRunner Ultra','TrailForge','Trail Running','Canyon Clay / Ochre','Orange','US 7-12','7,8,9,10,11,12','Lightweight Mesh',170.00,6,0,'https://example.com/images/sl-016.jpg','Extra stack height and debris collar for ultra-distance trail runs.','2026-12-01 12:03:00'),(17,'SL-017','SolsticeSlip Mule','AeroFlow','Recovery','Olive / Stone','Green','US 6-12','6,8,9,10,11,12','Molded Foam',85.00,25,0,'https://example.com/images/sl-017.jpg','Easy-on contoured slide for lounging and post-workout recovery.','2026-12-01 12:03:00'),(18,'SL-018','KickflipLow Canvas','GrindHouse','Skateboarding','Navy / Bone','Blue','US 7-12','7,8,9,10,11,12','Heavy Canvas',90.00,15,0,'https://example.com/images/sl-018.jpg','Classic low-top skate shoe with reinforced ollie zone.','2026-12-01 12:03:00'),(19,'SL-019','NimbusPace 4','AeroFlow','Running','Pearl / Silver','White','US 6-12','6,7,8,9,10,11,12','Jacquard Mesh',155.00,9,0,'https://example.com/images/sl-019.jpg','Neutral daily trainer focused on smooth heel-to-toe transitions.','2026-12-01 12:03:00'),(20,'SL-020','ApexCourt Elite Low','ApexKicks','Basketball','Shadow / Violet','Purple','US 8-13','8,9,10,11,12,13','Mesh & Leather',160.00,5,1,'https://example.com/images/sl-020.jpg','Lightweight guard shoe engineered for rapid lateral containment.','2026-12-01 12:03:00');
/*!40000 ALTER TABLE `shoes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `shopping_carts`
--

DROP TABLE IF EXISTS `shopping_carts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `shopping_carts` (
  `id` int NOT NULL AUTO_INCREMENT,
  `customer_id` int NOT NULL,
  `status` enum('active','checked_out','abandoned') NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `customer_id` (`customer_id`),
  CONSTRAINT `fk_cart_customer` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `shopping_carts`
--

LOCK TABLES `shopping_carts` WRITE;
/*!40000 ALTER TABLE `shopping_carts` DISABLE KEYS */;
/*!40000 ALTER TABLE `shopping_carts` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-01 17:18:07
