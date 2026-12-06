-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 06, 2026 at 05:26 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `food_api`
--

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('laravel-cache-01d069c16f2c0043e3d8e25ec9d252b6', 'i:1;', 1796574186),
('laravel-cache-01d069c16f2c0043e3d8e25ec9d252b6:timer', 'i:1796574186;', 1796574186),
('laravel-cache-0bb415e2e1e4d29006b686cadf0dd777', 'i:5;', 1796659815),
('laravel-cache-0bb415e2e1e4d29006b686cadf0dd777:timer', 'i:1796659815;', 1796659815),
('laravel-cache-8a5da52ed126447d359e70c05721a8aa', 'i:5;', 1796659815),
('laravel-cache-8a5da52ed126447d359e70c05721a8aa:timer', 'i:1796659815;', 1796659815),
('laravel-cache-a75f3f172bfb296f2e10cbfc6dfc1883', 'i:3;', 1796223178),
('laravel-cache-a75f3f172bfb296f2e10cbfc6dfc1883:timer', 'i:1796223178;', 1796223178),
('laravel-cache-ef6f3ccac997f36ff85716c908af0c82', 'i:1;', 1796574127),
('laravel-cache-ef6f3ccac997f36ff85716c908af0c82:timer', 'i:1796574127;', 1796574127);

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cuisines`
--

CREATE TABLE `cuisines` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cuisines`
--

