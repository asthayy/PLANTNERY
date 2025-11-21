-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 21, 2025 at 04:04 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `plantnery`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id` int(11) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id`, `email`, `password`) VALUES
(1, 'admin@gmail.com', '$2y$10$PuvEo4ShBv1JXasENmzP4.nGm/JzUwBkmpqgDhFYuQW6qN3i7Gxwa');

-- --------------------------------------------------------

--
-- Table structure for table `cart`
--

CREATE TABLE `cart` (
  `cart_id` int(11) NOT NULL,
  `U_id` int(11) NOT NULL,
  `p_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cart`
--

INSERT INTO `cart` (`cart_id`, `U_id`, `p_id`, `quantity`) VALUES
(3308, 1, 12, 1),
(3309, 1, 52, 1),
(3312, 4, 1, 1),
(3313, 4, 2, 1);

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `image` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `image`) VALUES
(1, 'Indoor Plants', 'img/products/indoor.png'),
(2, 'Pots', 'img/products/pot.png'),
(3, 'Fertilizers', 'img/products/fertilizer.jpg'),
(8, 'Tools', 'img/products/2_tools.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `collections`
--

CREATE TABLE `collections` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `main_image` varchar(255) NOT NULL,
  `hover_image` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `collections`
--

INSERT INTO `collections` (`id`, `name`, `main_image`, `hover_image`) VALUES
(1, 'Beginner Friendly', 'img/products/snake.jpg', 'img/products/snake1.jpg'),
(2, 'Succulents', 'img/products/succu1.jpg', 'img/products/succu.jpg'),
(3, 'Bonsai', 'img/products/jadebonsai.jpg', 'img/products/jadebonsai1.jpg'),
(4, 'Hanging Plants', 'img/products/hang.jpg', 'img/products/hang1.jpg'),
(5, 'Cactus', 'img/products/cactus_1.jpg', 'img/products/cactus1_1.png'),
(6, 'Hydroponic Plants', 'img/products/lucky.jpg', 'img/products/lucky1.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `customers`
--

CREATE TABLE `customers` (
  `U_id` int(11) NOT NULL,
  `Fullname` varchar(100) NOT NULL,
  `Email` varchar(100) NOT NULL,
  `Phone` varchar(15) NOT NULL,
  `Address` text DEFAULT NULL,
  `Password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `customers`
--

INSERT INTO `customers` (`U_id`, `Fullname`, `Email`, `Phone`, `Address`, `Password`) VALUES
(1, 'Aastha Stha', 'thaaas116@gmail.com', '9862351244', 'Naya Naikap', '$2y$10$LyWnIWmBrVCKuA6pvVyIW.A3G2AD6hkWu02VogX5VG3QfXBjOQiBu'),
(2, 'Sanu Stha', 'sanu@gmail.com', '9803562369', 'Naikap', '$2y$10$KjVULwtbVnOj3fpqOBlqLeI8JVliR4OOA/7VrtS8DMTTBAYxeb2Ne'),
(3, 'Test test', 'test@gmail.com', '9856239568', 'kalanki', '$2y$10$hYJ0qLprFE4WTNLOY1jZW.MJGgRM6iXhrFZyQmXiJIGZFAO.ESq2K'),
(4, '1134', 'tha@gmail.com', '9862351249', 'Ktm', '$2y$10$Ml/7Q/AgssY4jeNnsuwrJef3aym51giYEAKCrGGqQ49I.IvZaL1kO');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `o_id` int(11) NOT NULL,
  `U_id` int(11) NOT NULL,
  `Amount` decimal(10,2) NOT NULL,
  `payment_status` varchar(50) DEFAULT 'Pending',
  `Payment_Method` varchar(50) DEFAULT NULL,
  `khalti_pidx` varchar(255) DEFAULT NULL,
  `Shipping_Address` text DEFAULT NULL,
  `Order_date` datetime NOT NULL DEFAULT current_timestamp(),
  `order_status` varchar(50) DEFAULT 'Pending'
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`o_id`, `U_id`, `Amount`, `payment_status`, `Payment_Method`, `khalti_pidx`, `Shipping_Address`, `Order_date`, `order_status`) VALUES
(40, 1, 8640.00, 'Pending', 'COD', NULL, 'Naya Naikap, ktm', '2025-08-20 22:40:51', 'Cancelled'),
(41, 1, 120.00, 'Paid', 'Khalti', 'RmStfwkg7yX54jYouZkeZd', 'Naya Naikap, ktm', '2025-08-20 22:47:01', 'Delivered'),
(42, 1, 250.00, 'Pending', 'COD', NULL, 'Naya Naikap, ktm', '2025-08-21 06:50:50', 'Pending'),
(43, 1, 120.00, 'Pending', 'COD', NULL, 'Naya Naikap, ktm', '2025-08-21 07:00:50', 'Pending'),
(44, 1, 200.00, 'Pending', 'COD', NULL, 'Naya Naikap, ktm', '2025-08-21 17:56:17', 'Pending'),
(45, 1, 120.00, 'Pending', 'COD', NULL, 'Naya Naikap, ktm', '2025-08-21 18:05:19', 'Pending'),
(46, 1, 450.00, 'Pending', 'COD', NULL, 'Naya Naikap, ktm', '2025-08-21 18:10:20', 'Pending'),
(49, 2, 350.00, 'Pending', 'COD', NULL, 'Naikap, ktm', '2025-08-21 22:17:57', 'Shipped'),
(50, 2, 700.00, 'Pending', 'COD', NULL, 'Naikap, ktm', '2025-08-23 13:19:29', 'Pending'),
(52, 2, 650.00, 'Pending', 'COD', NULL, 'Naikap, ktm', '2025-08-28 13:15:19', 'Pending'),
(53, 2, 1350.00, 'Pending', 'COD', NULL, 'Naikap, ktm', '2025-08-28 18:01:50', 'Pending'),
(54, 2, 1000.00, 'Paid', 'Khalti', 'MScFMEKip9zQuQcp3UQULD', 'Naikap, ktm', '2025-08-28 18:04:16', 'Pending'),
(55, 2, 500.00, 'Pending', 'khalti', 'Pt5QwNtGK3mAxh463UPj4m', 'Naikap, ktm', '2025-09-01 22:02:13', 'Pending'),
(56, 2, 600.00, 'Paid', 'Khalti', 'Nx2Zy5ctnkKXXRBVwByV2j', 'Naikap, ktm', '2025-09-01 22:29:20', 'Pending'),
(57, 1, 900.00, 'Pending', 'COD', NULL, 'Naya Naikap, kathmandu', '2025-09-01 22:31:10', 'Pending'),
(58, 1, 300.00, 'Pending', 'khalti', 'vD5cynE8938sNXav97eqZP', 'Naya Naikap, ktm', '2025-09-15 08:04:42', 'Pending'),
(59, 1, 300.00, 'Pending', 'COD', NULL, 'Naya Naikap, ktm', '2025-09-15 21:42:49', 'Pending'),
(60, 1, 1300.00, 'Paid', 'Khalti', 'JT5bDbtGQV9sNbfANfMSyj', 'Kalanki, Kathmandu', '2025-09-15 21:44:09', 'Delivered');

-- --------------------------------------------------------

--
-- Table structure for table `orders_items`
--

CREATE TABLE `orders_items` (
  `item_id` int(11) NOT NULL,
  `o_id` int(11) NOT NULL,
  `p_id` int(11) NOT NULL,
  `product_quantity` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `orders_items`
--

INSERT INTO `orders_items` (`item_id`, `o_id`, `p_id`, `product_quantity`) VALUES
(32, 40, 47, 1),
(33, 40, 12, 10),
(34, 41, 42, 1),
(35, 42, 87, 1),
(36, 43, 42, 1),
(37, 44, 52, 1),
(38, 45, 42, 1),
(39, 46, 31, 1),
(42, 49, 35, 1),
(43, 50, 19, 1),
(46, 52, 3, 0),
(47, 52, 4, 1),
(48, 53, 2, 1),
(49, 54, 1, 1),
(50, 55, 15, 1),
(51, 55, 51, 1),
(52, 56, 15, 1),
(53, 56, 51, 1),
(54, 57, 46, 1),
(55, 58, 15, 1),
(56, 59, 15, 1),
(57, 60, 85, 1);

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `p_id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `quantity` int(11) NOT NULL DEFAULT 0,
  `available_quantity` int(11) NOT NULL DEFAULT 0,
  `price` decimal(10,2) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `collection_id` int(11) DEFAULT NULL,
  `category_id` int(11) DEFAULT NULL,
  `care_instructions` text DEFAULT NULL
) ;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`p_id`, `name`, `description`, `quantity`, `available_quantity`, `price`, `image`, `collection_id`, `category_id`, `care_instructions`) VALUES
(1, 'Peace Lily', 'The Peace Lily grows best in places with bright but indirect sunlight. You can keep it in your living room, bedroom, bathroom, or office. In the living room, it makes the space look fresh and also helps clean the air. In the bedroom, it adds calmness and improves air while you sleep—just keep it near a window with soft light. It also does well in bathrooms because it likes moisture and can help reduce mold. In an office or study room, it can help you feel more relaxed and focused.', 6, 4, 800.00, 'img/products/peacelily.jpg', 1, 1, '.Prefers bright, indirect light\r\n.Water when the top inch of soil is dry.\r\n.Use well-draining, all-purpose houseplant mix.'),
(2, 'Rubber Plant', 'Rubber plant is a popular indoor tree known for its large, glossy, thick, and leathery leaves. The leaves are typically broad, oval-shaped, and dark green, sometimes with a burgundy or reddish tint depending on the variety. They have a prominent central vein and a smooth, shiny surface that gives the plant a lush, tropical appearance. Rubber plants can grow quite tall indoors often reaching 4 to 8 feet (1.2 to 2.4 meters) with proper care but can also be pruned to maintain a smaller size.', 6, 3, 1250.00, 'img/products/rubber.jpg', 1, 1, '1. Care Requirements:\r\n\r\nLight:\r\nRubber plants prefer bright, indirect light for optimal growth. They can tolerate lower light conditions, but growth slows and leaf color may dull. Direct sunlight may scorch the leaves, especially in hotter climates.\r\n\r\nWater:\r\nWater the rubber plant when the top 1-2 inches of soil feel dry. It prefers evenly moist soil but dislikes sitting in water, so good drainage is important. Overwatering can cause root rot. In winter, reduce watering frequency.\r\n\r\nSoil:\r\nUse a well-draining potting mix rich in organic matter. A standard houseplant mix with added perlite or orchid bark works well.\r\n\r\nHumidity:\r\nRubber plants like moderate to high humidity but can adapt to average indoor humidity levels. Misting the leaves or placing a humidity tray nearby can help in dry environments.\r\n\r\nFertilizer:\r\nFeed monthly during the growing season (spring and summer) with a balanced liquid fertilizer diluted to half strength. Avoid fertilizing in winter.\r\n\r\n2. Benefits:\r\n\r\nAir purification:\r\nRubber plants can improve indoor air quality by filtering out pollutants such as formaldehyde.\r\n\r\nAesthetic appeal:\r\nTheir large, shiny leaves and upright form make them a striking focal point in homes and offices.\r\n\r\nLongevity:\r\nWith proper care, rubber plants can live for many years, growing into impressive indoor trees.\r\n\r\n3. Common Issues:\r\n\r\nLeaf drop:\r\nOften caused by sudden changes in environment, drafts, overwatering, or underwatering.\r\n\r\nYellowing leaves:\r\nUsually a sign of overwatering or poor drainage.\r\n\r\nPests:\r\nProne to spider mites, mealybugs, and scale insects, which can be treated with insecticidal soap or neem oil.\r\n\r\nSap irritation:\r\nThe milky sap is mildly toxic and can irritate skin and eyes, so handle with care, especially around children and pets.\r\n\r\n4. Propagation:\r\nCommon methods include stem cuttings (with or without rooting hormone), air layering, or leaf cuttings. Stem cuttings root best in water or moist soil.'),
(3, 'ZZ Plant', 'The ZZ Plant is one of the easiest houseplants you’ll ever grow! With its glossy, dark green leaves and upright growth, it adds a modern, elegant touch to any space. Known as the “plant of steel”, it tolerates low light, low maintenance,  thrives on minimal care, and is almost impossible to kill—making it ideal for beginners or busy plant parents.\r\n\r\nIt’s also a natural air purifier, removing toxins from the air while staying lush and green year-round. Perfect for homes, offices, and low-light corners where other plants struggle.', 1, 0, 550.00, 'img/products/zz.jpg', 1, 1, 'Key Features:\r\n\r\n🌱 Beginner-Friendly: Nearly indestructible.\r\n\r\n💧 Low Maintenance: Minimal watering needed.\r\n\r\n🌑 Low Light Tolerant: Thrives in low to bright indirect light.\r\n\r\n🌿 Air Purifying: Cleans indoor air of toxins.\r\n\r\n🐾 ⚠️ Not Pet Friendly: Leaves are toxic if ingested by cats/dogs.\r\n\r\n✨ Decor Value: Glossy, sculptural leaves add elegance to any room.\r\n\r\n\r\n🌱 Care Instructions:\r\n\r\n1.Light:\r\n\r\nGrows well in low light but prefers bright, indirect sunlight.\r\nAvoid harsh direct sun—it can scorch leaves.\r\n\r\n2. Watering:\r\n\r\nWater only when the top 2–3 inches of soil are dry.\r\n\r\nOverwatering is the biggest risk—this plant stores water in its thick rhizomes.\r\nIn winter, water less often (about once a month).\r\n\r\n3. Soil:\r\n\r\nUse a well-draining potting mix (cactus/succulent soil works well).\r\n\r\nEnsure the pot has drainage holes to avoid root rot.\r\n\r\nTemperature & Humidity:\r\n\r\nThrives in 18–26°C (65–80°F).\r\n\r\nTolerates average indoor humidity—no special misting required.\r\n\r\n4. Fertilizer:\r\n\r\nFeed with a balanced liquid fertilizer once every 2–3 months in spring and summer.\r\n\r\nNo need to fertilize in winter.\r\n\r\nRepotting:\r\n\r\nRepot every 2–3 years or when roots/rhizomes outgrow the pot.\r\nChoose a slightly larger container with good drainage.\r\n\r\n5. Toxicity:\r\n\r\n⚠️ Toxic to pets and humans if ingested. Keep out of reach of cats, dogs, and children.'),
(4, 'Snake Plant', 'Snake Plant (Sansevieria trifasciata) also known as Mother-in-law’s Tongue, snake plant is a beginner friendly, hardy, upright succulent with stiff, sword-shaped leaves that grow vertically. Leaves are typically green with yellow or lighter green edges.', 20, 16, 550.00, 'img/products/snakeee.jpg', 1, 1, '1. Care Requirements:\r\n\r\nLight:\r\nSnake plants are extremely versatile when it comes to light. They prefer bright, indirect light but can tolerate low-light conditions and even some direct sun. This tolerance makes them ideal for almost any indoor location.\r\n\r\nWater:\r\nThese plants store water in their thick leaves, so they require very little watering. It’s best to let the soil dry out completely between waterings. Overwatering is a common problem and can lead to root rot. Watering once every 2-6 weeks depending on season and environment is sufficient.\r\n\r\nSoil:\r\nUse a well-draining, sandy soil mix, such as a cactus or succulent potting mix. Good drainage is crucial to prevent root rot.\r\n\r\nHumidity:\r\nThey are tolerant of dry air and average indoor humidity, making them very easy to care for.\r\n\r\nFertilizer:\r\nFeed sparingly during the growing season (spring and summer) with a balanced houseplant fertilizer diluted to half strength once a month.\r\n\r\n2. Benefits:\r\n\r\nAir purification:\r\nSnake plants are known for their ability to filter indoor air by absorbing toxins such as formaldehyde, benzene, and nitrogen oxides. They also perform a type of photosynthesis called CAM, meaning they release oxygen at night, improving bedroom air quality.\r\n\r\nLow maintenance:\r\nOne of the easiest houseplants to care for, perfect for beginners or people with less time.\r\n\r\nDecorative value:\r\nTheir upright, bold leaves provide a modern, minimalist look that fits well with almost any decor style.\r\n\r\n3.Common Issues:\r\n\r\nOverwatering:\r\nThe biggest issue causing yellowing leaves and mushy bases is root rot due to excessive watering.\r\n\r\nLeaf damage:\r\nLeaves may get brown tips or edges due to underwatering, low humidity, or sudden temperature changes.\r\n\r\nPests:\r\nThough rare, snake plants can get mealybugs, spider mites, or scale insects.\r\n\r\n\r\n4. Propagation:\r\nSnake plants can be propagated by leaf cuttings placed in water or soil, or by dividing rhizomes during repotting. Leaf cuttings take time to root but are a popular propagation method.'),
(5, 'Spider Plant', 'Spider plants is a beginner friendly, low light, low maintenance plant which have long, slender, arching leaves that are usually green with white or yellow stripes.The leaves are usually variegated, featuring a bright green center with white or cream-colored stripes running lengthwise, though there are also solid green varieties.', 20, 15, 250.00, 'img/products/spider.jpg', 1, 1, '1. Care Requirements:\r\n\r\nLight:\r\nPrefers bright, indirect sunlight. It tolerates lower light but grows more slowly and may lose variegation if light is too dim. Avoid direct, harsh sunlight as it can scorch the leaves.\r\n\r\nWater:\r\nSpider plants like evenly moist soil but don’t tolerate soggy roots. Water when the top inch of soil dries out. They can tolerate occasional drying out but too much drought or overwatering can stress the plant.\r\n\r\nSoil:\r\nUse well-draining potting mix, ideally one rich in organic matter. A standard indoor potting soil mixed with some perlite or sand for drainage works well.\r\n\r\nHumidity:\r\nModerate humidity is preferred but spider plants are quite adaptable to normal home humidity. Dry air can cause leaf tips to brown.\r\n\r\nFertilizer:\r\nFeed monthly during growing season (spring and summer) with a balanced, water-soluble fertilizer diluted to half strength.\r\n\r\n2. Benefits:\r\n\r\nAir purification:\r\nSpider plants are excellent at removing indoor air pollutants such as formaldehyde, xylene, and carbon monoxide, making them a favorite for improving indoor air quality.\r\n\r\nPet-friendly:\r\nGenerally non-toxic to cats and dogs, making them safe for households with pets.\r\n\r\nAesthetic appeal:\r\nTheir arching, grassy foliage and dangling baby plants add movement and life to indoor spaces.\r\n\r\n3. Common Issues:\r\n\r\nBrown leaf tips:\r\nOften caused by fluoride or chlorine in tap water, low humidity, or excess fertilizer buildup. Using filtered or distilled water can help.\r\n\r\nRoot rot:\r\nCaused by overwatering and poor drainage.\r\n\r\nPests:\r\nSpider mites, aphids, or mealybugs can occasionally infest the plant but are easily managed with insecticidal soap or neem oil.\r\n\r\n4. Propagation:\r\nSpider plants are famously easy to propagate. The “spiderettes” or baby plantlets that grow on runners can be rooted in water or directly in soil. Simply cut them off when they have visible roots and pot them up.'),
(6, 'Golden Pothos', 'Golden Pothos, also known as Devil’s Ivy, is one of the most popular indoor plants thanks to its stunning heart-shaped leaves streaked with golden-yellow variegation. It’s considered a top beginner-friendly houseplant because it’s almost impossible to kill, tolerates a wide range of light conditions, and grows quickly with minimal care.\r\n\r\nGolden Pothos is also an excellent air purifier, removing toxins like formaldehyde and benzene from the air. Its trailing vines make it perfect for hanging baskets, shelves, or climbing trellises—instantly bringing lush greenery into your space.', 10, 5, 350.00, 'img/products/pothos.jpg', 1, 1, 'Key Features:\r\n\r\n🌱 Beginner-Friendly: Thrives even with minimal care.\r\n\r\n💧 Low Maintenance: Needs occasional watering.\r\n\r\n🌑 Light: Grows in low to bright indirect light (very adaptable).\r\n\r\n🌿 Air Purifying: Cleans indoor air of common toxins.\r\n\r\n🐾 ⚠️ Not Pet Friendly: Toxic to cats and dogs if ingested.\r\n\r\n🌱 Versatile Growth: Can trail, climb, or grow in water.\r\n\r\n\r\n🌱 Care Instructions:\r\n\r\nLight:\r\n\r\nBest in bright, indirect light, but can survive in low light.\r\n\r\nAvoid harsh direct sun—it may scorch the leaves.\r\n\r\nWatering:\r\n\r\nWater when the top 2–3 cm (1 inch) of soil feels dry.\r\n\r\nBe careful not to overwater—yellowing leaves can be a sign of too much water.\r\n\r\nTolerates occasional missed waterings.\r\n\r\nSoil:\r\n\r\nUse a well-draining potting mix.\r\n\r\nA peat-based mix with perlite works well.\r\n\r\nTemperature & Humidity:\r\n\r\nThrives in 18–30°C (65–85°F).\r\n\r\nTolerates average household humidity, but enjoys occasional misting.\r\n\r\nFertilizer:\r\n\r\nFeed once a month in spring and summer with a balanced liquid fertilizer.\r\n\r\nNo need to fertilize in winter.\r\n\r\nRepotting:\r\n\r\nRepot every 1–2 years to refresh soil and give roots more space.\r\n\r\nPruning & Training:\r\n\r\nTrim back vines to encourage bushier growth.\r\n\r\nCan be trained to climb on poles or trellises, or left trailing.\r\n\r\nPropagation:\r\n\r\nExtremely easy—just place stem cuttings in water or soil, and they’ll root quickly.'),
(7, 'Monstera', 'The Monstera, also known as the Swiss Cheese Plant, is famous for its large, glossy, split leaves that bring a bold, tropical vibe indoors. It’s a beginner-friendly plant that thrives in bright indirect light, grows fast, and makes an impressive statement piece for any home or office.\r\n\r\nMonsteras are also air-purifying plants, helping clean indoor air while adding instant jungle vibes. Their unique fenestrated (split) leaves make them one of the trendiest houseplants for plant lovers and beginners alike.', 5, 2, 800.00, 'img/products/monstera.jpg', 1, 1, 'Key Features:\r\n\r\n🌱 Beginner-Friendly: Easy care, fast growth.\r\n\r\n💧 Low Maintenance: Only moderate watering needed.\r\n\r\n☀️ Light: Prefers bright indirect light but tolerates medium light.\r\n\r\n🌿 Air Purifying: Helps filter toxins from indoor air.\r\n\r\n🐾 ⚠️ Not Pet Friendly: Toxic to cats and dogs if ingested.\r\n\r\n🌴 Decor Value: Large tropical leaves  modern statement plant.\r\n\r\n\r\n🌱 Care Instructions:\r\n\r\nLight:\r\n\r\nPrefers bright, indirect sunlight.\r\n\r\nCan tolerate medium light but grows slower.\r\n\r\nAvoid direct harsh sun—it can scorch leaves.\r\n\r\nWatering:\r\n\r\nWater when the top 2–3 inches of soil are dry.\r\n\r\nReduce watering in winter.\r\n\r\nOverwatering causes yellowing leaves.\r\n\r\nSoil:\r\n\r\nUse a well-draining, rich potting mix.\r\n\r\nA mix of peat, perlite, and orchid bark works well.\r\n\r\nTemperature & Humidity:\r\n\r\nThrives in 18–27°C (65–80°F).\r\n\r\nLoves high humidity—mist leaves or use a humidifier.\r\n\r\nFertilizer:\r\n\r\nFeed once a month during spring & summer with a balanced liquid fertilizer.\r\n\r\nNo need in winter when growth slows.\r\n\r\nRepotting:\r\n\r\nRepot every 1–2 years as it grows quickly.\r\n\r\nUse a sturdy pot, as Monsteras get heavy.\r\n\r\nPruning & Training:\r\n\r\nPrune to remove yellow leaves or control size.\r\n\r\nProvide a moss pole or trellis—Monsteras love to climb!\r\n\r\nPropagation:\r\n\r\nEasy via stem cuttings with a node.\r\n\r\nRoot in water or directly in soil.'),
(8, 'Syngonium', '', 3, 1, 150.00, 'img/products/arrowhead.jpg', 1, 1, ''),
(9, 'Areca Palm', 'The Areca Palm, also called the Butterfly Palm or Golden Cane Palm, is a popular indoor plant known for its graceful, feathery fronds and tropical charm. Its arching leaves bring vibrant greenery and elegance to living spaces, offices, and indoor gardens.\r\n\r\nIt’s beginner-friendly, low-maintenance, and also acts as a natural air purifier, filtering indoor air while creating a calming, lush environment.', 6, 4, 700.00, 'img/products/areca.jpg', 1, 1, '🌱 Care Instructions:\r\n\r\nLight:\r\n\r\nThrives in bright, indirect sunlight.\r\n\r\nCan tolerate partial shade indoors.\r\n\r\nAvoid direct harsh sunlight, which can scorch leaves.\r\n\r\nWatering:\r\n\r\nKeep the soil consistently moist, but not waterlogged.\r\n\r\nWater when the top 2–3 cm (1 inch) of soil feels dry.\r\n\r\nReduce watering slightly in winter.\r\n\r\nSoil:\r\n\r\nUse a well-draining potting mix rich in organic matter.\r\n\r\nA mix of peat, sand, and perlite works well.\r\n\r\nTemperature & Humidity:\r\n\r\nIdeal range: 18–26°C (65–80°F).\r\n\r\nLoves high humidity; mist leaves occasionally or use a humidifier.\r\n\r\nFertilizer:\r\n\r\nFeed once a month during spring and summer with a balanced liquid fertilizer.\r\n\r\nReduce fertilization in fall/winter.\r\n\r\nRepotting:\r\n\r\nRepot every 2–3 years or when the plant outgrows its container.\r\n\r\nChoose a slightly larger pot with good drainage.\r\n\r\nPruning & Maintenance:\r\n\r\nRemove yellowing or dead fronds to maintain a healthy appearance.\r\n\r\nWipe leaves occasionally to remove dust and enhance photosynthesis.'),
(10, 'Chinese Money Plant', '', 8, 4, 800.00, 'img/products/chinese.jpg', 1, 1, ''),
(11, 'Echeveria', 'Perfect for small indoor spaces, desks, and windowsills.', 5, 4, 800.00, 'img/products/echeveria.jpg', 2, 1, 'Light: Bright, indirect sunlight; some direct sun is okay.\r\n\r\nWater: Water only when top soil is dry (about every 1-2 weeks).\r\n\r\nSoil: Well-draining succulent or cactus mix.\r\n\r\nHumidity: Low to moderate humidity.'),
(12, 'Pachyphytum', 'Pachyphytum, often called Moonstones, is a beautiful succulent with plump, pastel-colored leaves that look almost like smooth pebbles. Its unique chubby leaves come in shades of blue-green, pink, or lavender, making it a striking decorative plant.\r\n\r\nThis plant is beginner-friendly, low maintenance, and thrives in bright indirect light or gentle direct sunlight. Like most succulents, it requires very little water, making it perfect for busy plant parents.', 7, 3, 750.00, 'img/products/succu1.jpg', 2, 1, 'Key Features:\r\n\r\n🌱 Beginner-Friendly: Easy to care for with minimal effort.\r\n\r\n💧 Low Maintenance: Water sparingly.\r\n\r\n☀️ Light: Loves bright indirect light; can handle gentle morning sun.\r\n\r\n🐾 ⚠️ Not Pet Friendly: May be toxic if ingested by cats/dogs.\r\n\r\n🎨 Unique Look: Pebble-like pastel leaves add a rare, artistic charm.\r\n\r\n\r\n\r\n🌱 Care Instructions:\r\n\r\nLight:\r\n\r\nBest in bright indirect light or partial direct sunlight.\r\n\r\nA few hours of morning sun helps keep leaves colorful and plump.\r\n\r\nAvoid harsh afternoon sun to prevent leaf burn.\r\n\r\nWatering:\r\n\r\nFollow the “soak and dry” method: water thoroughly, then allow soil to dry completely.\r\n\r\nWater every 2–3 weeks in summer; once a month in winter.\r\n\r\nOverwatering can cause leaves to drop or become mushy.\r\n\r\nSoil:\r\n\r\nUse well-draining succulent/cactus mix.\r\n\r\nAdd perlite or coarse sand for extra drainage.\r\n\r\nTemperature & Humidity:\r\n\r\nThrives in 18–26°C (65–80°F).\r\n\r\nNot frost tolerant—bring indoors if temperature drops below 10°C (50°F).\r\n\r\nFertilizer:\r\n\r\nFeed with a diluted succulent fertilizer once a month during spring & summer.\r\n\r\nDo not fertilize in fall/winter when growth slows.\r\n\r\nRepotting:\r\n\r\nRepot every 2–3 years, preferably in spring.\r\n\r\nChoose a shallow, wide pot with drainage holes.\r\n\r\nPropagation:\r\n\r\nVery easy to propagate by leaf cuttings or stem cuttings.\r\n\r\nLet cuttings callous for a day before planting.'),
(13, 'Jelly Bean', 'The Jelly Bean Plant, also called Pork and Beans or Christmas Cheer, is a delightful succulent with small, plump leaves shaped like jelly beans. The leaves are usually green but turn red at the tips when exposed to bright sunlight, giving the plant a colorful, playful look.\r\n\r\nIt’s a beginner-friendly, low-maintenance succulent perfect for sunny windowsills, succulent arrangements, or decorative planters. With minimal watering needs, it’s ideal for busy plant parents who want a cheerful, hardy plant.', 4, 4, 350.00, 'img/products/jellybean.jpg', 2, 1, 'Key Features:\r\n\r\n🌱 Beginner-Friendly: Very easy to grow and maintain.\r\n\r\n💧 Low Maintenance: Needs little water.\r\n\r\n☀️ Light: Thrives in bright light, loves a few hours of direct sun.\r\n\r\n🎨 Colorful: Leaves turn red under strong sunlight.\r\n\r\n🐾 ⚠️ Not Pet Friendly: Toxic to cats/dogs if ingested.\r\n\r\n🌿 Decor: Perfect for windowsills, succulent gardens, and mixed planters.\r\n\r\n\r\n\r\n🌱 Care Instructions:\r\n\r\nLight:\r\n\r\nPrefers bright indirect light with a few hours of direct morning sun.\r\n\r\nMore sunlight = redder leaf tips.\r\n\r\nAvoid long hours of harsh afternoon sun indoors (can scorch leaves).\r\n\r\nWatering:\r\n\r\nUse the soak and dry method—water thoroughly, then let soil dry completely.\r\n\r\nWater every 2–3 weeks in spring/summer; once a month in winter.\r\n\r\nOverwatering can cause leaf drop or rot.\r\n\r\nSoil:\r\n\r\nUse a well-draining succulent/cactus mix.\r\n\r\nAdd perlite or sand for extra drainage.\r\n\r\nTemperature & Humidity:\r\n\r\nIdeal range: 18–26°C (65–80°F).\r\n\r\nNot frost tolerant—protect from cold below 10°C (50°F).\r\n\r\nFertilizer:\r\n\r\nFeed once a month in growing season with a diluted succulent fertilizer.\r\n\r\nNo feeding in winter.\r\n\r\nRepotting:\r\n\r\nRepot every 2–3 years or when the plant outgrows its pot.\r\n\r\nBe gentle—leaves detach easily.\r\n\r\nPropagation:\r\n\r\nVery easy! Simply plant fallen leaves or stem cuttings in dry soil.\r\n\r\nNew roots and plants will sprout quickly.'),
(14, 'Pink Moonstone', 'The Pink Moonstone is a succulent with plump, pastel-pink leaves shaped like smooth stones, giving it a dreamy, whimsical appearance. Its delicate, soft color and chubby leaves make it a favorite for succulent arrangements, indoor gardens, or as a standalone decorative plant.\r\n\r\nIt’s beginner-friendly, low maintenance, and thrives in bright indirect light. Like most succulents, it requires minimal watering and is ideal for plant enthusiasts who want a low-effort yet beautiful plant.', 1, 0, 700.00, 'img/products/pink.jpg', 2, 1, 'Key Features:\r\n\r\n🌱 Beginner-Friendly: Easy to care for and maintain.\r\n\r\n💧 Low Maintenance: Needs infrequent watering.\r\n\r\n☀️ Light: Prefers bright indirect light; tolerates gentle morning sun.\r\n\r\n🎨 Decorative: Pastel pink, chubby leaves for aesthetic appeal.\r\n\r\n🐾 ⚠️ Not Pet Friendly: Toxic if ingested.\r\n\r\n🌿 Versatile: Perfect for pots, terrariums, or succulent gardens.\r\n\r\n\r\n🌱 Care Instructions:\r\n\r\nLight:\r\n\r\nThrives in bright indirect light.\r\n\r\nA few hours of morning sun enhances its pink tones.\r\n\r\nAvoid long periods of harsh afternoon sun indoors.\r\n\r\nWatering:\r\n\r\nFollow the “soak and dry” method: water thoroughly, then allow soil to dry completely.\r\n\r\nWater every 2–3 weeks in summer; once a month in winter.\r\n\r\nOverwatering can cause leaves to drop or rot.\r\n\r\nSoil:\r\n\r\nUse well-draining succulent/cactus soil.\r\n\r\nAdding perlite or coarse sand improves drainage.\r\n\r\nTemperature & Humidity:\r\n\r\nIdeal range: 18–26°C (65–80°F).\r\n\r\nProtect from frost; not cold-hardy.\r\n\r\nFertilizer:\r\n\r\nFeed once a month during spring and summer with a diluted succulent fertilizer.\r\n\r\nSkip fertilizing in fall/winter.\r\n\r\nRepotting:\r\n\r\nRepot every 2–3 years in spring, when roots need more space.\r\n\r\nChoose a shallow pot with drainage holes.\r\n\r\nPropagation:\r\n\r\nEasy to propagate from leaves or stem cuttings.\r\n\r\nAllow cuttings to callous for a day before planting.'),
(15, 'Gollum Jade', 'The Gollum Jade, a unique variety of the classic Jade Plant, is a striking succulent with long, tubular, trumpet-shaped leaves that resemble the fingers of the character Gollum from The Lord of the Rings. Its unusual, glossy green foliage with red tips makes it a standout choice for collectors and succulent lovers.\r\n\r\nThis plant is beginner-friendly, low maintenance, and symbolizes prosperity and good luck, making it a popular choice for homes, offices, and gifts. It thrives in bright indirect light or partial sun, requires little water, and can live for decades with proper care.', 10, 4, 200.00, 'img/products/gollum.jpg', 2, 1, 'Key Features:\r\n\r\n🌱 Beginner-Friendly: Very easy to grow and maintain.\r\n\r\n💧 Low Maintenance: Needs little water.\r\n\r\n☀️ Light: Thrives in bright light, loves a few hours of direct sun.\r\n\r\n🎨 Colorful: Leaves turn red under strong sunlight.\r\n\r\n🐾 ⚠️ Not Pet Friendly: Toxic to cats/dogs if ingested.\r\n\r\n🌿 Decor: Perfect for windowsills, succulent gardens, and mixed planters.\r\n\r\n\r\n\r\n🌱 Care Instructions:\r\n\r\nLight:\r\n\r\nPrefers bright indirect light with a few hours of direct morning sun.\r\n\r\nMore sunlight = redder leaf tips.\r\n\r\nAvoid long hours of harsh afternoon sun indoors (can scorch leaves).\r\n\r\nWatering:\r\n\r\nUse the soak and dry method—water thoroughly, then let soil dry completely.\r\n\r\nWater every 2–3 weeks in spring/summer; once a month in winter.\r\n\r\nOverwatering can cause leaf drop or rot.\r\n\r\nSoil:\r\n\r\nUse a well-draining succulent/cactus mix.\r\n\r\nAdd perlite or sand for extra drainage.\r\n\r\nTemperature & Humidity:\r\n\r\nIdeal range: 18–26°C (65–80°F).\r\n\r\nNot frost tolerant—protect from cold below 10°C (50°F).\r\n\r\nFertilizer:\r\n\r\nFeed once a month in growing season with a diluted succulent fertilizer.\r\n\r\nNo feeding in winter.\r\n\r\nRepotting:\r\n\r\nRepot every 2–3 years or when the plant outgrows its pot.\r\n\r\nBe gentle—leaves detach easily.\r\n\r\nPropagation:\r\n\r\nVery easy! Simply plant fallen leaves or stem cuttings in dry soil.\r\n\r\nNew roots and plants will sprout quickly.'),
(16, 'Ghost Plant', '', 2, 0, 350.00, 'img/products/ghost.jpg', 2, 1, ''),
(17, 'Elephant Bush Jade', 'Purify the air by removing toxins', 5, 5, 300.00, 'img/products/brush.jpg', 2, 1, 'Type: Succulent\r\nLight: Bright indirect sunlight (can tolerate some direct sun)\r\nWatering: Low — allow the soil to dry completely between waterings\r\nSoil: Well-draining cactus/succulent mix\r\nGrowth: Slow-growing, tree-like shape\r\nSize: Can grow 2–3 feet indoors over several years'),
(18, 'Jade Plant', '', 5, 5, 350.00, 'img/products/jade.jpg', 2, 1, ''),
(19, 'Burro Tail', '', 2, 0, 600.00, 'img/products/burro.jpg', 2, 1, ''),
(20, 'String of Pearls', 'The String of Pearls is a unique trailing succulent with small, round, bead-like leaves that resemble a necklace of pearls. Its elegant cascading vines make it a perfect hanging plant, ideal for shelves, planters, or terrariums.\r\n\r\nIt’s beginner-friendly, low maintenance, and thrives in bright indirect light. Its quirky appearance adds a modern, decorative touch to any indoor space.', 8, 4, 500.00, 'img/products/string.jpg', 2, 1, '🌱 Care Instructions:\r\n\r\nLight:\r\n\r\nThrives in bright indirect sunlight.\r\n\r\nCan tolerate a few hours of direct morning sun.\r\n\r\nAvoid harsh afternoon sun which can scorch leaves.\r\n\r\nWatering:\r\n\r\nWater sparingly using the soak-and-dry method: water thoroughly, then let soil dry completely.\r\n\r\nTypically every 2–3 weeks in summer; less in winter.\r\n\r\nOverwatering causes the pearls to shrivel or rot.\r\n\r\nSoil:\r\n\r\nUse well-draining succulent or cactus soil.\r\n\r\nAdding perlite or sand improves drainage.\r\n\r\nFertilizer:\r\n\r\nFeed once a month during spring and summer with a diluted succulent fertilizer.\r\n\r\nDo not fertilize in winter.\r\n\r\nRepotting:\r\n\r\nRepot every 2–3 years or when the soil is depleted.\r\n\r\nUse a shallow pot to allow trailing vines to cascade.\r\n\r\nPropagation:\r\n\r\nVery easy via cuttings.\r\n\r\nCut a strand, let it dry for a day, and plant in dry soil. Roots develop quickly.'),
(21, 'Donkey Tail', '', 5, 5, 550.00, 'img/products/donkeytail.jpg', 2, 1, ''),
(22, 'Elephant Brush Jade Bonsai', 'The Elephant Brush Jade Bonsai is a striking succulent with thick, fleshy leaves and unique, brush-like flowers that bloom in vibrant red clusters, resembling an elephant’s brush. Its bonsai-like growth makes it a perfect indoor decorative plant, adding a sculptural and exotic touch to any space.\r\n\r\nIt’s beginner-friendly, low maintenance, and thrives in bright indirect sunlight or partial direct sunlight. This bonsai is ideal for plant enthusiasts who want a low-care, long-living plant that also serves as a conversation starter.', 5, 5, 1350.00, 'img/products/elephant brush jade bonsai.jpg', 3, 1, '🌱 Care Instructions:\r\n\r\nLight:\r\n\r\nThrives in bright indirect light, can tolerate a few hours of morning sun.\r\n\r\nAvoid prolonged harsh afternoon sun indoors.\r\n\r\nWatering:\r\n\r\nFollow the soak-and-dry method: water thoroughly and allow soil to dry completely before the next watering.\r\n\r\nWater every 2–3 weeks in summer; reduce watering in winter.\r\n\r\nOverwatering may cause root rot.\r\n\r\nSoil:\r\n\r\nUse a well-draining succulent or cactus mix.\r\n\r\nAdding sand or perlite improves drainage.\r\n\r\nTemperature & Humidity:\r\n\r\nIdeal indoor range: 18–26°C (65–80°F).\r\n\r\nProtect from frost; sensitive to cold below 10°C (50°F).\r\n\r\nFertilizer:\r\n\r\nFeed once a month in growing season with a diluted succulent fertilizer.\r\n\r\nSkip fertilization in winter.\r\n\r\nRepotting:\r\n\r\nRepot every 2–3 years in spring.\r\n\r\nChoose a shallow pot with drainage for bonsai aesthetics.\r\n\r\nPruning & Styling:\r\n\r\nPrune to shape the bonsai or encourage compact growth.\r\n\r\nRemove dead leaves or flowers to keep the plant healthy.\r\n\r\nPropagation:\r\n\r\nCan be propagated via stem cuttings.\r\n\r\nAllow cuttings to dry and callous before planting in soil.'),
(23, 'Gollum Jade Bonsai', 'The Gollum Jade Bonsai is a miniature, bonsai-style version of the popular Gollum Jade succulent. Its tubular, trumpet-shaped leaves resemble the fingers of Gollum from The Lord of the Rings, giving it a quirky, sculptural appearance. With a bonsai form, it’s perfect for desks, windowsills, or decorative corners.\r\n\r\nIt’s beginner-friendly, low maintenance, and symbolizes prosperity and good luck. Thriving in bright indirect light, it’s an ideal plant for those who want a low-care, stylish bonsai indoors.', 1, 0, 1200.00, 'img/products/gollum jade bonsai.jpg', 3, 1, '🌱 Care Instructions:\r\n\r\nLight:\r\n\r\nPlace in bright indirect light; 3–4 hours of morning sun is ideal.\r\n\r\nAvoid harsh afternoon sun indoors.\r\n\r\nWatering:\r\n\r\nUse the soak-and-dry method: water thoroughly, then let the soil dry completely.\r\n\r\nWater every 2–3 weeks in summer; once a month in winter.\r\n\r\nOverwatering can lead to root rot.\r\n\r\nSoil:\r\n\r\nUse a well-draining succulent/cactus mix.\r\n\r\nAdd perlite or sand for extra drainage.\r\n\r\nTemperature & Humidity:\r\n\r\nIdeal range: 15–26°C (60–80°F).\r\n\r\nProtect from frost; sensitive to freezing temperatures.\r\n\r\nFertilizer:\r\n\r\nFeed with succulent fertilizer every 4–6 weeks during spring and summer.\r\n\r\nNo fertilization in fall/winter.\r\n\r\nRepotting:\r\n\r\nRepot every 2–3 years, preferably in spring.\r\n\r\nUse a slightly heavier pot to stabilize its bonsai structure.\r\n\r\nPruning & Styling:\r\n\r\nPrune to shape the bonsai or encourage branching.\r\n\r\nRemove dead or shriveled leaves to maintain appearance.\r\n\r\nPropagation:\r\n\r\nPropagate via stem or leaf cuttings.\r\n\r\nAllow cuttings to callous for a day before planting.'),
(24, 'Jade Bonsai', 'The Jade Bonsai is a miniature, artistic version of the classic Jade Plant. Its thick, fleshy leaves and sturdy, bonsai-style trunk make it a stunning indoor decorative plant. Known as a symbol of prosperity and good luck, it’s perfect for homes, offices, or as a thoughtful gift.\r\n\r\nIt’s beginner-friendly, low maintenance, and thrives in bright indirect light, making it ideal for plant lovers who want a low-effort but elegant bonsai.', 3, 3, 1100.00, 'img/products/jade bonsai.jpg', 3, 1, '🌱 Care Instructions:\r\n\r\nLight:\r\n\r\nPlace in bright indirect light, ideally near a sunny window.\r\n\r\nA few hours of direct morning sun helps maintain healthy growth.\r\n\r\nAvoid harsh afternoon sun indoors.\r\n\r\nWatering:\r\n\r\nFollow the soak-and-dry method: water thoroughly, then let the soil dry completely.\r\n\r\nWater every 2–3 weeks in summer; once a month in winter.\r\n\r\nOverwatering may cause root rot.\r\n\r\nSoil:\r\n\r\nUse a well-draining succulent/cactus mix.\r\n\r\nAdd sand or perlite for extra drainage.\r\n\r\nTemperature & Humidity:\r\n\r\nIdeal range: 15–26°C (60–80°F).\r\n\r\nProtect from frost and cold drafts.\r\n\r\nFertilizer:\r\n\r\nFeed with a succulent fertilizer every 4–6 weeks during spring and summer.\r\n\r\nNo fertilizer in fall/winter.\r\n\r\nRepotting:\r\n\r\nRepot every 2–3 years, preferably in spring.\r\n\r\nUse a slightly heavier pot to maintain bonsai stability.\r\n\r\nPruning & Styling:\r\n\r\nPrune to shape the bonsai and encourage branching.\r\n\r\nRemove any dead or shriveled leaves to keep it healthy and attractive.\r\n\r\nPropagation:\r\n\r\nEasily propagated via stem or leaf cuttings.\r\n\r\nAllow cuttings to callous for a day before planting.'),
(25, 'Hanging String of Pearls', 'The String of Pearls is a unique trailing succulent with small, round, bead-like leaves that resemble a necklace of pearls. Its elegant cascading vines make it a perfect hanging plant, ideal for shelves, planters, or terrariums.\r\n\r\nIt’s beginner-friendly, low maintenance, and thrives in bright indirect light. Its quirky appearance adds a modern, decorative touch to any indoor space.', 8, 4, 600.00, 'img/products/string.jpg', 4, 1, '🌱 Care Instructions:\r\n\r\nLight:\r\n\r\nThrives in bright indirect sunlight.\r\n\r\nCan tolerate a few hours of direct morning sun.\r\n\r\nAvoid harsh afternoon sun which can scorch leaves.\r\n\r\nWatering:\r\n\r\nWater sparingly using the soak-and-dry method: water thoroughly, then let soil dry completely.\r\n\r\nTypically every 2–3 weeks in summer; less in winter.\r\n\r\nOverwatering causes the pearls to shrivel or rot.\r\n\r\nSoil:\r\n\r\nUse well-draining succulent or cactus soil.\r\n\r\nAdding perlite or sand improves drainage.\r\n\r\nFertilizer:\r\n\r\nFeed once a month during spring and summer with a diluted succulent fertilizer.\r\n\r\nDo not fertilize in winter.\r\n\r\nRepotting:\r\n\r\nRepot every 2–3 years or when the soil is depleted.\r\n\r\nUse a shallow pot to allow trailing vines to cascade.\r\n\r\nPropagation:\r\n\r\nVery easy via cuttings.\r\n\r\nCut a strand, let it dry for a day, and plant in dry soil. Roots develop quickly.'),
(26, 'String of Hearts', 'The String of Hearts is a delicate trailing vine with tiny, heart-shaped leaves that often have a silver marbled pattern. Its slender, cascading stems make it perfect for hanging baskets, shelves, or terrariums, adding a romantic and whimsical touch to any indoor space.\r\n\r\nIt’s beginner-friendly, low maintenance, and thrives in bright indirect light. Its trailing growth habit and graceful appearance make it a favorite for plant lovers who want a low-effort, high-impact decorative plant.', 2, 0, 800.00, 'img/products/heart.jpg', 4, 1, '🌱 Care Instructions:\r\n\r\nLight:\r\n\r\nThrives in bright indirect sunlight.\r\n\r\nCan tolerate a few hours of direct morning sun.\r\n\r\nAvoid harsh afternoon sun, which can scorch the leaves.\r\n\r\nWatering:\r\n\r\nWater sparingly using the soak-and-dry method: water thoroughly, then let soil dry completely.\r\n\r\nTypically every 2–3 weeks; less in winter.\r\n\r\nOverwatering can lead to root rot or wilted stems.\r\n\r\nSoil:\r\n\r\nUse well-draining succulent or cactus soil.\r\n\r\nMixing in perlite or coarse sand improves drainage.\r\n\r\n\r\nFertilizer:\r\n\r\nFeed once a month during spring and summer with a diluted balanced liquid fertilizer.\r\n\r\nSkip fertilizing in fall/winter.\r\n\r\nRepotting:\r\n\r\nRepot every 2–3 years or when soil quality declines.\r\n\r\nUse a shallow hanging pot to allow vines to trail gracefully.\r\n\r\nPropagation:\r\n\r\nEasily propagated via cuttings or tuber division.\r\n\r\nCuttings root quickly in soil or water.'),
(27, 'Golden Pothos(Money Plant)', 'Golden Pothos, also known as Devil’s Ivy, is one of the most popular indoor plants thanks to its stunning heart-shaped leaves streaked with golden-yellow variegation. It’s considered a top beginner-friendly houseplant because it’s almost impossible to kill, tolerates a wide range of light conditions, and grows quickly with minimal care.\r\n\r\nGolden Pothos is also an excellent air purifier, removing toxins like formaldehyde and benzene from the air. Its trailing vines make it perfect for hanging baskets, shelves, or climbing trellises—instantly bringing lush greenery into your space.', 10, 5, 350.00, 'img/products/money.jpg', 4, 1, 'Key Features:\r\n\r\n🌱 Beginner-Friendly: Thrives even with minimal care.\r\n\r\n💧 Low Maintenance: Needs occasional watering.\r\n\r\n🌑 Light: Grows in low to bright indirect light (very adaptable).\r\n\r\n🌿 Air Purifying: Cleans indoor air of common toxins.\r\n\r\n🐾 ⚠️ Not Pet Friendly: Toxic to cats and dogs if ingested.\r\n\r\n🌱 Versatile Growth: Can trail, climb, or grow in water.\r\n\r\n\r\n\r\n🌱 Care Instructions:\r\n\r\nLight:\r\n\r\nBest in bright, indirect light, but can survive in low light.\r\n\r\nAvoid harsh direct sun—it may scorch the leaves.\r\n\r\nWatering:\r\n\r\nWater when the top 2–3 cm (1 inch) of soil feels dry.\r\n\r\nBe careful not to overwater—yellowing leaves can be a sign of too much water.\r\n\r\nTolerates occasional missed waterings.\r\n\r\nSoil:\r\n\r\nUse a well-draining potting mix.\r\n\r\nA peat-based mix with perlite works well.\r\n\r\nTemperature & Humidity:\r\n\r\nThrives in 18–30°C (65–85°F).\r\n\r\nTolerates average household humidity, but enjoys occasional misting.\r\n\r\nFertilizer:\r\n\r\nFeed once a month in spring and summer with a balanced liquid fertilizer.\r\n\r\nNo need to fertilize in winter.\r\n\r\nRepotting:\r\n\r\nRepot every 1–2 years to refresh soil and give roots more space.\r\n\r\nPruning & Training:\r\n\r\nTrim back vines to encourage bushier growth.\r\n\r\nCan be trained to climb on poles or trellises, or left trailing.\r\n\r\nPropagation:\r\n\r\nExtremely easy—just place stem cuttings in water or soil, and they’ll root quickly.'),
(28, 'Turtle Vine', 'The Turtle Vine, also known as Creeping Inch Plant, is a low-growing trailing succulent with small, oval, succulent-like leaves. Its lush, vibrant green vines make it perfect for hanging baskets, terrariums, or as ground cover in pots.\r\n\r\nIt’s beginner-friendly, low maintenance, and thrives in bright indirect light, making it an ideal choice for indoor gardeners who want a compact, decorative trailing plant.', 30, 20, 450.00, 'img/products/turtle.jpg', 4, 1, '🌱 Care Instructions:\r\n\r\nLight:\r\n\r\nThrives in bright indirect light.\r\n\r\nCan tolerate some morning sun.\r\n\r\nAvoid harsh afternoon sun, which may scorch leaves.\r\n\r\nWatering:\r\n\r\nWater when the top 2 cm (1 inch) of soil feels dry.\r\n\r\nKeep soil lightly moist; do not let it become soggy.\r\n\r\nReduce watering in winter.\r\n\r\nSoil:\r\n\r\nUse a well-draining potting mix, ideally a mix for succulents or indoor plants.\r\n\r\nAdding perlite improves drainage.\r\n\r\n\r\nFertilizer:\r\n\r\nFeed once a month during spring and summer with a diluted balanced liquid fertilizer.\r\n\r\nSkip fertilization in fall/winter.\r\n\r\nRepotting:\r\n\r\nRepot every 2–3 years or when the plant outgrows its container.\r\n\r\nChoose a shallow container for tabletop growth or a hanging pot for trailing effect.\r\n\r\nPropagation:\r\n\r\nEasily propagated via stem cuttings.\r\n\r\nCuttings root quickly in soil or water.'),
(29, 'Hanging Christmas Cactus', 'The Christmas Cactus is a popular holiday succulent known for its bright, tubular flowers that bloom in shades of red, pink, white, or purple, typically around Christmas time. Its flat, segmented leaves create a cascading effect, making it perfect for hanging baskets, shelves, or tabletop displays.\r\n\r\nIt’s beginner-friendly, low maintenance, and thrives in bright indirect light, making it ideal for indoor environments. Besides its festive blooms, it’s also pet-friendly, adding both beauty and safety to your home.', 5, 4, 500.00, 'img/products/christmascactus.jpg', 4, 1, '🌱 Care Instructions:\r\n\r\nLight:\r\n\r\nThrives in bright indirect light.\r\n\r\nAvoid direct sunlight, which can scorch the leaves.\r\n\r\nWatering:\r\n\r\nWater when the top 1–2 cm (0.5–1 inch) of soil feels dry.\r\n\r\nKeep soil evenly moist during growth and blooming periods.\r\n\r\nReduce watering after blooming to encourage dormancy.\r\n\r\nSoil:\r\n\r\nUse a well-draining potting mix, ideally for succulents or cacti.\r\n\r\nAdding perlite helps prevent waterlogging.\r\n\r\nTemperature & Humidity:\r\n\r\nIdeal range: 18–24°C (65–75°F).\r\n\r\nPrefers moderate humidity; occasional misting helps in dry indoor environments.\r\n\r\nAvoid cold drafts and sudden temperature changes.\r\n\r\nFertilizer:\r\n\r\nFeed every 2–4 weeks during the growing season (spring and summer) with a diluted balanced fertilizer.\r\n\r\nStop fertilizing during fall and winter dormancy.\r\n\r\nRepotting:\r\n\r\nRepot every 2–3 years after flowering or when the plant outgrows its container.\r\n\r\nUse a slightly larger pot with drainage holes.\r\n\r\nPruning & Maintenance:\r\n\r\nPrune after blooming to maintain shape and encourage branching.\r\n\r\nRemove any dead or shriveled segments.\r\n\r\nPropagation:\r\n\r\nEasily propagated from leaf or stem segments.\r\n\r\nLet cuttings dry for a few hours before planting in soil.'),
(30, 'Hanging Burro Tail', '', 2, 0, 600.00, 'img/products/burro.jpg', 4, 1, ''),
(31, 'String of Dolphins', '', 1, 0, 350.00, 'img/products/dolphin.jpg', 4, 1, ''),
(33, 'Hanging Donkey Tail', '', 4, 4, 550.00, 'img/products/donkeytail.jpg', 4, 1, ''),
(34, 'Barrel Cactus', '', 5, 4, 450.00, 'img/products/barrel.jpg', 5, 1, ''),
(35, 'Monkey Tail Cactus', 'The Monkey Tail Cactus is a charming, cascading succulent with long, fuzzy, tail-like stems that give it a playful, tropical vibe. It’s beginner-friendly, low maintenance, and can thrive in bright indirect light or partial sunlight. This cactus is pet-safe and ideal for indoor spaces or hanging planters, making it perfect for homes, offices, or as a decorative centerpiece. It produces bright pink or red tubular flowers in summer, adding a splash of color to your space.\r\n\r\nKey Features:\r\n\r\n🌱 Beginner-Friendly: Easy to grow and maintain.\r\n\r\n💧 Low Maintenance: Minimal watering needs.\r\n\r\n☀️ Light: Prefers bright indirect sunlight, can tolerate partial sun.\r\n\r\n🐾 Pet Friendly: Safe for cats and dogs.\r\n\r\n🌿 Air Purifying: Adds to cleaner indoor air.\r\n\r\n🎍 Decor: Perfect for shelves, hanging pots, or terrariums.', 1, 0, 250.00, 'img/products/1755527165_monkeytail.jpg', 5, 1, '1. Light:\r\nPlace in bright, indirect sunlight or near a window with filtered light. Can tolerate partial direct sun, but avoid harsh afternoon sun to prevent sunburn.\r\n\r\n2. Watering:\r\nWater sparingly, about once every 2–3 weeks during growing season (spring & summer). Reduce watering in winter; allow soil to dry completely between waterings. Avoid overwatering—it can cause root rot.\r\n\r\n3. Soil:\r\nUse well-draining cactus or succulent soil. Mix with sand or perlite for extra drainage.\r\n\r\n4. Fertilizer:\r\nFeed once a month in growing season with a cactus/succulent fertilizer. Skip feeding in winter.\r\n\r\n5. Repotting:\r\nRepot every 2–3 years in a slightly larger pot. Be careful of spines when handling.\r\n\r\n6. Pruning & Support:\r\nTrim damaged stems if needed. Can grow long and trailing—ideal for hanging baskets.'),
(36, 'Bunny Ear Cactus', '', 1, 0, 650.00, 'img/products/bunny.jpg', 5, 1, ''),
(37, 'Christmas Cactus', 'The Christmas Cactus (Schlumbergera bridgesii) is a beginner-friendly succulent that brightens any space with its vibrant winter blooms. It thrives in bright, indirect light and can tolerate low-light conditions, making it perfect for homes and offices. This plant is low-maintenance, pet-friendly, and helps slightly purify the air, adding a touch of greenery without extra effort. Its unique segmented stems and colorful flowers make it a festive, easy-to-care-for plant for beginners.', 5, 4, 500.00, 'img/products/1755532672_christmascactus.jpg', 5, 1, '1. Light: Bright indirect light. Too much direct sun can burn the leaves.\r\n\r\n2. Watering: Keep soil slightly moist during bloom; allow the top inch of soil to dry between waterings.\r\n\r\n\r\n3. Soil: Well-draining, cactus or succulent mix.\r\n\r\n4. Humidity: Likes higher humidity compared to desert cacti.\r\n\r\n5. Fertilizer: Feed monthly with a balanced liquid fertilizer during growth.'),
(38, 'Lucky Bamboo', 'Lucky Bamboo is a popular indoor plant symbolizing good fortune, prosperity, and positive energy. Its elegant stalks can be twisted or braided for decorative effect, making it perfect for desks, shelves, or as gifts.\r\n\r\nIt’s beginner-friendly, low maintenance, and can grow in water or soil, making it versatile for indoor setups. Its simple care and lucky symbolism make it a favorite for homes and offices alike.', 15, 14, 500.00, 'img/products/lucky.jpg', 6, 1, '🌱 Care Instructions (Water Cultivation):\r\n\r\nContainer & Water:\r\n\r\nUse a glass container with distilled or filtered water.\r\n\r\nKeep stalks partially submerged (1–2 inches of roots in water).\r\n\r\nChange water every 2–3 weeks to prevent algae.\r\n\r\nLight:\r\n\r\nBright indirect light is ideal.\r\n\r\nAvoid direct sunlight, which can scorch leaves.\r\n\r\nTemperature & Humidity:\r\n\r\nIdeal range: 18–25°C (65–77°F).\r\n\r\nPrefers moderate humidity; avoid cold drafts.\r\n\r\nFertilizer:\r\n\r\nUse liquid fertilizer for Lucky Bamboo or diluted houseplant fertilizer once a month.\r\n\r\nAvoid over-fertilizing in water.\r\n\r\nMaintenance:\r\n\r\nRemove any yellow or dead leaves.\r\n\r\nClean container to prevent buildup or algae.\r\n\r\n\r\n🌱 Care Instructions (Soil Cultivation):\r\n\r\nSoil:\r\n\r\nUse well-draining potting soil rich in organic matter.\r\n\r\nKeep soil lightly moist, not soggy.\r\n\r\nWatering:\r\n\r\nWater when the top 2–3 cm of soil feels dry.\r\n\r\nAvoid letting roots sit in standing water.\r\n\r\nLight:\r\n\r\nBright indirect light works best.\r\n\r\nCan tolerate moderate indoor light but grows slower in low light.\r\n\r\nTemperature & Humidity:\r\n\r\nIdeal: 18–25°C (65–77°F).\r\n\r\nLikes moderate humidity.\r\n\r\nFertilizer:\r\n\r\nFeed with diluted houseplant fertilizer every 4–6 weeks during the growing season.\r\n\r\nMaintenance:\r\n\r\nPrune stalks to control height and shape.\r\n\r\nRemove dead or yellow leaves promptly.'),
(39, 'Money Plant', '', 4, 3, 70.00, 'img/products/moneyp.jpg', 6, 1, ''),
(40, 'Peace Lily', '', 3, 3, 200.00, 'img/products/peace.jpg', 6, 1, ''),
(41, 'Rubber Plant', '', 3, 3, 350.00, 'img/products/rubberp.jpg', 6, 1, ''),
(42, 'Spider Plant', '', 13, 13, 20.00, 'img/products/spiderp.jpg', 6, 1, ''),
(43, 'Syngonium', '', 1, 0, 80.00, 'img/products/arrowh.jpg', 6, 1, ''),
(44, 'Chinese Money Plant', '', 3, 3, 50.00, 'img/products/chinesem.jpg', 6, 1, ''),
(45, 'Snake Plant', '', 9, 8, 50.00, 'img/products/snakep.jpg', 6, 1, ''),
(46, 'Ceramic Pot', 'Ceramic pots are durable, stylish containers perfect for indoor and outdoor plants. They come in various shapes, sizes, and colors, adding aesthetic value while supporting healthy plant growth. Their porous nature allows for proper airflow and drainage, making them suitable for succulents, indoor greenery, and decorative arrangements.\r\n\r\nCeramic pots are ideal for beginner gardeners because they are sturdy, easy to use, and visually appealing.', 2, 1, 800.00, 'img/products/ceramic.jpg', NULL, 2, '🌱 Usage & Care Instructions:\r\n\r\nDrainage:\r\n\r\nUse pots with drainage holes to prevent root rot.\r\n\r\nIf no holes, add a layer of pebbles or gravel at the bottom.\r\n\r\nSoil:\r\n\r\nUse well-draining potting mix suitable for your plant type.\r\n\r\nSucculents and cacti need a sandy or cactus mix.\r\n\r\nWatering:\r\n\r\nAdjust according to plant type; ceramic pots retain moisture longer than plastic, so avoid overwatering.\r\n\r\nCleaning:\r\n\r\nWipe exterior to remove dust.\r\n\r\nWash interior when repotting to prevent salt or mineral buildup.\r\n\r\nPlacement:\r\n\r\nIdeal for indoor or shaded outdoor spots.\r\n\r\nCan be decorative on desks, shelves, or patios.\r\n\r\nTemperature & Humidity:\r\n\r\nCeramic pots handle most indoor temperatures well.\r\n\r\nAvoid freezing conditions for glazed pots with water inside to prevent cracking.'),
(47, 'Plastic Pot', 'Plastic pots are lightweight, versatile, and durable containers ideal for indoor and outdoor plants. They come in various colors, shapes, and sizes, making them perfect for both functional and decorative purposes. Plastic pots retain moisture longer than ceramic, making them ideal for plants that prefer consistently moist soil.\r\n\r\nThey are beginner-friendly, low-maintenance, and very easy to move or repot.', 30, 26, 40.00, 'img/products/plastic.jpg', NULL, 2, '🌱 Usage & Care Instructions:\r\n\r\nDrainage:\r\n\r\nUse pots with drainage holes to prevent waterlogging.\r\n\r\nIf no holes, add a layer of pebbles or gravel at the bottom.\r\n\r\nSoil:\r\n\r\nUse well-draining potting mix suitable for your plant type.\r\n\r\nSucculents, cacti, and tropical plants each have different soil preferences.\r\n\r\nWatering:\r\n\r\nPlastic retains water longer than ceramic, so adjust watering accordingly to avoid root rot.\r\n\r\nCleaning:\r\n\r\nWipe or rinse the pot when repotting or if dirt accumulates.\r\n\r\nDisinfect if reusing for different plants to prevent pests or diseases.\r\n\r\nPlacement:\r\n\r\nIdeal for indoor and outdoor plants.\r\n\r\nLightweight nature makes it easy to move around for optimal light.'),
(48, 'Terracotta Pot', 'Classic, reddish-brown clay pot made from natural baked earth.', 15, 10, 250.00, 'img/products/mud.jpg', NULL, 2, 'BENEFITS\r\n1. Terracotta is porous, which means it allows air and moisture to pass through the walls of the pot.\r\n2.Helps the soil dry out faster, making it ideal for plants that don’t like wet roots, such as succulents, cacti, and herbs.\r\n3.Made from natural clay, it\'s biodegradable and environmentally friendly.\r\n4.Looks great in both garden settings and indoor decor.');
INSERT INTO `products` (`p_id`, `name`, `description`, `quantity`, `available_quantity`, `price`, `image`, `collection_id`, `category_id`, `care_instructions`) VALUES
(49, 'Hanging Pot', 'A Hanging Pot is a container designed to be suspended from ceilings, walls, or hooks, allowing plants to hang freely in the air. It’s a great way to add greenery without taking up floor or shelf space.', 20, 19, 140.00, 'img/products/hanging.jpg', NULL, 2, 'Benefits of Hanging Pots:\r\n1.Perfect for small rooms or apartments where floor space is limited.\r\n2.Hanging plants can be placed closer to windows or light sources.\r\n3.Creates a natural, floating garden effect that enhances décor.\r\n4.Prevents accidental damage to plants or ingestion of toxic plants.\r\n\r\n Tips for Hanging Pots\r\n1.Make sure the hook or ceiling mount is secure and strong enough to hold the pot’s weight.\r\n2.Use pots with good drainage to avoid water damage where the pot hangs.\r\n3.Water carefully to prevent dripping onto floors or furniture.\r\n4.Choose lightweight pots (like plastic, resin, or fabric) to reduce strain on mounts.\r\n\r\n Common Plants for Hanging Pots\r\n.Spider Plant\r\n.Pothos\r\n.String of Pearls\r\n.Boston Fern\r\n.English Ivy\r\n.Boston Fern\r\n.Philodendron'),
(50, 'Vermicompost', 'Vermicompost is organic fertilizer made from decomposed plant material and earthworm castings. It’s rich in nutrients, beneficial microbes, and improves soil structure, making it ideal for all types of indoor and outdoor plants.\r\n\r\nIt’s beginner-friendly, eco-friendly, and provides a natural way to boost plant growth, enhance soil health, and increase flowering or fruiting.', 6, 4, 120.00, 'img/products/vermi.jpg', NULL, 3, '🌱 Usage & Application:\r\n\r\nIndoor Plants:\r\n\r\nMix 1–2 tablespoons per pot into the top 1–2 inches of soil.\r\n\r\nUse every 2–3 months for ongoing nutrition.\r\n\r\nOutdoor Plants & Garden:\r\n\r\nApply ¼–½ inch layer around the base of plants.\r\n\r\nWork gently into the soil without disturbing roots.\r\n\r\nSeedlings & Pots:\r\n\r\nBlend 10–20% vermicompost with potting soil for young plants.\r\n\r\nProvides nutrients and enhances germination.\r\n\r\nWatering:\r\n\r\nAfter applying, water lightly to help nutrients penetrate the soil.\r\n\r\nStorage:\r\n\r\nKeep in a cool, dry place.\r\n\r\nAvoid exposure to direct sunlight or excessive moisture.'),
(51, 'Perlite', 'Perlite is a lightweight, volcanic mineral used to improve soil aeration and drainage. It’s widely used in potting mixes, seed starting, and succulent/cactus cultivation. Perlite is inert, meaning it doesn’t add nutrients but enhances root growth by preventing soil compaction and improving water retention.\r\n\r\nIt’s beginner-friendly, easy to use, and essential for healthy, thriving plants.', 5, 4, 200.00, 'img/products/perlite.jpg', NULL, 3, '🌱 Usage & Application:\r\n\r\nSoil Amendment:\r\n\r\nMix 10–30% perlite into potting soil to improve aeration and drainage.\r\n\r\nSeed Starting:\r\n\r\nUse perlite with vermiculite or seed-starting mix for faster germination.\r\n\r\nSucculents & Cacti:\r\n\r\nMix 1:1 with cactus soil to prevent overwatering and ensure quick drainage.\r\n\r\nHydroponics & Propagation:\r\n\r\nCan be used alone as a propagation medium for cuttings.\r\n\r\nWatering:\r\n\r\nPerlite does not retain nutrients or water, so water plants according to their normal requirements.\r\n\r\nStorage:\r\n\r\nStore in a dry, cool place.\r\n\r\nKeep sealed to prevent dust accumulation.'),
(52, 'Cocopeat', 'Cocopeat, also known as coconut coir, is a natural, fibrous byproduct of coconut husks. It’s widely used as a soil amendment, seed starter, or potting medium. Cocopeat is excellent for water retention, aeration, and root development, making it ideal for indoor plants, vegetables, and ornamental plants.\r\n\r\nIt’s beginner-friendly, sustainable, and provides a lightweight, eco-friendly alternative to soil-based mixes.', 30, 30, 100.00, 'img/products/cocopeat.jpg', NULL, 3, '🌱 Usage & Application:\r\n\r\nPotting Mix:\r\n\r\nMix 30–50% cocopeat with soil or compost to improve water retention and aeration.\r\n\r\nSeed Starting:\r\n\r\nUse 100% cocopeat or mixed with perlite for germinating seeds.\r\n\r\nKeeps soil moist and prevents seedling drying.\r\n\r\nSucculent & Cactus Mix:\r\n\r\nBlend cocopeat with sand or perlite for well-draining succulent soil.\r\n\r\nHydroponics & Soilless Culture:\r\n\r\nCan be used as a hydroponic growing medium for vegetables and herbs.\r\n\r\nWatering:\r\n\r\nCocopeat retains water well, so water plants according to their needs.\r\n\r\nAvoid overwatering if combined with poorly draining soil.\r\n\r\nStorage:\r\n\r\nKeep in a cool, dry place.\r\n\r\nPre-soaked cocopeat should be allowed to drain before use.'),
(53, 'Neem Cake', 'Neem Cake is an organic fertilizer and soil amendment made from the byproduct of neem seeds after oil extraction. It’s rich in nutrients and contains natural pest-repelling properties, making it ideal for indoor plants, gardens, and potted plants. Neem Cake improves soil fertility, promotes plant growth, and protects plants from pests naturally.\r\n\r\nIt’s beginner-friendly, eco-friendly, and a great way to maintain healthy, chemical-free plants.', 5, 4, 180.00, 'img/products/neem.jpg', NULL, 3, 'How to Use Neem Cake\r\n\r\n1.As a base fertilizer:\r\nMix 250–500 grams per plant in soil or potting mix during planting.\r\n\r\n2.For potted plants:\r\nAdd 50–100 grams every month around the plant base and lightly mix into the soil.\r\n\r\n3.As a soil amendment:\r\nMix thoroughly into garden beds or vegetable plots before sowing or transplanting.'),
(54, 'Bone Meal', 'Bone Meal is an organic fertilizer made from finely ground animal bones. It’s rich in phosphorus and calcium, which help promote strong root growth, flowering, and fruiting. Ideal for potted plants, indoor plants, and garden beds, Bone Meal enhances soil fertility naturally without the use of chemicals.\r\n\r\nIt’s beginner-friendly, safe to use in moderation, and perfect for boosting plant health and productivity.', 1, 0, 120.00, 'img/products/bone.jpg', NULL, 3, '🌱 Usage & Application:\r\n\r\nIndoor & Potted Plants:\r\n\r\nMix 1–2 teaspoons per pot into the top 2–3 cm of soil.\r\n\r\nApply once every 2–3 months for ongoing nutrition.\r\n\r\nGarden Beds & Outdoor Plants:\r\n\r\nApply 50–100 g per plant around the base and gently mix into the soil.\r\n\r\nWorks best before planting or during early growth.\r\n\r\nWatering:\r\n\r\nWater lightly after application to help nutrients penetrate the soil.\r\n\r\nStorage:\r\n\r\nStore in a cool, dry place in an airtight container.'),
(56, 'Boston Fern', 'Ideal for Living room, bathroom, hanging baskets, offices', 10, 10, 300.00, 'img/products/bostonfern.jpg', 1, 1, '.Requires bright, indirect sunlight\r\n.Water when top 1 inch of soil is dry\r\n.Use rich, well-draining soil\r\n.Ideal mix: peat moss + perlite\r\n.Use a balanced liquid fertilizer\r\n.Repot once a year or when rootbound'),
(59, 'Variegated snake plant', 'Best for your bedroom', 2, 1, 800.00, 'img/products/snake.jpg', 1, 1, '.Tolerates low to bright indirect light\r\n.Water only when soil is completely dry\r\n.Ensure pot has drainage holes'),
(62, 'Sansevieria Trifasciata Snake Plant', 'best plant', 2, 2, 900.00, 'img/products/1751562130_Sansevieria trifasciata.jpg', 1, 1, 'Don\'t overwater'),
(63, 'Oxalis Triangularis', 'Can be both indoor and outdoor, but if you keep it indoor you need to follow care instructions', 2, 1, 350.00, 'img/products/1751563737_Oxalis Triangularis.jpg', 1, 1, '.Prefers bright, indirect light\r\n.Water when the top 1 inch of soil feels dry\r\n.Can tolerate drier air, but not ideal for very dry rooms\r\n.Use light, well-draining potting mix'),
(85, 'By pass pruners', 'Pruning Shears, also known as secateurs or garden scissors, are handheld tools used to trim and shape plants by cutting through stems and small branches. They’re essential for anyone caring for houseplants, succulents, bonsai, or garden plants.', 10, 9, 1200.00, 'img/products/1_pruning shears.jpg', NULL, 8, '1. Wipe blades after use (especially after cutting sap-heavy stems)\r\n\r\n2. Occasionally sharpen the blade\r\n\r\n3. Oil the pivot point to keep movement smooth\r\n\r\n4. Store in a dry place with the lock engaged'),
(86, 'Gloves', 'Gardening gloves are essential hand protection gear for gardeners of all levels. They help prevent cuts, scrapes, dirt, and blisters while handling soil, plants, or gardening tools. Gloves come in various materials, including cotton, latex, leather, or nitrile, each suited for different gardening tasks.\r\n\r\nPerfect for beginners and experienced gardeners, gloves make gardening safer, cleaner, and more comfortable.', 5, 5, 350.00, 'img/products/1_gloves.jpg', NULL, 8, '1. Hand wash or machine wash if the label allows\r\n\r\n2. Let them air dry fully before storing\r\n\r\n3. Store in a dry place to avoid mildew'),
(87, 'Spray Bottle', 'A Spray Bottle is a simple but essential tool for any plant lover, especially those caring for succulents, terrariums, or indoor plants. It allows you to gently mist water onto plants or soil without overwatering—perfect for delicate environments.', 10, 10, 150.00, 'img/products/1_spray bottle.jpg', NULL, 8, '1.Clean regularly to avoid mold buildup\r\n\r\n2. Use distilled water to prevent mineral stains\r\n\r\n3. Rinse after using any fertilizer or chemical mixture');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `cart`
--
ALTER TABLE `cart`
  ADD PRIMARY KEY (`cart_id`),
  ADD UNIQUE KEY `U_id` (`U_id`,`p_id`),
  ADD KEY `p_id` (`p_id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `collections`
--
ALTER TABLE `collections`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`U_id`),
  ADD UNIQUE KEY `Email` (`Email`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`o_id`),
  ADD KEY `U_id` (`U_id`);

--
-- Indexes for table `orders_items`
--
ALTER TABLE `orders_items`
  ADD PRIMARY KEY (`item_id`),
  ADD KEY `o_id` (`o_id`),
  ADD KEY `p_id` (`p_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`p_id`),
  ADD KEY `collection_id` (`collection_id`),
  ADD KEY `category_id` (`category_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `cart`
--
ALTER TABLE `cart`
  MODIFY `cart_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3314;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `collections`
--
ALTER TABLE `collections`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `customers`
--
ALTER TABLE `customers`
  MODIFY `U_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `o_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=61;

--
-- AUTO_INCREMENT for table `orders_items`
--
ALTER TABLE `orders_items`
  MODIFY `item_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=58;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `p_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `cart`
--
ALTER TABLE `cart`
  ADD CONSTRAINT `cart_ibfk_1` FOREIGN KEY (`U_id`) REFERENCES `customers` (`U_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `cart_ibfk_2` FOREIGN KEY (`p_id`) REFERENCES `products` (`p_id`) ON DELETE CASCADE;

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`U_id`) REFERENCES `customers` (`U_id`);

--
-- Constraints for table `orders_items`
--
ALTER TABLE `orders_items`
  ADD CONSTRAINT `orders_items_ibfk_1` FOREIGN KEY (`o_id`) REFERENCES `orders` (`o_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `orders_items_ibfk_2` FOREIGN KEY (`p_id`) REFERENCES `products` (`p_id`) ON DELETE CASCADE;

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`collection_id`) REFERENCES `collections` (`id`),
  ADD CONSTRAINT `products_ibfk_2` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
