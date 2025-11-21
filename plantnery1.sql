-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 20, 2025 at 01:24 PM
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
(1, 'Aastha Stha', 'thaaas116@gmail.com', '9862351244', 'Naya Naikap', '$2y$10$LyWnIWmBrVCKuA6pvVyIW.A3G2AD6hkWu02VogX5VG3QfXBjOQiBu');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `o_id` int(11) NOT NULL,
  `U_id` int(11) NOT NULL,
  `Amount` decimal(10,2) NOT NULL,
  `Status` varchar(50) DEFAULT 'Pending',
  `Payment_Method` varchar(50) DEFAULT NULL,
  `khalti_pidx` varchar(255) DEFAULT NULL,
  `Shipping_Address` text DEFAULT NULL,
  `Order_date` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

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

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `p_id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `collection_id` int(11) DEFAULT NULL,
  `category_id` int(11) DEFAULT NULL,
  `care_instructions` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`p_id`, `name`, `description`, `price`, `image`, `collection_id`, `category_id`, `care_instructions`) VALUES
(1, 'Peace Lily', 'The Peace Lily grows best in places with bright but indirect sunlight. You can keep it in your living room, bedroom, bathroom, or office. In the living room, it makes the space look fresh and also helps clean the air. In the bedroom, it adds calmness and improves air while you sleep—just keep it near a window with soft light. It also does well in bathrooms because it likes moisture and can help reduce mold. In an office or study room, it can help you feel more relaxed and focused.', 800.00, 'img/products/peacelily.jpg', 1, 1, '.Prefers bright, indirect light\r\n.Water when the top inch of soil is dry.\r\n.Use well-draining, all-purpose houseplant mix.'),
(2, 'Rubber Plant', 'Rubber plant is a popular indoor tree known for its large, glossy, thick, and leathery leaves. The leaves are typically broad, oval-shaped, and dark green, sometimes with a burgundy or reddish tint depending on the variety. They have a prominent central vein and a smooth, shiny surface that gives the plant a lush, tropical appearance. Rubber plants can grow quite tall indoors often reaching 4 to 8 feet (1.2 to 2.4 meters) with proper care but can also be pruned to maintain a smaller size.', 1250.00, 'img/products/rubber.jpg', 1, 1, '1. Care Requirements:\r\n\r\nLight:\r\nRubber plants prefer bright, indirect light for optimal growth. They can tolerate lower light conditions, but growth slows and leaf color may dull. Direct sunlight may scorch the leaves, especially in hotter climates.\r\n\r\nWater:\r\nWater the rubber plant when the top 1-2 inches of soil feel dry. It prefers evenly moist soil but dislikes sitting in water, so good drainage is important. Overwatering can cause root rot. In winter, reduce watering frequency.\r\n\r\nSoil:\r\nUse a well-draining potting mix rich in organic matter. A standard houseplant mix with added perlite or orchid bark works well.\r\n\r\nHumidity:\r\nRubber plants like moderate to high humidity but can adapt to average indoor humidity levels. Misting the leaves or placing a humidity tray nearby can help in dry environments.\r\n\r\nFertilizer:\r\nFeed monthly during the growing season (spring and summer) with a balanced liquid fertilizer diluted to half strength. Avoid fertilizing in winter.\r\n\r\n2. Benefits:\r\n\r\nAir purification:\r\nRubber plants can improve indoor air quality by filtering out pollutants such as formaldehyde.\r\n\r\nAesthetic appeal:\r\nTheir large, shiny leaves and upright form make them a striking focal point in homes and offices.\r\n\r\nLongevity:\r\nWith proper care, rubber plants can live for many years, growing into impressive indoor trees.\r\n\r\n3. Common Issues:\r\n\r\nLeaf drop:\r\nOften caused by sudden changes in environment, drafts, overwatering, or underwatering.\r\n\r\nYellowing leaves:\r\nUsually a sign of overwatering or poor drainage.\r\n\r\nPests:\r\nProne to spider mites, mealybugs, and scale insects, which can be treated with insecticidal soap or neem oil.\r\n\r\nSap irritation:\r\nThe milky sap is mildly toxic and can irritate skin and eyes, so handle with care, especially around children and pets.\r\n\r\n4. Propagation:\r\nCommon methods include stem cuttings (with or without rooting hormone), air layering, or leaf cuttings. Stem cuttings root best in water or moist soil.'),
(3, 'ZZ Plant', NULL, 550.00, 'img/products/zz.jpg', 1, 1, NULL),
(4, 'Snake Plant', 'Snake Plant (Sansevieria trifasciata) also known as Mother-in-law’s Tongue, snake plant is a beginner friendly, hardy, upright succulent with stiff, sword-shaped leaves that grow vertically. Leaves are typically green with yellow or lighter green edges.', 550.00, 'img/products/snakeee.jpg', 1, 1, '1. Care Requirements:\r\n\r\nLight:\r\nSnake plants are extremely versatile when it comes to light. They prefer bright, indirect light but can tolerate low-light conditions and even some direct sun. This tolerance makes them ideal for almost any indoor location.\r\n\r\nWater:\r\nThese plants store water in their thick leaves, so they require very little watering. It’s best to let the soil dry out completely between waterings. Overwatering is a common problem and can lead to root rot. Watering once every 2-6 weeks depending on season and environment is sufficient.\r\n\r\nSoil:\r\nUse a well-draining, sandy soil mix, such as a cactus or succulent potting mix. Good drainage is crucial to prevent root rot.\r\n\r\nHumidity:\r\nThey are tolerant of dry air and average indoor humidity, making them very easy to care for.\r\n\r\nFertilizer:\r\nFeed sparingly during the growing season (spring and summer) with a balanced houseplant fertilizer diluted to half strength once a month.\r\n\r\n2. Benefits:\r\n\r\nAir purification:\r\nSnake plants are known for their ability to filter indoor air by absorbing toxins such as formaldehyde, benzene, and nitrogen oxides. They also perform a type of photosynthesis called CAM, meaning they release oxygen at night, improving bedroom air quality.\r\n\r\nLow maintenance:\r\nOne of the easiest houseplants to care for, perfect for beginners or people with less time.\r\n\r\nDecorative value:\r\nTheir upright, bold leaves provide a modern, minimalist look that fits well with almost any decor style.\r\n\r\n3.Common Issues:\r\n\r\nOverwatering:\r\nThe biggest issue causing yellowing leaves and mushy bases is root rot due to excessive watering.\r\n\r\nLeaf damage:\r\nLeaves may get brown tips or edges due to underwatering, low humidity, or sudden temperature changes.\r\n\r\nPests:\r\nThough rare, snake plants can get mealybugs, spider mites, or scale insects.\r\n\r\n\r\n4. Propagation:\r\nSnake plants can be propagated by leaf cuttings placed in water or soil, or by dividing rhizomes during repotting. Leaf cuttings take time to root but are a popular propagation method.\r\n'),
(5, 'Spider Plant', 'Spider plants is a beginner friendly, low light, low maintenance plant which have long, slender, arching leaves that are usually green with white or yellow stripes.The leaves are usually variegated, featuring a bright green center with white or cream-colored stripes running lengthwise, though there are also solid green varieties. \r\n', 250.00, 'img/products/spider.jpg', 1, 1, '1. Care Requirements:\r\n\r\nLight:\r\nPrefers bright, indirect sunlight. It tolerates lower light but grows more slowly and may lose variegation if light is too dim. Avoid direct, harsh sunlight as it can scorch the leaves.\r\n\r\nWater:\r\nSpider plants like evenly moist soil but don’t tolerate soggy roots. Water when the top inch of soil dries out. They can tolerate occasional drying out but too much drought or overwatering can stress the plant.\r\n\r\nSoil:\r\nUse well-draining potting mix, ideally one rich in organic matter. A standard indoor potting soil mixed with some perlite or sand for drainage works well.\r\n\r\nHumidity:\r\nModerate humidity is preferred but spider plants are quite adaptable to normal home humidity. Dry air can cause leaf tips to brown.\r\n\r\nFertilizer:\r\nFeed monthly during growing season (spring and summer) with a balanced, water-soluble fertilizer diluted to half strength.\r\n\r\n2. Benefits:\r\n\r\nAir purification:\r\nSpider plants are excellent at removing indoor air pollutants such as formaldehyde, xylene, and carbon monoxide, making them a favorite for improving indoor air quality.\r\n\r\nPet-friendly:\r\nGenerally non-toxic to cats and dogs, making them safe for households with pets.\r\n\r\nAesthetic appeal:\r\nTheir arching, grassy foliage and dangling baby plants add movement and life to indoor spaces.\r\n\r\n3. Common Issues:\r\n\r\nBrown leaf tips:\r\nOften caused by fluoride or chlorine in tap water, low humidity, or excess fertilizer buildup. Using filtered or distilled water can help.\r\n\r\nRoot rot:\r\nCaused by overwatering and poor drainage.\r\n\r\nPests:\r\nSpider mites, aphids, or mealybugs can occasionally infest the plant but are easily managed with insecticidal soap or neem oil.\r\n\r\n4. Propagation:\r\nSpider plants are famously easy to propagate. The “spiderettes” or baby plantlets that grow on runners can be rooted in water or directly in soil. Simply cut them off when they have visible roots and pot them up.'),
(6, 'Golden Pothos', NULL, 450.00, 'img/products/pothos.jpg', 1, 1, NULL),
(7, 'Monstera', NULL, 800.00, 'img/products/monstera.jpg', 1, 1, NULL),
(8, 'Syngonium', NULL, 250.00, 'img/products/arrowhead.jpg', 1, 1, NULL),
(9, 'Areca Palm', NULL, 700.00, 'img/products/areca.jpg', 1, 1, NULL),
(10, 'Chinese Money Plant', NULL, 800.00, 'img/products/chinese.jpg', 1, 1, NULL),
(11, 'Echeveria', 'Perfect for small indoor spaces, desks, and windowsills.', 800.00, 'img/products/echeveria.jpg', 2, 1, 'Light: Bright, indirect sunlight; some direct sun is okay.\r\n\r\nWater: Water only when top soil is dry (about every 1-2 weeks).\r\n\r\nSoil: Well-draining succulent or cactus mix.\r\n\r\nHumidity: Low to moderate humidity.'),
(12, 'Pachyphytum', NULL, 850.00, 'img/products/succu1.jpg', 2, 1, NULL),
(13, 'Jelly Bean', NULL, 350.00, 'img/products/jellybean.jpg', 2, 1, NULL),
(14, 'Pink Moonstone', NULL, 850.00, 'img/products/pink.jpg', 2, 1, NULL),
(15, 'Gollum Jade', NULL, 250.00, 'img/products/gollum.jpg', 2, 1, NULL),
(16, 'Ghost Plant', NULL, 350.00, 'img/products/ghost.jpg', 2, 1, NULL),
(17, 'Elephant Bush Jade', 'Purify the air by removing toxins', 300.00, 'img/products/brush.jpg', 2, 1, 'Type: Succulent\r\nLight: Bright indirect sunlight (can tolerate some direct sun)\r\nWatering: Low — allow the soil to dry completely between waterings\r\nSoil: Well-draining cactus/succulent mix\r\nGrowth: Slow-growing, tree-like shape\r\nSize: Can grow 2–3 feet indoors over several years'),
(18, 'Jade Plant', NULL, 350.00, 'img/products/jade.jpg', 2, 1, NULL),
(19, 'Burro Tail', NULL, 600.00, 'img/products/burro.jpg', 2, 1, NULL),
(20, 'String of Pearls', NULL, 500.00, 'img/products/string.jpg', 2, 1, NULL),
(21, 'Donkey Tail', NULL, 550.00, 'img/products/donkeytail.jpg', 2, 1, NULL),
(22, 'Elephant Brush Jade Bonsai', NULL, 1300.00, 'img/products/elephant brush jade bonsai.jpg', 3, 1, NULL),
(23, 'Gollum Jade Bonsai', NULL, 1400.00, 'img/products/gollum jade bonsai.jpg', 3, 1, NULL),
(24, 'Jade Bonsai', NULL, 1200.00, 'img/products/jade bonsai.jpg', 3, 1, NULL),
(25, 'String of Pearls', NULL, 600.00, 'img/products/string.jpg', 4, 1, NULL),
(26, 'String of Hearts', NULL, 800.00, 'img/products/heart.jpg', 4, 1, NULL),
(27, 'Money Plant', NULL, 600.00, 'img/products/money.jpg', 4, 1, NULL),
(28, 'Turtle Vine', NULL, 450.00, 'img/products/turtle.jpg', 4, 1, NULL),
(29, 'Christmas Cactus', NULL, 500.00, 'img/products/christmascactus.jpg', 4, 1, NULL),
(30, 'Burro Tail', NULL, 600.00, 'img/products/burro.jpg', 4, 1, NULL),
(31, 'String of Dolphins', NULL, 350.00, 'img/products/dolphin.jpg', 4, 1, NULL),
(32, 'Heartleaf Philodendron', NULL, 800.00, 'img/products/string.jpg', 4, 1, NULL),
(33, 'Donkey Tail', NULL, 550.00, 'img/products/donkeytail.jpg', 4, 1, NULL),
(34, 'Barrel Cactus', NULL, 450.00, 'img/products/barrel.jpg', 5, 1, NULL),
(35, 'Monkey Tail Cactus', 'The Monkey Tail Cactus is a charming, cascading succulent with long, fuzzy, tail-like stems that give it a playful, tropical vibe. It’s beginner-friendly, low maintenance, and can thrive in bright indirect light or partial sunlight. This cactus is pet-safe and ideal for indoor spaces or hanging planters, making it perfect for homes, offices, or as a decorative centerpiece. It produces bright pink or red tubular flowers in summer, adding a splash of color to your space.\r\n\r\nKey Features:\r\n\r\n🌱 Beginner-Friendly: Easy to grow and maintain.\r\n\r\n💧 Low Maintenance: Minimal watering needs.\r\n\r\n☀️ Light: Prefers bright indirect sunlight, can tolerate partial sun.\r\n\r\n🐾 Pet Friendly: Safe for cats and dogs.\r\n\r\n🌿 Air Purifying: Adds to cleaner indoor air.\r\n\r\n🎍 Decor: Perfect for shelves, hanging pots, or terrariums.', 250.00, 'img/products/1755527165_monkeytail.jpg', 5, 1, '1. Light:\r\nPlace in bright, indirect sunlight or near a window with filtered light. Can tolerate partial direct sun, but avoid harsh afternoon sun to prevent sunburn.\r\n\r\n2. Watering:\r\nWater sparingly, about once every 2–3 weeks during growing season (spring & summer). Reduce watering in winter; allow soil to dry completely between waterings. Avoid overwatering—it can cause root rot.\r\n\r\n3. Soil:\r\nUse well-draining cactus or succulent soil. Mix with sand or perlite for extra drainage.\r\n\r\n4. Fertilizer:\r\nFeed once a month in growing season with a cactus/succulent fertilizer. Skip feeding in winter.\r\n\r\n5. Repotting:\r\nRepot every 2–3 years in a slightly larger pot. Be careful of spines when handling.\r\n\r\n6. Pruning & Support:\r\nTrim damaged stems if needed. Can grow long and trailing—ideal for hanging baskets.'),
(36, 'Bunny Ear Cactus', NULL, 650.00, 'img/products/bunny.jpg', 5, 1, NULL),
(37, 'Christmas Cactus', 'The Christmas Cactus (Schlumbergera bridgesii) is a beginner-friendly succulent that brightens any space with its vibrant winter blooms. It thrives in bright, indirect light and can tolerate low-light conditions, making it perfect for homes and offices. This plant is low-maintenance, pet-friendly, and helps slightly purify the air, adding a touch of greenery without extra effort. Its unique segmented stems and colorful flowers make it a festive, easy-to-care-for plant for beginners.', 500.00, 'img/products/1755532672_christmascactus.jpg', 5, 1, '1. Light: Bright indirect light. Too much direct sun can burn the leaves.\r\n\r\n2. Watering: Keep soil slightly moist during bloom; allow the top inch of soil to dry between waterings.\r\n\r\n\r\n3. Soil: Well-draining, cactus or succulent mix.\r\n\r\n4. Humidity: Likes higher humidity compared to desert cacti.\r\n\r\n5. Fertilizer: Feed monthly with a balanced liquid fertilizer during growth.'),
(38, 'Lucky Bamboo', NULL, 500.00, 'img/products/lucky.jpg', 6, 1, NULL),
(39, 'Money Plant', NULL, 100.00, 'img/products/moneyp.jpg', 6, 1, NULL),
(40, 'Peace Lily', NULL, 200.00, 'img/products/peace.jpg', 6, 1, NULL),
(41, 'Rubber Plant', NULL, 350.00, 'img/products/rubberp.jpg', 6, 1, NULL),
(42, 'Spider Plant', NULL, 20.00, 'img/products/spiderp.jpg', 6, 1, NULL),
(43, 'Syngonium', NULL, 80.00, 'img/products/arrowh.jpg', 6, 1, NULL),
(44, 'Chinese Money Plant', NULL, 50.00, 'img/products/chinesem.jpg', 6, 1, NULL),
(45, 'Snake Plant', NULL, 50.00, 'img/products/snakep.jpg', 6, 1, NULL),
(46, 'Ceramic Pot', NULL, 800.00, 'img/products/ceramic.jpg', NULL, 2, NULL),
(47, 'Plastic Pot', NULL, 40.00, 'img/products/plastic.jpg', NULL, 2, NULL),
(48, 'Terracotta Pot', 'Classic, reddish-brown clay pot made from natural baked earth.', 250.00, 'img/products/mud.jpg', NULL, 2, 'BENEFITS\r\n1. Terracotta is porous, which means it allows air and moisture to pass through the walls of the pot.\r\n2.Helps the soil dry out faster, making it ideal for plants that don’t like wet roots, such as succulents, cacti, and herbs.\r\n3.Made from natural clay, it\'s biodegradable and environmentally friendly.\r\n4.Looks great in both garden settings and indoor decor.'),
(49, 'Hanging Pot', 'A Hanging Pot is a container designed to be suspended from ceilings, walls, or hooks, allowing plants to hang freely in the air. It’s a great way to add greenery without taking up floor or shelf space.', 140.00, 'img/products/hanging.jpg', NULL, 2, ' Benefits of Hanging Pots:\r\n1.Perfect for small rooms or apartments where floor space is limited.\r\n2.Hanging plants can be placed closer to windows or light sources.\r\n3.Creates a natural, floating garden effect that enhances décor.\r\n4.Prevents accidental damage to plants or ingestion of toxic plants.\r\n\r\n Tips for Hanging Pots\r\n1.Make sure the hook or ceiling mount is secure and strong enough to hold the pot’s weight.\r\n2.Use pots with good drainage to avoid water damage where the pot hangs.\r\n3.Water carefully to prevent dripping onto floors or furniture.\r\n4.Choose lightweight pots (like plastic, resin, or fabric) to reduce strain on mounts.\r\n\r\n Common Plants for Hanging Pots\r\n.Spider Plant\r\n.Pothos\r\n.String of Pearls\r\n.Boston Fern\r\n.English Ivy\r\n.Boston Fern\r\n.Philodendron'),
(50, 'Vermicompost', NULL, 120.00, 'img/products/vermi.jpg', NULL, 3, NULL),
(51, 'Perlite', NULL, 200.00, 'img/products/perlite.jpg', NULL, 3, NULL),
(52, 'Cocopeat', NULL, 100.00, 'img/products/cocopeat.jpg', NULL, 3, NULL),
(53, 'Neem Cake', 'Rich in nitrogen, phosphorus, potassium, and micronutrients.', 180.00, 'img/products/neem.jpg', NULL, 3, ' How to Use Neem Cake\r\n\r\n1.As a base fertilizer:\r\nMix 250–500 grams per plant in soil or potting mix during planting.\r\n\r\n2.For potted plants:\r\nAdd 50–100 grams every month around the plant base and lightly mix into the soil.\r\n\r\n3.As a soil amendment:\r\nMix thoroughly into garden beds or vegetable plots before sowing or transplanting.'),
(54, 'Bone Meal', NULL, 120.00, 'img/products/bone.jpg', NULL, 3, NULL),
(56, 'Boston Fern', 'Ideal for Living room, bathroom, hanging baskets, offices', 300.00, 'img/products/bostonfern.jpg', 1, 1, '.Requires bright, indirect sunlight\r\n.Water when top 1 inch of soil is dry\r\n.Use rich, well-draining soil\r\n.Ideal mix: peat moss + perlite\r\n.Use a balanced liquid fertilizer\r\n.Repot once a year or when rootbound'),
(59, 'Variegated snake plant', 'Best for your bedroom', 800.00, 'img/products/snake.jpg', 1, 1, '.Tolerates low to bright indirect light\r\n.Water only when soil is completely dry\r\n.Ensure pot has drainage holes\r\n'),
(62, 'Sansevieria Trifasciata Snake Plant', 'best plant', 900.00, 'img/products/1751562130_Sansevieria trifasciata.jpg', 1, 1, 'Don\'t overwater'),
(63, 'Oxalis Triangularis', 'Can be both indoor and outdoor, but if you keep it indoor you need to follow care instructions', 350.00, 'img/products/1751563737_Oxalis Triangularis.jpg', 1, 1, '.Prefers bright, indirect light\r\n.Water when the top 1 inch of soil feels dry\r\n.Can tolerate drier air, but not ideal for very dry rooms\r\n.Use light, well-draining potting mix'),
(85, 'Tools', 'Pruning Shears, also known as secateurs or garden scissors, are handheld tools used to trim and shape plants by cutting through stems and small branches. They’re essential for anyone caring for houseplants, succulents, bonsai, or garden plants.', 1200.00, 'img/products/1_pruning shears.jpg', NULL, 8, '1. Wipe blades after use (especially after cutting sap-heavy stems)\r\n\r\n2. Occasionally sharpen the blade\r\n\r\n3. Oil the pivot point to keep movement smooth\r\n\r\n4. Store in a dry place with the lock engaged'),
(86, 'Gloves', 'Gardening Gloves are a must-have accessory for anyone working with plants, whether you\'re potting succulents, maintaining a terrarium, or digging in the garden. They protect your hands from dirt, moisture, thorns, sharp tools, and possible skin irritation.', 350.00, 'img/products/1_gloves.jpg', NULL, 8, '1. Hand wash or machine wash if the label allows\r\n\r\n2. Let them air dry fully before storing\r\n\r\n3. Store in a dry place to avoid mildew'),
(87, 'Spray Bottle', 'A Spray Bottle is a simple but essential tool for any plant lover, especially those caring for succulents, terrariums, or indoor plants. It allows you to gently mist water onto plants or soil without overwatering—perfect for delicate environments.', 150.00, 'img/products/1_spray bottle.jpg', NULL, 8, '1.Clean regularly to avoid mold buildup\r\n\r\n2. Use distilled water to prevent mineral stains\r\n\r\n3. Rinse after using any fertilizer or chemical mixture'),
(89, 'Echeveria', '', 260.00, 'img/products/2_echeveria.jpg', 2, 1, ''),
(90, 'ggg', 'bbb', -20.00, 'img/products/0leveldfd.drawio.png', 4, 1, 'ggg');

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
  MODIFY `cart_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=343;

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
  MODIFY `U_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `o_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=40;

--
-- AUTO_INCREMENT for table `orders_items`
--
ALTER TABLE `orders_items`
  MODIFY `item_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `p_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=91;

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