INSERT INTO `cuisines` (`id`, `name`, `created_at`, `updated_at`) VALUES
(1, 'Polish', NULL, NULL),
(2, 'Italian', NULL, NULL),
(3, 'Chinese', NULL, NULL),
(4, 'Japanese', NULL, NULL),
(5, 'Korean', NULL, NULL),
(6, 'Thai', NULL, NULL),
(7, 'Vietnamese', NULL, NULL),
(8, 'Indian', NULL, NULL),
(9, 'Pakistani', NULL, NULL),
(10, 'Lebanese', NULL, NULL),
(11, 'Mediterranean', NULL, NULL),
(12, 'Greek', NULL, NULL),
(13, 'Turkish', NULL, NULL),
(14, 'Mexican', NULL, NULL),
(15, 'American', NULL, NULL),
(16, 'Canadian', NULL, NULL),
(17, 'French', NULL, NULL),
(18, 'Spanish', NULL, NULL),
(19, 'Portuguese', NULL, NULL),
(20, 'Brazilian', NULL, NULL),
(21, 'Jamaican', NULL, NULL),
(22, 'Caribbean', NULL, NULL),
(23, 'Cuban', NULL, NULL),
(24, 'Ethiopian', NULL, NULL),
(25, 'Moroccan', NULL, NULL),
(26, 'Egyptian', NULL, NULL),
(27, 'Nigerian', NULL, NULL),
(28, 'South African', NULL, NULL),
(29, 'Filipino', NULL, NULL),
(30, 'Indonesian', NULL, NULL),
(31, 'Malaysian', NULL, NULL),
(32, 'Singaporean', NULL, NULL),
(33, 'Nepalese', NULL, NULL),
(34, 'Sri Lankan', NULL, NULL),
(35, 'Afghan', NULL, NULL),
(36, 'Persian (Iranian)', NULL, NULL),
(37, 'Russian', NULL, NULL),
(38, 'German', NULL, NULL),
(39, 'British', NULL, NULL),
(41, 'Middle Eastern', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `dietary_restrictions`
--

CREATE TABLE `dietary_restrictions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `dietary_restrictions`
--

INSERT INTO `dietary_restrictions` (`id`, `name`, `created_at`, `updated_at`) VALUES
(1, 'Peanut', NULL, NULL),
(2, 'Tree nut', NULL, NULL),
(3, 'Dairy', NULL, NULL),
(4, 'Egg', NULL, NULL),
(5, 'Soy', NULL, NULL),
(6, 'Wheat', NULL, NULL),
(7, 'Fish', NULL, NULL),
(8, 'Shellfish', NULL, NULL),
(9, 'Sesame', NULL, NULL),
(10, 'Mustard', NULL, NULL),
(11, 'Sulphite', NULL, NULL),
(12, 'Lupin', NULL, NULL),
(13, 'Gluten', NULL, NULL),
(14, 'Celiac', NULL, NULL),
(15, 'Grain', NULL, NULL),
(16, 'Corn', NULL, NULL),
(17, 'Rye', NULL, NULL),
(18, 'Barley', NULL, NULL),
(19, 'Vegetarian', NULL, NULL),
(20, 'Vegan', NULL, NULL),
(21, 'Pescatarian', NULL, NULL),
(22, 'Plant-Based', NULL, NULL),
(23, 'Raw Vegan', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ingredients`
--

CREATE TABLE `ingredients` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `ingredients`
--

INSERT INTO `ingredients` (`id`, `name`, `image`, `created_at`, `updated_at`) VALUES
(1, 'Apple', NULL, NULL, NULL),
(2, 'Apricot', NULL, NULL, NULL),
(3, 'Avocado', NULL, NULL, NULL),
(4, 'Banana', NULL, NULL, NULL),
(5, 'Blackberry', NULL, NULL, NULL),
(6, 'Cherry', NULL, NULL, NULL),
(7, 'Cranberry', NULL, NULL, NULL),
(8, 'Coconut', NULL, NULL, NULL),
(9, 'Date', NULL, NULL, NULL),
(10, 'Fig', NULL, NULL, NULL),
(11, 'Grapefruit', NULL, NULL, NULL),
(12, 'Grapes', NULL, NULL, NULL),
(13, 'Guava', NULL, NULL, NULL),
(14, 'Kiwi', NULL, NULL, NULL),
(15, 'Lemon', NULL, NULL, NULL),
(16, 'Lime', NULL, NULL, NULL),
(17, 'Mango', NULL, NULL, NULL),
(18, 'Melon', NULL, NULL, NULL),
(19, 'Nectarine', NULL, NULL, NULL),
(20, 'Orange', NULL, NULL, NULL),
(21, 'Papaya', NULL, NULL, NULL),
(22, 'Peach', NULL, NULL, NULL),
(23, 'Pear', NULL, NULL, NULL),
(24, 'Pineapple', NULL, NULL, NULL),
(25, 'Plum', NULL, NULL, NULL),
(26, 'Pomegranate', NULL, NULL, NULL),
(27, 'Raspberry', NULL, NULL, NULL),
(28, 'Strawberry', NULL, NULL, NULL),
(29, 'Watermelon', NULL, NULL, NULL),
(30, 'Artichoke', '', NULL, NULL),
(31, 'Beet', NULL, NULL, NULL),
(32, 'Bell Pepper', NULL, NULL, NULL),
(33, 'Broccoli', NULL, NULL, NULL),
(34, 'Brussel Sprout', NULL, NULL, NULL),
(35, 'Cabbage', NULL, NULL, NULL),
(36, 'Carrot', NULL, NULL, NULL),
(37, 'Cauliflower', NULL, NULL, NULL),
(38, 'Celery', NULL, NULL, NULL),
(39, 'Corn', NULL, NULL, NULL),
(40, 'Cucumber', NULL, NULL, NULL),
(41, 'Eggplant', NULL, NULL, NULL),
(42, 'Fennel', NULL, NULL, NULL),
(43, 'Garlic', NULL, NULL, NULL),
(44, 'Green bean', NULL, NULL, NULL),
(45, 'Kale', NULL, NULL, NULL),
(46, 'Leeks', NULL, NULL, NULL),
(47, 'Lettuce', NULL, NULL, NULL),
(48, 'Mushroom', NULL, NULL, NULL),
(49, 'Okra', NULL, NULL, NULL),
(50, 'Onion', NULL, NULL, NULL),
(51, 'Parsnip', NULL, NULL, NULL),
(52, 'Peas', NULL, NULL, NULL),
(53, 'Potatoe', NULL, NULL, NULL),
(54, 'Pumpkin', NULL, NULL, NULL),
(55, 'Radish', NULL, NULL, NULL),
(56, 'Spinach', NULL, NULL, NULL),
(57, 'Squash', NULL, NULL, NULL),
(58, 'Sweet Potatoe', NULL, NULL, NULL),
(59, 'Tomato', NULL, NULL, NULL),
(60, 'Turnip', NULL, NULL, NULL),
(61, 'Zucchini', NULL, NULL, NULL),
(62, 'Beef', NULL, NULL, NULL),
(63, 'Bison', NULL, NULL, NULL),
(64, 'Chicken', NULL, NULL, NULL),
(65, 'Duck', NULL, NULL, NULL),
(66, 'Goose', NULL, NULL, NULL),
(67, 'Ham', NULL, NULL, NULL),
(68, 'Lamb', NULL, NULL, NULL),
(69, 'Pork', NULL, NULL, NULL),
(70, 'Rabbit', NULL, NULL, NULL),
(71, 'Turkey', NULL, NULL, NULL),
(72, 'Veal', NULL, NULL, NULL),
(73, 'Venison', NULL, NULL, NULL),
(74, 'Bacon', NULL, NULL, NULL),
(75, 'Sausage', NULL, NULL, NULL),
(76, 'Proscuitto', NULL, NULL, NULL),
(77, 'Chorizo', NULL, NULL, NULL),
(78, 'Salami', NULL, NULL, NULL),
(79, 'Pepperoni', NULL, NULL, NULL),
(80, 'Anchovy', NULL, NULL, NULL),
(81, 'Clam', NULL, NULL, NULL),
(82, 'Cod', NULL, NULL, NULL),
(83, 'Crab', NULL, NULL, NULL),
(84, 'Crawfish', NULL, NULL, NULL),
(85, 'Haddock', NULL, NULL, NULL),
(86, 'Halibut', NULL, NULL, NULL),
(87, 'Lobster', NULL, NULL, NULL),
(88, 'Mussels', NULL, NULL, NULL),
(89, 'Octopus', NULL, NULL, NULL),
(90, 'Oysters', NULL, NULL, NULL),
(91, 'Salmon', NULL, NULL, NULL),
(92, 'Sardines', NULL, NULL, NULL),
(93, 'Scallops', NULL, NULL, NULL),
(94, 'Shrimp', NULL, NULL, NULL),
(95, 'Squid', NULL, NULL, NULL),
(96, 'Tilapia', NULL, NULL, NULL),
(97, 'Trout', NULL, NULL, NULL),
(98, 'Tuna', NULL, NULL, NULL),
(99, 'Mackerel', NULL, NULL, NULL),
(100, 'Milk', NULL, NULL, NULL),
(101, 'Cream', NULL, NULL, NULL),
(102, 'Heavy Cream', NULL, NULL, NULL),
(103, 'Sour Cream', NULL, NULL, NULL),
(104, 'Butter', NULL, NULL, NULL),
(105, 'Buttermilk', NULL, NULL, NULL),
(106, 'Yogurt', NULL, NULL, NULL),
(107, 'Greek Yogurt', NULL, NULL, NULL),
(108, 'Cheddar', NULL, NULL, NULL),
(109, 'Mozzarella', NULL, NULL, NULL),
(110, 'Parmesan', NULL, NULL, NULL),
(111, 'Feta', NULL, NULL, NULL),
(112, 'Ricotta', NULL, NULL, NULL),
(113, 'Cottage Cheese', NULL, NULL, NULL),
(114, 'Cream Cheese', NULL, NULL, NULL),
(115, 'Brie', NULL, NULL, NULL),
(116, 'Gouda', NULL, NULL, NULL),
(117, 'Swiss Cheese', NULL, NULL, NULL),
(118, 'Blue Cheese', NULL, NULL, NULL),
(119, 'Egg', NULL, NULL, NULL),
(120, 'Flour', NULL, NULL, NULL),
(121, 'Rice', NULL, NULL, NULL),
(122, 'Quinoa', NULL, NULL, NULL),
(123, 'Barley', NULL, NULL, NULL),
(124, 'Oats', NULL, NULL, NULL),
(125, 'Couscous', NULL, NULL, NULL),
(126, 'Bulgur', NULL, NULL, NULL),
(127, 'Farro', NULL, NULL, NULL),
(128, 'Cornmeal', NULL, NULL, NULL),
(129, 'Polenta', NULL, NULL, NULL),
(130, 'Breadcrumbs', NULL, NULL, NULL),
(131, 'Spaghetti', NULL, NULL, NULL),
(132, 'Linguine', NULL, NULL, NULL),
(133, 'Penne', NULL, NULL, NULL),
(134, 'Macaroni', NULL, NULL, NULL),
(135, 'Orzo', NULL, NULL, NULL),
(136, 'Lasagna Noodles', NULL, NULL, NULL),
(137, 'Bread', NULL, NULL, NULL),
(138, 'Tortilla', NULL, NULL, NULL),
(139, 'Pita', NULL, NULL, NULL),
(140, 'Naan', NULL, NULL, NULL),
(141, 'Bagel', NULL, NULL, NULL),
(142, 'English Muffin', NULL, NULL, NULL),
(143, 'Black Beans', NULL, NULL, NULL),
(144, 'Kidney Beans', NULL, NULL, NULL),
(145, 'Chickpeas', NULL, NULL, NULL),
(146, 'Lentil', NULL, NULL, NULL),
(147, 'Navy Beans', NULL, NULL, NULL),
(148, 'Pinto Beans', NULL, NULL, NULL),
(149, 'Split Peas', NULL, NULL, NULL),
(150, 'Edamame', NULL, NULL, NULL),
(151, 'Peanuts', NULL, NULL, NULL),
(152, 'Almonds', NULL, NULL, NULL),
(153, 'Cashew', NULL, NULL, NULL),
(154, 'Walnuts', NULL, NULL, NULL),
(155, 'Pecans', NULL, NULL, NULL),
(156, 'Pistachio', NULL, NULL, NULL),
(157, 'Hazelnuts', NULL, NULL, NULL),
(158, 'Macadamia Nuts', NULL, NULL, NULL),
(159, 'Pine Nuts', NULL, NULL, NULL),
(160, 'Brazil Nuts', NULL, NULL, NULL),
(161, 'Sesame Seeds', NULL, NULL, NULL),
(162, 'Chia Seeds', NULL, NULL, NULL),
(163, 'Flaxseeds', NULL, NULL, NULL),
(164, 'Pumpkin Seeds', NULL, NULL, NULL),
(165, 'Sunflower Seeds', NULL, NULL, NULL),
(166, 'Basil', NULL, NULL, NULL),
(167, 'Bay Leaves', NULL, NULL, NULL),
(168, 'Chives', NULL, NULL, NULL),
(169, 'Cilantro', NULL, NULL, NULL),
(170, 'Dill', NULL, NULL, NULL),
(171, 'Mint', NULL, NULL, NULL),
(172, 'Oregano', NULL, NULL, NULL),
(173, 'Parsley', NULL, NULL, NULL),
(174, 'Rosemary', NULL, NULL, NULL),
(175, 'Sage', NULL, NULL, NULL),
(176, 'Tarragon', NULL, NULL, NULL),
(177, 'Thyme', NULL, NULL, NULL),
(178, 'Cinnamon', NULL, NULL, NULL),
(179, 'Nutmeg', NULL, NULL, NULL),
(180, 'Cloves', NULL, NULL, NULL),
(181, 'Ginger', NULL, NULL, NULL),
(182, 'Tumeric', NULL, NULL, NULL),
(183, 'Cumin', NULL, NULL, NULL),
(184, 'Coriander', NULL, NULL, NULL),
(185, 'Paprika', NULL, NULL, NULL),
(186, 'Cayenna', NULL, NULL, NULL),
(187, 'Chili Powder', NULL, NULL, NULL),
(188, 'Curry Powder', NULL, NULL, NULL),
(189, 'Cardamom', NULL, NULL, NULL),
(190, 'Allspice', NULL, NULL, NULL),
(191, 'Mustard Powder', NULL, NULL, NULL),
(192, 'Black Pepper', NULL, NULL, NULL),
(193, 'White Pepper', NULL, NULL, NULL),
(194, 'Red Pepper Flakes', NULL, NULL, NULL),
(195, 'Saffron', NULL, NULL, NULL),
(196, 'Star Anise', NULL, NULL, NULL),
(197, 'Fennel Seeds', NULL, NULL, NULL),
(198, 'Olive Oil', 'Vegetable Oil', NULL, NULL),
(199, 'Canola Oil', NULL, NULL, NULL),
(200, 'Coconut Oil', NULL, NULL, NULL),
(201, 'Sesame Oil', NULL, NULL, NULL),
(202, 'Avocado Oil', NULL, NULL, NULL),
(203, 'Vinegar', NULL, NULL, NULL),
(204, 'Balsamic Vinegar', NULL, NULL, NULL),
(205, 'Apple Cider Vinegar', NULL, NULL, NULL),
(206, 'Rice Vinegar', NULL, NULL, NULL),
(207, 'Soy Sauce', NULL, NULL, NULL),
(208, 'Tamari', NULL, NULL, NULL),
(209, 'Worcestershire Sauce', NULL, NULL, NULL),
(210, 'Fish Sauce', NULL, NULL, NULL),
(211, 'Oyster Sauce', NULL, NULL, NULL),
(212, 'Hot Sauce', NULL, NULL, NULL),
(213, 'Barbeque Sauce', NULL, NULL, NULL),
(214, 'Ketchup', NULL, NULL, NULL),
(215, 'Mustard', NULL, NULL, NULL),
(216, 'Mayonnaise', NULL, NULL, NULL),
(217, 'Relish', NULL, NULL, NULL),
(218, 'Pesto', NULL, NULL, NULL),
(219, 'Tahini', NULL, NULL, NULL),
(220, 'Honey', NULL, NULL, NULL),
(221, 'Maple Syrup', NULL, NULL, NULL),
(222, 'Molasses', NULL, NULL, NULL),
(223, 'Sugar', NULL, NULL, NULL),
(224, 'Agave', NULL, NULL, NULL),
(225, 'Baking Powder', NULL, NULL, NULL),
(226, 'Baking Soda', NULL, NULL, NULL),
(227, 'Yeast', NULL, NULL, NULL),
(228, 'Cocoa Powder', NULL, NULL, NULL),
(229, 'Chocolate', NULL, NULL, NULL),
(230, 'Vanilla Extract', NULL, NULL, NULL),
(231, 'Cornstarch', NULL, NULL, NULL),
(232, 'Gelatin', NULL, NULL, NULL),
(233, 'Food Colouring', NULL, NULL, NULL),
(234, 'Marshmallows', NULL, NULL, NULL),
(235, 'Chocolate Chips', NULL, NULL, NULL),
(236, 'Caramel', NULL, NULL, NULL),
(237, 'Toffee', NULL, NULL, NULL),
(238, 'Salt', NULL, NULL, NULL),
(239, 'Broth', NULL, NULL, NULL),
(240, 'Stock', NULL, NULL, NULL),
(241, 'Evaporated Milk', NULL, NULL, NULL),
(242, 'Condensed Milk', NULL, NULL, NULL),
(243, 'Peanut Butter', NULL, NULL, NULL),
(244, 'Almond Butter', NULL, NULL, NULL),
(245, 'Jelly', NULL, NULL, NULL),
(246, 'Jam', NULL, NULL, NULL),
(247, 'Preserves', NULL, NULL, NULL),
(248, 'Pickles', NULL, NULL, NULL),
(249, 'Olives', NULL, NULL, NULL),
(250, 'Miso', NULL, NULL, NULL),
(251, 'Tofu', NULL, NULL, NULL),
(252, 'Tempeh', NULL, NULL, NULL),
(253, 'water', NULL, NULL, NULL),
(254, 'Lemon Juice', NULL, NULL, NULL),
(255, 'Whipping Cream', NULL, NULL, NULL),
(256, 'Cointreau', NULL, NULL, NULL),
(257, 'Red Wine Vinegar', NULL, NULL, NULL),
(258, 'Sunflower Seed Kernels', NULL, NULL, NULL),
(259, 'Arugula', NULL, NULL, NULL),
(260, 'Grapeseed Oil', NULL, NULL, NULL),
(261, 'Red Grapes', NULL, NULL, NULL),
(262, 'Flatbread', NULL, NULL, NULL),
(263, 'Lobster Tail', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `ingredient_variants`
--

CREATE TABLE `ingredient_variants` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `variant_id` bigint(20) UNSIGNED NOT NULL,
  `ingredient_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `ingredient_variants`
--

INSERT INTO `ingredient_variants` (`id`, `variant_id`, `ingredient_id`, `created_at`, `updated_at`) VALUES
(1, 16, 145, NULL, NULL),
(2, 2, 43, NULL, NULL),
(3, 53, 253, NULL, NULL),
(4, 53, 219, NULL, NULL),
(5, 20, 254, NULL, NULL),
(6, 54, 198, NULL, NULL),
(7, 53, 238, NULL, NULL),
(8, 53, 192, NULL, NULL),
(13, 1, 154, NULL, NULL),
(14, 55, 43, NULL, NULL),
(15, 20, 166, NULL, NULL),
(16, 7, 110, NULL, NULL),
(17, 5, 28, NULL, NULL),
(18, 34, 223, NULL, NULL),
(19, 56, 256, NULL, NULL),
(20, 57, 255, NULL, NULL),
(21, 53, 230, NULL, NULL),
(22, 53, 257, NULL, NULL),
(23, 53, 220, NULL, NULL),
(24, 53, 221, NULL, NULL),
(25, 58, 215, NULL, NULL),
(26, 53, 260, NULL, NULL),
(27, 60, 259, NULL, NULL),
(28, 59, 261, NULL, NULL),
(29, 61, 258, NULL, NULL),
(30, 1, 177, NULL, NULL),
(31, 11, 192, NULL, NULL),
(32, 62, 216, NULL, NULL),
(33, 1, 168, NULL, NULL),
(34, 1, 59, NULL, NULL),
(35, 40, 263, NULL, NULL),
(36, 49, 262, NULL, NULL),
(37, 20, 47, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `instructions`
--

CREATE TABLE `instructions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `meal_id` bigint(20) UNSIGNED NOT NULL,
  `order` int(10) UNSIGNED NOT NULL,
  `description` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `instructions`
--

INSERT INTO `instructions` (`id`, `meal_id`, `order`, `description`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 'Place beans and garlic in a food processor; pulse 5 times or until chopped', NULL, NULL),
(2, 1, 2, 'Add 1/2 cup water and remaining ingredients; pulse until smooth, scraping down sides as needed', NULL, NULL),
(3, 1, 3, 'Extra: Prepare and refrigerate a day ahead; let it stand at room temperature for 30 minutes before serving', NULL, NULL),
(4, 2, 1, 'Drop nuts and garlic through food chute with food processor on; process until minced', NULL, NULL),
(5, 2, 2, 'Add oil; pulse 3 times. Add basil cheese, and salt; process until finely minced, scraping sides of bowl once', NULL, NULL),
(6, 3, 1, 'Combine strawberries, half the powdered sugar, and Cointreau in a bowl. Cover and chill for 3 1/2 hours', NULL, NULL),
(7, 3, 2, 'Place cream, the rest of the sugar, and vanilla in a small bowl; beat with a mixer at high speed until stiff peaks form. ', NULL, NULL),
(8, 3, 3, 'Spoon whipped cream mixture over strawberry mixture. Garnish with mint if desired. Serve Immediately', NULL, NULL),
(9, 4, 1, 'Combine red wine vinegar, honey, maple syrup, and mustard in a small bowl. Gradually add oil, stirring with a whisk', NULL, NULL),
(10, 4, 2, 'Combine arugula, grapes, sunflower seed kernels, and thyme in a large bowl. ', NULL, NULL),
(11, 4, 3, 'Drizzle vinegar mixture over arugula; sprinkle with salt and pepper. Toss gently to coat', NULL, NULL),
(12, 5, 1, 'To prepare lemon mayonnaise, combine mayonnaise, fresh chives, lemon juice, and ground pepper. Stir well. ', NULL, NULL),
(13, 5, 2, 'Chop lobster tail into pieces. Combine lemon mayonnaise, tomato and chopped lobster. Stir Well.', NULL, NULL),
(14, 5, 3, 'Divide lobster mixture evenly among flatbreads. Top each serving with 2 lettuce leaves. Roll up jelly-roll fashion.', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `meals`
--

CREATE TABLE `meals` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `cuisine_id` bigint(20) UNSIGNED NOT NULL,
  `meal_type_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `prep_time` varchar(255) DEFAULT NULL,
  `cook_time` varchar(255) DEFAULT NULL,
  `portions` varchar(255) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `slug` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `meals`
--

INSERT INTO `meals` (`id`, `cuisine_id`, `meal_type_id`, `name`, `prep_time`, `cook_time`, `portions`, `image`, `slug`, `created_at`, `updated_at`) VALUES
(1, 41, 41, 'Traditional Hummus', NULL, NULL, 'Yields 3 1/4 cups, Serving Size: 2 tablespoons', NULL, 'traditional-hummus', NULL, NULL),
(2, 2, 42, 'Classic Pesto', NULL, NULL, 'Yields 3/4 Cup, serving size: 1 tablespoon', NULL, 'classic-pesto', NULL, NULL),
(3, 17, 40, 'Strawberries Romanoff', NULL, NULL, 'Yield: 4 Servings, serving size: about 3/4 cup strawberry mixture and 3 tablespoons whipped cream mixture', NULL, 'strawberries-romanoff', NULL, NULL),
(4, 15, 3, 'Arugula, Grape, and Sunflower Seed Salad', NULL, NULL, 'Yields: 6 servings, serving size: about 1 cup', NULL, 'arugula-grape-sunflower-seed-salad', NULL, NULL),
(5, 15, 14, 'Lobster Wraps with Lemon Mayonnaise', NULL, NULL, 'Yield: 4 servings, serving size: 1 wrap', NULL, 'lobster-wraps-lemon-mayonnaise', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `meal_dietary_restrictions`
--

CREATE TABLE `meal_dietary_restrictions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `meal_id` bigint(20) UNSIGNED NOT NULL,
  `dietary_restriction_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `meal_dietary_restrictions`
--

INSERT INTO `meal_dietary_restrictions` (`id`, `meal_id`, `dietary_restriction_id`, `created_at`, `updated_at`) VALUES
(1, 1, 9, NULL, NULL),
(2, 2, 2, NULL, NULL),
(3, 2, 3, NULL, NULL),
(6, 3, 3, NULL, NULL),
(7, 4, 10, NULL, NULL),
(8, 5, 8, NULL, NULL),
(9, 5, 4, NULL, NULL),
(10, 5, 6, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `meal_ingredients`
--

CREATE TABLE `meal_ingredients` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `meal_id` bigint(20) UNSIGNED NOT NULL,
  `measurement` enum('Teaspoon (tsp)','Tablespoon (tbsp)','Fluid ounce (fl oz)','Cup (c)','Pint (pt','Quart (qt)','Gallon (gal)','Milliliter (mL)','Litre (L)','Milligram (mg)','Gram (g)','Kilogam (kg)','Ounce (oz)','Pound (lb)','Slice','Clove','Cube','Chunk','Stalk','Bunch','Single','Piece') DEFAULT NULL,
  `ingredient_variant_id` bigint(20) UNSIGNED NOT NULL,
  `quantity` decimal(8,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `measurement_quantity` decimal(8,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `meal_ingredients`
--

INSERT INTO `meal_ingredients` (`id`, `meal_id`, `measurement`, `ingredient_variant_id`, `quantity`, `created_at`, `updated_at`, `measurement_quantity`) VALUES
(1, 1, 'Ounce (oz)', 1, 2.00, NULL, NULL, 15.50),
(3, 1, 'Clove', 2, 1.00, NULL, NULL, 2.00),
(4, 1, 'Cup (c)', 3, 1.00, NULL, NULL, 0.50),
(5, 1, 'Cup (c)', 4, 1.00, NULL, NULL, 0.25),
(6, 1, 'Tablespoon (tbsp)', 5, 1.00, NULL, NULL, 3.00),
(7, 1, 'Tablespoon (tbsp)', 6, 1.00, NULL, NULL, 2.00),
(8, 1, 'Teaspoon (tsp)', 7, 1.00, NULL, NULL, 0.75),
(9, 1, 'Teaspoon (tsp)', 8, 1.00, NULL, NULL, 0.25),
(10, 2, 'Tablespoon (tbsp)', 13, 1.00, NULL, NULL, 2.00),
(11, 2, 'Clove', 14, 1.00, NULL, NULL, 2.00),
(12, 2, 'Tablespoon (tbsp)', 6, 1.00, NULL, NULL, 3.00),
(13, 2, 'Cup (c)', 15, 1.00, NULL, NULL, 4.00),
(14, 2, 'Cup (c)', 16, 1.00, NULL, NULL, 0.50),
(15, 2, 'Teaspoon (tsp)', 7, 1.00, NULL, NULL, 0.25),
(16, 3, 'Cup (c)', 17, 1.00, NULL, NULL, 4.00),
(17, 3, 'Tablespoon (tbsp)', 18, 2.00, NULL, NULL, 3.00),
(19, 3, 'Cup (c)', 19, 1.00, NULL, NULL, 0.25),
(20, 3, 'Cup (c)', 20, 1.00, NULL, NULL, 0.30),
(21, 3, 'Teaspoon (tsp)', 21, 1.00, NULL, NULL, 0.25),
(22, 4, 'Tablespoon (tbsp)', 22, 1.00, NULL, NULL, 3.00),
(23, 4, 'Teaspoon (tsp)', 23, 1.00, NULL, NULL, 1.00),
(24, 4, 'Teaspoon (tsp)', 24, 1.00, NULL, NULL, 1.00),
(25, 4, 'Teaspoon (tsp)', 25, 1.00, NULL, NULL, 0.50),
(26, 4, 'Teaspoon (tsp)', 26, 1.00, NULL, NULL, 2.00),
(27, 4, 'Cup (c)', 27, 1.00, NULL, NULL, 7.00),
(28, 4, 'Cup (c)', 28, 1.00, NULL, NULL, 2.00),
(29, 4, 'Tablespoon (tbsp)', 29, 1.00, NULL, NULL, 2.00),
(30, 4, 'Teaspoon (tsp)', 30, 1.00, NULL, NULL, 1.00),
(31, 4, 'Teaspoon (tsp)', 7, 1.00, NULL, NULL, 0.25),
(32, 4, 'Teaspoon (tsp)', 31, 1.00, NULL, NULL, 0.25),
(33, 5, 'Cup (c)', 32, 1.00, NULL, NULL, 0.25),
(34, 5, 'Tablespoon (tbsp)', 33, 1.00, NULL, NULL, 2.00),
(35, 5, 'Teaspoon (tsp)', 5, 1.00, NULL, NULL, 1.00),
(36, 5, 'Teaspoon (tsp)', 31, 1.00, NULL, NULL, 0.12),
(37, 5, 'Cup (c)', 34, 1.00, NULL, NULL, 0.75),
(38, 5, 'Ounce (oz)', 35, 4.00, NULL, NULL, 4.00),
(42, 5, 'Single', 36, 1.00, NULL, NULL, 4.00),
(43, 5, 'Piece', 37, 1.00, NULL, NULL, 8.00);

-- --------------------------------------------------------

--
-- Table structure for table `meal_tags`
--

CREATE TABLE `meal_tags` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `meal_id` bigint(20) UNSIGNED NOT NULL,
  `tags_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `meal_types`
--

CREATE TABLE `meal_types` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `meal_types`
--

INSERT INTO `meal_types` (`id`, `name`, `created_at`, `updated_at`) VALUES
(1, 'Pasta', NULL, NULL),
(2, 'Seafood', NULL, NULL),
(3, 'Salad', NULL, NULL),
(4, 'Sandwich', NULL, NULL),
(5, 'Burger', NULL, NULL),
(6, 'Pizza', NULL, NULL),
(7, 'Soup', NULL, NULL),
(8, 'Stew', NULL, NULL),
(9, 'Stir-Fry', NULL, NULL),
(10, 'Casserole', NULL, NULL),
(11, 'Curry', NULL, NULL),
(12, 'Rice Dish', NULL, NULL),
(13, 'Noodle Dish', NULL, NULL),
(14, 'Wrap', NULL, NULL),
(15, 'Taco', NULL, NULL),
(16, 'Burrito', NULL, NULL),
(17, 'Quesadilla', NULL, NULL),
(18, 'Fajitas', NULL, NULL),
(19, 'Flatbread', NULL, NULL),
(20, 'Dumplings', NULL, NULL),
(21, 'Sushi', NULL, NULL),
(22, 'Ramen', NULL, NULL),
(23, 'Risotto', NULL, NULL),
(24, 'Gnocchi', NULL, NULL),
(25, 'Lasagna', NULL, NULL),
(26, 'Roast', NULL, NULL),
(27, 'Grilled Dishes', NULL, NULL),
(28, 'BBQ', NULL, NULL),
(29, 'Fried Food', NULL, NULL),
(30, 'Baked Dish', NULL, NULL),
(31, 'Cake', NULL, NULL),
(32, 'Pie', NULL, NULL),
(33, 'Cookie', NULL, NULL),
(34, 'Brownie', NULL, NULL),
(35, 'Pudding', NULL, NULL),
(36, 'Pastry', NULL, NULL),
(37, 'Tart', NULL, NULL),
(38, 'Donut', NULL, NULL),
(39, 'Chocolate Dessert', NULL, NULL),
(40, 'Fruit Dessert', NULL, NULL),
(41, 'Dip', NULL, NULL),
(42, 'Sauce', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_11_25_223642_create_ingredients_table', 1),
(5, '2026_11_25_224558_create_variants_table', 1),
(6, '2026_11_25_224659_create_ingredient_variants_table', 1),
(7, '2026_11_25_224948_create_measurements_table', 1),
(8, '2026_11_25_225000_create_cuisines_table', 1),
(9, '2026_11_25_225001_create_meal_types_table', 1),
(10, '2026_11_25_225038_create_meals_table', 1),
(11, '2026_11_25_225430_create_meal_ingredients_table', 1),
(12, '2026_11_25_230208_create_instructions_table', 1),
(13, '2026_11_25_230636_create_dietary_restrictions_table', 1),
(14, '2026_11_25_230850_create_meal_dietary_restrictions_table', 1),
(15, '2026_11_25_231104_create_tags_table', 1),
(16, '2026_11_25_231115_create_meal_tags_table', 1),
(17, '2026_11_28_010806_create_personal_access_tokens_table', 2),
(18, '2026_12_06_152356_add_measurement_to_meal_ingredients_table', 2),
(19, '2026_12_06_155403_drop_measurement_id_from_meal_ingredients_table', 3),
(20, '2026_12_06_160345_drop_measurements_table', 4);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` text NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('HIwjIcAg0uKaSKRD4E63JfiDvyohUtAVgCKg5qtg', NULL, '127.0.0.1', 'PostmanRuntime/2.17.1', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoianB5MGExSERFeXA4eUxMVU96UldVVU1lOGVCcmkyMWJOQXZlYzNYRSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1795974786);

-- --------------------------------------------------------

--
-- Table structure for table `tags`
--

CREATE TABLE `tags` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `variants`
--

CREATE TABLE `variants` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `variants`
--

INSERT INTO `variants` (`id`, `name`, `created_at`, `updated_at`) VALUES
(1, 'Chopped', NULL, NULL),
(2, 'Crushed', NULL, NULL),
(3, 'Diced', NULL, NULL),
(4, 'Minced', NULL, NULL),
(5, 'Sliced', NULL, NULL),
(6, 'Shredded', NULL, NULL),
(7, 'Grated', NULL, NULL),
(8, 'Mashed', NULL, NULL),
(9, 'Pureed', NULL, NULL),
(10, 'Blended', NULL, NULL),
(11, 'Ground', NULL, NULL),
(13, 'Flaked', NULL, NULL),
(14, 'Crumbled', NULL, NULL),
(15, 'Pressed', NULL, NULL),
(16, 'Canned', NULL, NULL),
(17, 'Jarred', NULL, NULL),
(18, 'Bottled', NULL, NULL),
(19, 'Frozen', NULL, NULL),
(20, 'Fresh', NULL, NULL),
(21, 'Refrigerated', NULL, NULL),
(22, 'Dried', NULL, NULL),
(23, 'Dehydrated', NULL, NULL),
(24, 'Freeze-Dried', NULL, NULL),
(25, 'Air-Dried', NULL, NULL),
(26, 'Sun-Dried', NULL, NULL),
(27, 'Smoked', NULL, NULL),
(28, 'Salted', NULL, NULL),
(29, 'Cured', NULL, NULL),
(30, 'Pickled', NULL, NULL),
(31, 'Fermented', NULL, NULL),
(32, 'Preserved', NULL, NULL),
(33, 'Granulated', NULL, NULL),
(34, 'Powdered', NULL, NULL),
(35, 'Pasta', NULL, NULL),
(36, 'Puree', NULL, NULL),
(37, 'Creamed', NULL, NULL),
(38, 'Whipped', NULL, NULL),
(39, 'Raw', NULL, NULL),
(40, 'Cooked', NULL, NULL),
(41, 'Boiled', NULL, NULL),
(42, 'Steamed', NULL, NULL),
(43, 'Grilled', NULL, NULL),
(44, 'Blanched', NULL, NULL),
(45, 'Caramelized', NULL, NULL),
(46, 'Basmati', NULL, NULL),
(47, 'All-purpose', NULL, NULL),
(48, 'Bread', NULL, NULL),
(49, 'Whole Wheat', NULL, NULL),
(50, 'Brown', NULL, NULL),
(51, 'Jasmine', NULL, NULL),
(52, 'whole', NULL, NULL),
(53, 'plain', NULL, NULL),
(54, 'Extra-Virgin', NULL, NULL),
(55, 'Peeled', NULL, NULL),
(56, '(Liqueur)', NULL, NULL),
(57, 'Chilled', NULL, NULL),
(58, 'Stone Ground', NULL, NULL),
(59, 'Halved', NULL, NULL),
(60, 'Loosely Packed', NULL, NULL),
(61, 'Toasted', NULL, NULL),
(62, 'Light', NULL, NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Indexes for table `cuisines`
--
ALTER TABLE `cuisines`
  ADD PRIMARY KEY (`id`);
ALTER TABLE `cuisines` ADD FULLTEXT KEY `cuisines_name_fulltext` (`name`);

--
-- Indexes for table `dietary_restrictions`
--
ALTER TABLE `dietary_restrictions`
  ADD PRIMARY KEY (`id`);
ALTER TABLE `dietary_restrictions` ADD FULLTEXT KEY `dietary_restrictions_name_fulltext` (`name`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `ingredients`
--
ALTER TABLE `ingredients`
  ADD PRIMARY KEY (`id`);
ALTER TABLE `ingredients` ADD FULLTEXT KEY `ingredients_name_fulltext` (`name`);

--
-- Indexes for table `ingredient_variants`
--
ALTER TABLE `ingredient_variants`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ingredient_variants_variant_id_foreign` (`variant_id`),
  ADD KEY `ingredient_variants_ingredient_id_foreign` (`ingredient_id`);

--
-- Indexes for table `instructions`
--
ALTER TABLE `instructions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `instructions_meal_id_foreign` (`meal_id`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `meals`
--
ALTER TABLE `meals`
  ADD PRIMARY KEY (`id`),
  ADD KEY `meals_cuisine_id_foreign` (`cuisine_id`),
  ADD KEY `meals_meal_type_id_foreign` (`meal_type_id`);
ALTER TABLE `meals` ADD FULLTEXT KEY `meals_name_fulltext` (`name`);

--
-- Indexes for table `meal_dietary_restrictions`
--
ALTER TABLE `meal_dietary_restrictions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `meal_dietary_restrictions_meal_id_foreign` (`meal_id`),
  ADD KEY `meal_dietary_restrictions_dietary_restriction_id_foreign` (`dietary_restriction_id`);

--
-- Indexes for table `meal_ingredients`
--
ALTER TABLE `meal_ingredients`
  ADD PRIMARY KEY (`id`),
  ADD KEY `meal_ingredients_meal_id_foreign` (`meal_id`),
  ADD KEY `meal_ingredients_ingredient_variant_id_foreign` (`ingredient_variant_id`);

--
-- Indexes for table `meal_tags`
--
ALTER TABLE `meal_tags`
  ADD PRIMARY KEY (`id`),
  ADD KEY `meal_tags_meal_id_foreign` (`meal_id`),
  ADD KEY `meal_tags_tags_id_foreign` (`tags_id`);

--
-- Indexes for table `meal_types`
--
ALTER TABLE `meal_types`
  ADD PRIMARY KEY (`id`);
ALTER TABLE `meal_types` ADD FULLTEXT KEY `meal_types_name_fulltext` (`name`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  ADD KEY `personal_access_tokens_expires_at_index` (`expires_at`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `tags`
--
ALTER TABLE `tags`
  ADD PRIMARY KEY (`id`);
ALTER TABLE `tags` ADD FULLTEXT KEY `tags_name_fulltext` (`name`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- Indexes for table `variants`
--
ALTER TABLE `variants`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `cuisines`
--
ALTER TABLE `cuisines`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=42;

--
-- AUTO_INCREMENT for table `dietary_restrictions`
--
ALTER TABLE `dietary_restrictions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ingredients`
--
ALTER TABLE `ingredients`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=264;

--
-- AUTO_INCREMENT for table `ingredient_variants`
--
ALTER TABLE `ingredient_variants`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=38;

--
-- AUTO_INCREMENT for table `instructions`
--
ALTER TABLE `instructions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `meals`
--
ALTER TABLE `meals`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `meal_dietary_restrictions`
--
ALTER TABLE `meal_dietary_restrictions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `meal_ingredients`
--
ALTER TABLE `meal_ingredients`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=44;

--
-- AUTO_INCREMENT for table `meal_tags`
--
ALTER TABLE `meal_tags`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `meal_types`
--
ALTER TABLE `meal_types`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=43;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tags`
--
ALTER TABLE `tags`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `variants`
--
ALTER TABLE `variants`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=63;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `ingredient_variants`
--
ALTER TABLE `ingredient_variants`
  ADD CONSTRAINT `ingredient_variants_ingredient_id_foreign` FOREIGN KEY (`ingredient_id`) REFERENCES `ingredients` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `ingredient_variants_variant_id_foreign` FOREIGN KEY (`variant_id`) REFERENCES `variants` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `instructions`
--
ALTER TABLE `instructions`
  ADD CONSTRAINT `instructions_meal_id_foreign` FOREIGN KEY (`meal_id`) REFERENCES `meals` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `meals`
--
ALTER TABLE `meals`
  ADD CONSTRAINT `meals_cuisine_id_foreign` FOREIGN KEY (`cuisine_id`) REFERENCES `cuisines` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `meals_meal_type_id_foreign` FOREIGN KEY (`meal_type_id`) REFERENCES `meal_types` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `meal_dietary_restrictions`
--
ALTER TABLE `meal_dietary_restrictions`
  ADD CONSTRAINT `meal_dietary_restrictions_dietary_restriction_id_foreign` FOREIGN KEY (`dietary_restriction_id`) REFERENCES `dietary_restrictions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `meal_dietary_restrictions_meal_id_foreign` FOREIGN KEY (`meal_id`) REFERENCES `meals` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `meal_ingredients`
--
ALTER TABLE `meal_ingredients`
  ADD CONSTRAINT `meal_ingredients_ingredient_variant_id_foreign` FOREIGN KEY (`ingredient_variant_id`) REFERENCES `ingredient_variants` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `meal_ingredients_meal_id_foreign` FOREIGN KEY (`meal_id`) REFERENCES `meals` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `meal_tags`
--
ALTER TABLE `meal_tags`
  ADD CONSTRAINT `meal_tags_meal_id_foreign` FOREIGN KEY (`meal_id`) REFERENCES `meals` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `meal_tags_tags_id_foreign` FOREIGN KEY (`tags_id`) REFERENCES `tags` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
