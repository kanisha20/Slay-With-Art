/*
SQLyog Ultimate v11.11 (32 bit)
MySQL - 5.1.44-community : Database - website
*********************************************************************
*/

/*!40101 SET NAMES utf8 */;

/*!40101 SET SQL_MODE=''*/;

/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
CREATE DATABASE /*!32312 IF NOT EXISTS*/`website` /*!40100 DEFAULT CHARACTER SET latin1 */;

USE `website`;

/*Table structure for table `cart` */

DROP TABLE IF EXISTS `cart`;

CREATE TABLE `cart` (
  `cartid` int(10) NOT NULL AUTO_INCREMENT,
  `subitemid` int(10) DEFAULT NULL,
  `customerid` int(10) DEFAULT NULL,
  `price` varchar(10) DEFAULT NULL,
  `bookdate` varchar(10) DEFAULT NULL,
  `booktime` varchar(10) DEFAULT NULL,
  `bookstatus` varchar(15) DEFAULT NULL,
  `quantity` int(11) NOT NULL DEFAULT '1',
  PRIMARY KEY (`cartid`),
  KEY `subitemid` (`subitemid`),
  KEY `customerid` (`customerid`),
  CONSTRAINT `cart_ibfk_1` FOREIGN KEY (`subitemid`) REFERENCES `subitems` (`subitemid`),
  CONSTRAINT `cart_ibfk_2` FOREIGN KEY (`customerid`) REFERENCES `customer` (`customerid`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=latin1;

/*Data for the table `cart` */

LOCK TABLES `cart` WRITE;

insert  into `cart`(`cartid`,`subitemid`,`customerid`,`price`,`bookdate`,`booktime`,`bookstatus`,`quantity`) values (9,9,3,'399','2026-10-26','11:00:14','Pending',1),(13,10,1,'699','2026-10-28','10:23:39','Pending',1),(14,10,4,'699','2026-10-30','10:01:55','Pending',1),(15,26,4,'1299','2026-10-30','10:02:02','Pending',1),(16,15,1,'699','2026-11-04','22:12:17','Pending',2);

UNLOCK TABLES;

/*Table structure for table `customer` */

DROP TABLE IF EXISTS `customer`;

CREATE TABLE `customer` (
  `customerid` int(10) NOT NULL AUTO_INCREMENT,
  `firstname` varchar(25) DEFAULT NULL,
  `lastname` varchar(25) DEFAULT NULL,
  `address` varchar(100) DEFAULT NULL,
  `city` varchar(50) DEFAULT NULL,
  `pincode` int(6) DEFAULT NULL,
  `mobno` varchar(10) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `password` varchar(15) DEFAULT NULL,
  PRIMARY KEY (`customerid`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=latin1;

/*Data for the table `customer` */

LOCK TABLES `customer` WRITE;

insert  into `customer`(`customerid`,`firstname`,`lastname`,`address`,`city`,`pincode`,`mobno`,`email`,`password`) values (1,'kanisha','Bhelose','jivrajpark','Ahmedabad',380051,'7016956352','bhelosekanisha20@gmail.com','kani07'),(2,'rahul','sanghavi','sola road','ahmedabad',380013,'9016545414','rahulsanghavi.tops@gmail.com','rahul123'),(3,'Dipak','Kalal','Vasna','Ahmedabad',380015,'9104621850','dipakkalal.75@gmail.com','dipak'),(4,'Dipak','Kalal','jivrajpark','Ahmedabad',380051,'9104621850','dipakkalal.75@gmail.com','dipak07'),(5,'Kanisha','Bhelose','JivrajPark','Ahmedabad',380051,'7016956352','bhelosekanisha20@gmail.com','kani07'),(6,'abc','xyz','jkl','mno',51,'1234567890','bhelosekanisha20@gmail.com','abc');

UNLOCK TABLES;

/*Table structure for table `items` */

DROP TABLE IF EXISTS `items`;

CREATE TABLE `items` (
  `itemid` int(10) NOT NULL AUTO_INCREMENT,
  `itemname` varchar(25) DEFAULT NULL,
  `image` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`itemid`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=latin1;

/*Data for the table `items` */

LOCK TABLES `items` WRITE;

insert  into `items`(`itemid`,`itemname`,`image`) values (1,'Pipe Art','pipecleaner.png'),(2,'Qulling Art','qulling.png'),(3,'Clay Art','clay.png'),(4,'Hampers','hamper.png');

UNLOCK TABLES;

/*Table structure for table `subitems` */

DROP TABLE IF EXISTS `subitems`;

CREATE TABLE `subitems` (
  `subitemid` int(10) NOT NULL AUTO_INCREMENT,
  `itemid` int(10) DEFAULT NULL,
  `subitemname` varchar(500) DEFAULT NULL,
  `provideitem` varchar(500) DEFAULT NULL,
  `price` varchar(10) DEFAULT NULL,
  `img` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`subitemid`),
  KEY `itemid` (`itemid`),
  CONSTRAINT `subitems_ibfk_1` FOREIGN KEY (`itemid`) REFERENCES `items` (`itemid`)
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=latin1;

/*Data for the table `subitems` */

LOCK TABLES `subitems` WRITE;

insert  into `subitems`(`subitemid`,`itemid`,`subitemname`,`provideitem`,`price`,`img`) values (1,3,'Pretty Bow Jewelry Holder','A charming pink bow-shaped jewelry holder designed to keep your everyday accessories organized in style. Perfect for rings, earrings, and delicate necklaces, this cute décor piece adds a feminine touch to your vanity.','599','c2.jpeg'),(2,3,'Sweet Moments Charm Keychain','A cute pastel keychain featuring a smiling heart, fluffy cloud, tiny flower and personalized alphabet beads. A lovely everyday accessory and a thoughtful little gift for someone special.','249','c6.jpeg'),(3,3,'Tropical Paradise Charm Keychain','Add a splash of summer to your bag with this colorful charm keychain. Featuring adorable fruit slices, blooming flowers, a starfish and a seashell, it\'s perfect for beach-inspired and playful styles.','349','c7.jpeg'),(4,3,'Teddy Bloom Mini Bouquet','A dreamy pastel bouquet filled with delicate pink and white tulips, tiny purple blossoms and an adorable teddy bear holding a heart. Finished with a soft cream bow, it makes a charming keepsake for birthdays and special occasions.','799','c8.jpeg'),(5,3,'Blush Calla Lily Candle','Bring a touch of elegance to your space with this sculptural calla lily candle. Its graceful petals, soft blush-pink tones and natural green stem make it a beautiful accent for bedside tables, décor shelves and thoughtful gifting.','599','c1.jpeg'),(6,3,'Pink Lotus Incense Holder','Create a calm and cozy atmosphere with this beautiful lotus-inspired incense holder. Its pink-and-white petals and delicate floral shape make it a lovely addition to meditation corners, bedside tables and peaceful home spaces.','399','c3.jpeg'),(7,3,'Moonlight Garden Sculpture','Discover a tiny enchanted garden with a golden crescent moon, miniature white roses, curling green vines and an adorable bunny. This whimsical handmade-style sculpture is perfect for displaying on desks, shelves or gifting to someone who loves magical décor.','699','c4.jpeg'),(8,3,'Cute Frog Miniature Décor','Bring a little happiness to your space with this adorable frog miniature! Featuring a cute green frog sitting beneath a leaf-shaped umbrella, this charming piece is decorated with rosy cheeks, a tiny smile, a beautiful pink flower, and a playful little ladybug.','299','c9.jpeg'),(9,1,'Pink Lotus Flower LED Candle Holders','Designed to resemble blooming lotus flowers, they make a beautiful decorative accent for your bedside table, living room, festive setup, or meditation corner. When paired with LED tealights, they create a warm and inviting glow, making every space feel extra special.','399','p1.jpg'),(10,1,'Blue Blossom Birthday Bouquet','A beautiful handmade bouquet featuring deep-blue tulip buds, a striking blue lily, delicate light-blue blossoms, and green foliage. Finished with elegant white wrapping, a sheer blue ribbon, and a birthday greeting card, it makes a thoughtful keepsake for someone special.','699','p9.jpeg'),(11,1,'Sky Blue Lily ? Forever Bloom','A delicate sky-blue lily featuring beautifully ribbed petals, rich blue accents at the centre, a matching closed bud, and curved green leaves. Its soft texture and elegant design make it a lovely addition to a desk, bedside table, or small handmade flower collection.','349','p3.jpeg'),(12,1,'Pink Lotus Glow ? LED Flower Décor','A charming handmade lotus arrangement with layered pink petals, a detailed yellow centre, a smaller lotus bud, and lush green leaves. Tiny glowing LED lights add a warm, magical touch, while the coiled green base gives the design a neat, sculptural finish.','999','p4.jpeg'),(13,1,'Pink Cherry Love Keychain','Add a little sweetness to your everyday essentials with our adorable Pink Cherry Love Keychain. Handcrafted from soft pink chenille stems, this cute design features a pair of fluffy pink cherries, green stems and leaves, a delicate pink bow, and charming heart details.','249','p8.jpeg'),(14,1,'Blush Pink Lily Bouquet','Express your love with the timeless beauty of our Blush Pink Lily Bouquet. This elegant handmade arrangement features soft pink and white lily petals, delicate floral accents, graceful green leaves, and charming heart-shaped details.','599','p5.jpeg'),(15,1,'Blue Blossom Mini PenStand','Bring a refreshing touch of floral charm to your space with our Blue Blossom Mini PenStand. This delightful handmade arrangement features soft blue flowers with delicate yellow centres, graceful green stems, and tiny buds, all displayed in a matching blue chenille-wrapped pot.','699','p7.jpeg'),(16,1,'Pink Pearl Blossom','Add a pop of colour and elegance to your collection with our Pink Pearl Blossom. Beautifully handcrafted using soft chenille stems, this eye-catching flower features vibrant hot-pink petals, delicate white pearl accents, a stunning gold-tone centre, and lush green leaves.','299','p6.jpeg'),(17,2,'Teal & Sunshine Quilling Earrings','Make a statement with these beautiful handcrafted quilling earrings. Featuring intricate circular patterns in teal, turquoise, and golden yellow, each pair showcases delicate paper coils arranged into an eye-catching mandala-inspired design.','399','q4.jpeg'),(18,2,'Peacock Feather Paper Art','Add a touch of creativity to your reading routine with this elegant peacock-feather-inspired quilling design. Carefully shaped paper strips in shades of green, blue, orange, and gold create a detailed feather pattern with a beautiful eye-inspired centre.','199','q5.jpeg'),(19,2,'Rosie ? Quilling Doll Figurine','Meet Rosie, an adorable miniature doll brought to life through the art of paper quilling. Featuring a stylish pink-and-black outfit, a charming wide-brimmed hat, curled black hair, and beautifully rolled paper details, this little figurine is full of personality.','499','q6.jpeg'),(20,2,'Cherry Charm Dangle Earrings','Bring a playful pop of colour to your style with our Cherry Charm earrings. These delightful dangle earrings feature tiny red cherries crafted from tightly coiled paper strips, paired with delicate green leaves and gold-tone hooks.','249','q8.jpeg'),(21,2,'Blush Bloom ? 3D Quilling Art','Bring everlasting floral beauty into your home with Blush Bloom, an intricate three-dimensional artwork created from carefully shaped paper strips. Featuring a full pink chrysanthemum-style flower, soft blush and rose-pink petals, and elegant green foliage, this design adds depth, texture, and a delicate artistic touch to any space.','599','q9.jpeg'),(22,2,'Lavender Dream Floral Hanging','Add a delicate floral accent to your surroundings with our Lavender Dream hanging. This charming ornament features three intricately crafted purple flowers, detailed quilled petals, bright yellow centres, and sparkling bead accents.','349','q2.jpeg'),(23,2,'Rainbow Rolls ? Quilling Keepsake Boxes','Organise your little treasures in style with our Rainbow Rolls collection of decorative paper quilling boxes. Each box is adorned with carefully rolled paper coils arranged into intricate patterns, creating a beautiful blend of colour, texture, and traditional handmade artistry.','899','q7.jpeg'),(24,2,'Golden Bloom ?Quilling Floral Hanging','Featuring beautifully shaped ivory paper flowers, intricate quilled petals, slender floral stems, and elegant golden hoop detailing, this artistic hanging creates a charming three-dimensional floral arrangement. Each flower and leaf adds depth, texture, and a touch of artisanal beauty to the design.','999','q3.jpeg'),(25,4,'The Red Velvet Chocolate Basket','A premium red-themed gift basket combining decorative flowers, assorted chocolates and elegant ribbon detailing.','1,499','h2.jpg'),(26,4,'The Sweet Sister Bouquet ? A Bloom of Love & Sweetness','Make your sister feel extra special with this adorable handmade gift bouquet! Featuring beautiful pink pipe-cleaner daisies with soft white petals and sunny yellow centres, this bouquet combines everlasting floral charm with delicious chocolates and elegant jewellery.','1,299','h1.jpg');

UNLOCK TABLES;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
