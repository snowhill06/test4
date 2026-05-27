-- MySQL dump 10.13  Distrib 8.0.20, for Win64 (x86_64)
--
-- Host: localhost    Database: lopushok_db
-- ------------------------------------------------------
-- Server version	8.0.20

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
-- Table structure for table `material_types`
--

DROP TABLE IF EXISTS `material_types`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `material_types` (
  `material_type_id` int NOT NULL AUTO_INCREMENT,
  `type_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`material_type_id`),
  UNIQUE KEY `type_name` (`type_name`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `material_types`
--

LOCK TABLES `material_types` WRITE;
/*!40000 ALTER TABLE `material_types` DISABLE KEYS */;
INSERT INTO `material_types` VALUES (3,'Гранулы'),(4,'Нарезка'),(1,'Пресс'),(2,'Рулон');
/*!40000 ALTER TABLE `material_types` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `materials`
--

DROP TABLE IF EXISTS `materials`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `materials` (
  `material_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `material_type_id` int DEFAULT NULL,
  `pack_quantity` int DEFAULT NULL,
  `unit` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `stock_quantity` decimal(10,2) DEFAULT '0.00',
  `min_stock` decimal(10,2) DEFAULT NULL,
  `cost` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`material_id`),
  KEY `material_type_id` (`material_type_id`),
  CONSTRAINT `materials_ibfk_1` FOREIGN KEY (`material_type_id`) REFERENCES `material_types` (`material_type_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `materials`
--

LOCK TABLES `materials` WRITE;
/*!40000 ALTER TABLE `materials` DISABLE KEYS */;
INSERT INTO `materials` VALUES (1,'Спрессованный материал серый',1,5,'м',140.00,49.00,33128.00),(2,'Рулон бумаги зеленый',2,3,'м',634.00,36.00,26841.00),(3,'Спрессованный материал розовый',1,8,'м',636.00,21.00,52606.00),(4,'Гранулы для бумаги розовый',3,10,'л',661.00,16.00,10608.00),(5,'Спрессованный материал белый',1,7,'кг',843.00,16.00,43440.00),(6,'Рулон бумаги белый',2,1,'м',501.00,49.00,15833.00),(7,'Переработка бумаги синий',4,9,'м',958.00,32.00,14180.00),(8,'Рулон бумаги цветной',2,3,'м',386.00,46.00,35544.00),(9,'Рулон бумаги зеленый 2x2',2,8,'кг',593.00,20.00,55016.00),(10,'Рулон бумаги белый 3x2',2,4,'кг',16.00,31.00,53759.00);
/*!40000 ALTER TABLE `materials` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `order_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `product_id` int NOT NULL,
  `quantity` int NOT NULL DEFAULT '1',
  `order_date` datetime DEFAULT CURRENT_TIMESTAMP,
  `total_amount` decimal(10,2) NOT NULL,
  `status` enum('Новый','Подтвержден','В производстве','Доставлен','Отменен') COLLATE utf8mb4_unicode_ci DEFAULT 'Новый',
  `pickup_address` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `issue_date` date DEFAULT NULL,
  PRIMARY KEY (`order_id`),
  KEY `user_id` (`user_id`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`),
  CONSTRAINT `orders_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,3,1,2,'2026-05-20 10:30:00',7632.00,'Доставлен','ул. Ленина, 15',NULL),(2,3,4,1,'2026-05-21 14:20:00',8029.70,'В производстве','ул. Пушкина, 10',NULL),(3,4,2,3,'2026-05-22 09:15:00',8340.00,'Подтвержден','пр. Мира, 5',NULL),(4,5,7,1,'2026-05-23 16:45:00',9931.40,'Новый','ул. Садовая, 7',NULL),(5,3,10,2,'2026-05-24 11:00:00',11889.60,'Новый','ул. Ленина, 15',NULL),(6,4,8,1,'2026-05-19 13:30:00',7571.25,'Доставлен','пр. Мира, 5',NULL),(7,5,5,2,'2026-05-18 10:00:00',18416.00,'Отменен','ул. Садовая, 7',NULL);
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `price_history`
--

DROP TABLE IF EXISTS `price_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `price_history` (
  `history_id` int NOT NULL AUTO_INCREMENT,
  `product_id` int DEFAULT NULL,
  `old_price` decimal(10,2) DEFAULT NULL,
  `new_price` decimal(10,2) DEFAULT NULL,
  `changed_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`history_id`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `price_history_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `price_history`
--

LOCK TABLES `price_history` WRITE;
/*!40000 ALTER TABLE `price_history` DISABLE KEYS */;
INSERT INTO `price_history` VALUES (1,1,4500.00,4240.00,'2026-05-25 17:13:49'),(2,2,3800.00,3475.00,'2026-05-25 17:13:49'),(3,4,12500.00,11471.00,'2026-05-25 17:13:49'),(4,7,12500.00,11684.00,'2026-05-25 17:13:49'),(5,8,11500.00,10095.00,'2026-05-25 17:13:49'),(6,10,12000.00,9908.00,'2026-05-25 17:13:49');
/*!40000 ALTER TABLE `price_history` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_materials`
--

DROP TABLE IF EXISTS `product_materials`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_materials` (
  `product_id` int NOT NULL,
  `material_id` int NOT NULL,
  `quantity_required` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`product_id`,`material_id`),
  KEY `material_id` (`material_id`),
  CONSTRAINT `product_materials_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`) ON DELETE CASCADE,
  CONSTRAINT `product_materials_ibfk_2` FOREIGN KEY (`material_id`) REFERENCES `materials` (`material_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_materials`
--

LOCK TABLES `product_materials` WRITE;
/*!40000 ALTER TABLE `product_materials` DISABLE KEYS */;
INSERT INTO `product_materials` VALUES (1,2,3.50),(1,5,2.00),(2,1,4.00),(2,6,1.50),(3,4,2.50),(3,8,3.00),(4,3,5.00),(4,9,2.00),(5,2,2.00),(5,7,1.00),(6,6,1.00),(7,1,3.00),(7,8,2.50),(8,4,4.00),(8,5,1.50),(9,6,2.00),(10,3,6.00),(10,9,3.00),(11,2,3.00),(11,7,2.00),(12,1,2.00);
/*!40000 ALTER TABLE `product_materials` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_types`
--

DROP TABLE IF EXISTS `product_types`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_types` (
  `type_id` int NOT NULL AUTO_INCREMENT,
  `type_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`type_id`),
  UNIQUE KEY `type_name` (`type_name`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_types`
--

LOCK TABLES `product_types` WRITE;
/*!40000 ALTER TABLE `product_types` DISABLE KEYS */;
INSERT INTO `product_types` VALUES (2,'Два слоя'),(5,'Детская'),(3,'Один слой'),(6,'Премиум'),(4,'Супер мягкая'),(1,'Три слоя');
/*!40000 ALTER TABLE `product_types` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `product_id` int NOT NULL AUTO_INCREMENT,
  `article` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `product_type_id` int DEFAULT NULL,
  `min_price` decimal(10,2) NOT NULL,
  `discount` decimal(5,2) DEFAULT '0.00',
  `image_path` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `unit` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT 'шт',
  `manufacturer` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `supplier` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `workshop_number` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `persons_required` int DEFAULT '1',
  PRIMARY KEY (`product_id`),
  UNIQUE KEY `article` (`article`),
  KEY `product_type_id` (`product_type_id`),
  CONSTRAINT `products_ibfk_1` FOREIGN KEY (`product_type_id`) REFERENCES `product_types` (`type_id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (1,'P001','Бумага 33М Клубника','Мягкая трёхслойная бумага с ароматом клубники. Идеально подходит для ежедневного использования.',1,4240.00,10.00,'images/product_1.jpg','шт','Лопушок Производство','ООО \"ТоргПоставка\"','Цех №6',3),(2,'P002','Бумага 45М Клубника','Детская бумага с яркими рисунками. Безопасна для чувствительной кожи.',5,3475.00,20.00,'images/product_2.jpg','шт','Лопушок Производство','ООО \"Детский Мир\"','Цех №4',2),(3,'P003','Бумага 26М Ваниль','Супер мягкая бумага с ванильным ароматом. Нежная и приятная на ощупь.',4,3007.00,5.00,'C:/Users/PC/PycharmProjects/PythonProject777/images/picture.png','шт','Лопушок Производство','ООО \"АромаПоставка\"','Цех №4',4),(4,'P004','Набор 24М Дыня','Подарочный набор из двух слоёв. Содержит 4 рулона.',2,11471.00,30.00,'images/product_4.jpg','уп','Лопушок Производство','ИП \"ПодаркиОптом\"','Цех №5',5),(5,'P005','Полотенце 28М Клубника','Трёхслойные бумажные полотенца. Отлично впитывают влагу.',3,9208.00,0.00,'images/product_5.jpg','шт','Лопушок Производство','ООО \"ХозТовары\"','Цех №6',2),(6,'P006','Набор 12М Бриз','Экономичный набор из 12 рулонов. Два слоя.',2,2551.00,0.00,'images/product_6.jpg','уп','Лопушок Производство','ООО \"Метро\"','Цех №7',1),(7,'P007','Бумага 20М Клубника','Классическая бумага с клубничным ароматом. Один слой.',3,11684.00,15.00,'images/product_7.jpg','шт','Лопушок Производство','ООО \"ТоргПоставка\"','Цех №6',2),(8,'P008','Полотенце 16М Ваниль','Супер мягкие полотенца с ванильным ароматом.',4,10095.00,25.00,'images/product_8.jpg','шт','Лопушок Производство','ООО \"АромаПоставка\"','Цех №1',3),(9,'P009','Бумага 50М Бриз','Детская бумага с морской тематикой. Гипоаллергенная.',5,6788.00,0.00,'images/product_9.jpg','шт','Лопушок Производство','ООО \"Детский Мир\"','Цех №7',4),(10,'P010','Набор 41М Клубника','Премиум набор супер мягкой бумаги с ароматом клубники.',4,9908.00,40.00,'images/product_10.jpg','уп','Лопушок Производство','ИП \"ПодаркиОптом\"','Цех №6',4),(11,'P011','Полотенце 45М Бриз','Детские полотенца с морскими рисунками.',5,13081.00,0.00,'images/product_11.jpg','шт','Лопушок Производство','ООО \"ХозТовары\"','Цех №1',2),(12,'P012','Бумага 32М Бриз','Эконом вариант. Один слой, отличное качество.',3,6832.00,0.00,'images/product_12.jpg','шт','Лопушок Производство','ООО \"Метро\"','Цех №7',1);
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `roles`
--

DROP TABLE IF EXISTS `roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `roles` (
  `role_id` int NOT NULL AUTO_INCREMENT,
  `role_name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`role_id`),
  UNIQUE KEY `role_name` (`role_name`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `roles`
--

LOCK TABLES `roles` WRITE;
/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
INSERT INTO `roles` VALUES (1,'admin'),(3,'client'),(4,'guest'),(2,'manager');
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `user_id` int NOT NULL AUTO_INCREMENT,
  `surname` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `patronymic` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `login` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `role_id` int DEFAULT NULL,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `login` (`login`),
  KEY `role_id` (`role_id`),
  CONSTRAINT `users_ibfk_1` FOREIGN KEY (`role_id`) REFERENCES `roles` (`role_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Админов','Админ','Админович','admin','admin','+79001112233',1),(2,'Менеджеров','Менеджер','Менеджерович','manager','manager','+79002223344',2),(3,'Клиентов','Клиент','Клиентович','client','client','+79003334455',3),(4,'Иванов','Иван','Иванович','ivan','123','+79004445566',3),(5,'Петрова','Анна','Сергеевна','anna','123','+79005556677',3);
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-05-25 21:17:06
