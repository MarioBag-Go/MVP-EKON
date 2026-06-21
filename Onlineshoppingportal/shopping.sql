-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 02, 2024 at 11:32 PM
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
-- Database: `shopping`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id` int(11) NOT NULL,
  `username` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `creationDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `updationDate` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id`, `username`, `password`, `creationDate`, `updationDate`) VALUES
(1, 'admin', '95e7c378df44f4ee4367b5035e705265', '2017-01-24 16:21:18', '25-04-2024 11:58:53 PM');

-- --------------------------------------------------------

--
-- Table structure for table `category`
--

CREATE TABLE `category` (
  `id` int(11) NOT NULL,
  `categoryName` varchar(255) DEFAULT NULL,
  `categoryDescription` longtext DEFAULT NULL,
  `creationDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `updationDate` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `category`
--

INSERT INTO `category` (`id`, `categoryName`, `categoryDescription`, `creationDate`, `updationDate`) VALUES
(12, 'PersonalCare', 'Skincare cosmetics with natural ingredients', '2024-04-29 15:56:12', '02-05-2024 01:25:31 AM'),
(13, 'Foods&Drinks', 'Organic foods and drinks', '2024-04-29 15:56:49', '02-05-2024 09:52:17 PM'),
(15, 'EcoFriendly', 'Safe for the world', '2024-04-29 15:57:38', '02-05-2024 09:52:36 PM'),
(16, 'Zero-Waste', 'Reusable products', '2024-04-29 15:58:13', NULL),
(17, 'Fashion', 'Reusable wearings!', '2024-04-29 15:58:29', '02-05-2024 10:21:52 PM');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `userId` int(11) DEFAULT NULL,
  `productId` varchar(255) DEFAULT NULL,
  `quantity` int(11) DEFAULT NULL,
  `orderDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `paymentMethod` varchar(50) DEFAULT NULL,
  `orderStatus` varchar(55) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ordertrackhistory`
--

CREATE TABLE `ordertrackhistory` (
  `id` int(11) NOT NULL,
  `orderId` int(11) DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  `remark` mediumtext DEFAULT NULL,
  `postingDate` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `ordertrackhistory`
--

INSERT INTO `ordertrackhistory` (`id`, `orderId`, `status`, `remark`, `postingDate`) VALUES
(1, 3, 'in Process', 'Order has been Shipped.', '2017-03-10 19:36:45'),
(2, 1, 'Delivered', 'Order Has been delivered', '2017-03-10 19:37:31'),
(3, 3, 'Delivered', 'Product delivered successfully', '2017-03-10 19:43:04'),
(4, 4, 'in Process', 'Product ready for Shipping', '2017-03-10 19:50:36');

-- --------------------------------------------------------

--
-- Table structure for table `productreviews`
--

CREATE TABLE `productreviews` (
  `id` int(11) NOT NULL,
  `productId` int(11) DEFAULT NULL,
  `quality` int(11) DEFAULT NULL,
  `price` int(11) DEFAULT NULL,
  `value` int(11) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `summary` varchar(255) DEFAULT NULL,
  `review` longtext DEFAULT NULL,
  `reviewDate` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `productreviews`
--

INSERT INTO `productreviews` (`id`, `productId`, `quality`, `price`, `value`, `name`, `summary`, `review`, `reviewDate`) VALUES
(2, 3, 4, 5, 5, 'Anuj Kumar', 'BEST PRODUCT FOR ME :)', 'BEST PRODUCT FOR ME :)', '2017-02-26 20:43:57'),
(3, 3, 3, 4, 3, 'Sarita pandey', 'Nice Product', 'Value for money', '2017-02-26 20:52:46'),
(4, 3, 3, 4, 3, 'Sarita pandey', 'Nice Product', 'Value for money', '2017-02-26 20:59:19');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `category` int(11) NOT NULL,
  `subCategory` int(11) DEFAULT NULL,
  `productName` varchar(255) DEFAULT NULL,
  `productCompany` varchar(255) DEFAULT NULL,
  `productPrice` int(11) DEFAULT NULL,
  `productPriceBeforeDiscount` int(11) DEFAULT NULL,
  `productDescription` longtext DEFAULT NULL,
  `productImage1` varchar(255) DEFAULT NULL,
  `productImage2` varchar(255) DEFAULT NULL,
  `productImage3` varchar(255) DEFAULT NULL,
  `shippingCharge` int(11) DEFAULT NULL,
  `productAvailability` varchar(255) DEFAULT NULL,
  `postingDate` timestamp NULL DEFAULT current_timestamp(),
  `updationDate` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `category`, `subCategory`, `productName`, `productCompany`, `productPrice`, `productPriceBeforeDiscount`, `productDescription`, `productImage1`, `productImage2`, `productImage3`, `shippingCharge`, `productAvailability`, `postingDate`, `updationDate`) VALUES
(25, 12, 24, 'Bamboo Body Brush', 'Ekon', 570, 600, '<font face=\"Söhne, ui-sans-serif, system-ui, -apple-system, Segoe UI, Roboto, Ubuntu, Cantarell, Noto Sans, sans-serif, Helvetica Neue, Arial, Apple Color Emoji, Segoe UI Emoji, Segoe UI Symbol, Noto Color Emoji\" color=\"#000000\"><span style=\"font-size: 16px; white-space-collapse: preserve;\">Discover our Bamboo Body Brush for smooth, glowing skin. Made from sustainable bamboo, it gently exfoliates and boosts circulation. Enjoy a refreshing massage and reveal your natural radiance.</span></font><br>', 'Bathcare13.png', 'Bathcare11.png', 'Bathcare12.png', 20, 'In Stock', '2024-05-01 19:53:12', NULL),
(26, 12, 24, 'Organic Shampoo With Conditioner', 'Etsy', 999, 1099, '<font color=\"#000000\">Introducing our Organic Shampoo with Conditioner: gentle, effective, and all-natural. Say goodbye to harsh chemicals and hello to healthy, beautiful hair!</font><br>', 'Bathcare21.png', 'Bathcare22.png', 'Bathcare23.png', 50, 'In Stock', '2024-05-02 09:51:47', NULL),
(27, 12, 24, 'Eco Friendly Toothpaste', 'The Bamboo', 355, 378, '<font color=\"#000000\">Meet our Eco-Friendly Toothpaste: Good for your smile, great for the planet. Go green with every brush!</font><br>', 'Bathcare31.png', 'Bathcare32.png', 'Bathcare33.png', 20, 'In Stock', '2024-05-02 10:44:08', NULL),
(30, 12, 25, 'Recycled Hairbrush', 'Ekon', 270, 300, '<font color=\"#000000\">Say hello to our Recycled Hairbrush: smooth, sustainable, and tangle-free. Made from recycled materials for beautiful hair and a cleaner planet.</font><br>', 'Cosmetic21.png', 'Cosmetic22.png', 'Cosmetic23.png', 12, 'In Stock', '2024-05-02 12:30:02', NULL),
(31, 12, 25, 'Bio Cottonbuds', 'Ekon', 137, 150, '123', 'Cosmetic31.png', 'Cosmetic32.png', 'Cosmetic33.png', 20, 'In Stock', '2024-05-02 12:52:16', NULL),
(32, 12, 25, 'Bamboo Toothbrush', 'The Bamboo', 159, 179, '<font color=\"#000000\">Meet our Bamboo Toothbrush: eco-friendly and gentle on your smile and the planet! Made from sustainable bamboo.</font><br>', 'Cosmetic11.png', 'Cosmetic12.png', 'Cosmetic13.png', 12, 'In Stock', '2024-05-02 13:15:02', NULL),
(33, 13, 26, 'Kale Chips', 'Organic Matter', 125, 150, '<font color=\"#000000\">Try our Kale Chips: crispy, flavorful, and oh-so-healthy! Made from fresh kale and seasoned just right, theyre the perfect guilt-free snack for any time.</font><br>', 'Foods11.jpg', 'Foods12.jpg', 'Foods13.jpg', 20, 'In Stock', '2024-05-02 14:04:56', NULL),
(34, 13, 26, 'Banana Chips', 'Organic Matter', 125, 150, '<font face=\"Söhne, ui-sans-serif, system-ui, -apple-system, Segoe UI, Roboto, Ubuntu, Cantarell, Noto Sans, sans-serif, Helvetica Neue, Arial, Apple Color Emoji, Segoe UI Emoji, Segoe UI Symbol, Noto Color Emoji\" color=\"#000000\"><span style=\"font-size: 16px; white-space-collapse: preserve;\">Meet our Banana Chips: crispy, sweet, and utterly delicious! Made from ripe bananas, theyre the perfect snack for any time of day.</span></font><br>', 'Foods21.png', 'Foods22.png', 'Foods23.png', 20, 'In Stock', '2024-05-02 14:17:36', NULL),
(35, 13, 26, 'Granola Bars 10pcs', 'Organic Matter', 169, 179, 'Introducing our Homemade Nutribar: a tasty mix of nuts and seeds for a quick, nutritious snack. Made with care for your on-the-go cravings!<br>', 'Foods31.png', 'Foods32.png', 'Foods33.png', 20, 'In Stock', '2024-05-02 14:35:26', NULL),
(36, 13, 27, 'Organic Milk 1L', 'Organic Matter', 129, 139, 'Meet our Organic Milk: pure, natural, and delicious. From happy, healthy cows on organic farms to your table, its simply goodness in every glass.<br>', 'Drinks11.png', 'Drinks12.png', 'Drinks13.png', 25, 'In Stock', '2024-05-02 15:17:14', NULL),
(37, 13, 27, 'Chia Seeds', 'Organic Matter', 200, 219, '<font color=\"#000000\">Try our Chia Seeds: small but mighty! Packed with nutrients, theyre perfect for adding a healthy boost to your meals.</font><br>', 'Drinks21.png', 'Drinks22.png', 'Drinks23.png', 20, 'In Stock', '2024-05-02 15:40:53', NULL),
(38, 13, 27, 'Green Tea', 'Organic Matter', 269, 275, '<font color=\"#000000\">Meet our Organic Green Tea: pure, clean, and refreshing. Sourced from organic gardens, its a healthy pick-me-up for any time of day.</font><br>', 'Drinks31.png', 'Drinks32.png', 'Drinks33.png', 20, 'In Stock', '2024-05-02 16:04:57', NULL),
(39, 15, 28, 'Eco Multipurpose Cleaner', 'ECOVER', 539, 569, '<font color=\"#000000\">Say hello to our Organic Multipurpose Cleaner: tough on dirt, gentle on your home. Made with plant power, it keeps your space fresh and safe, naturally.</font><br>', 'Clean11.png', 'Clean12.png', 'Clean13.png', 45, 'In Stock', '2024-05-02 16:58:53', NULL),
(40, 15, 28, 'DIY Lavender Cleaner', 'Ekon', 679, 700, '<font color=\"#000000\">Meet our Organic DIY Lavender Cleaner: natural, effective, and oh-so-soothing. Made with organic ingredients and lavender scent, its your secret to a fresh, calm home.</font><br>', 'Clean21.png', 'Clean22.png', 'Clean23.png', 50, 'In Stock', '2024-05-02 17:18:43', NULL),
(41, 15, 28, 'Bamboo Cleaning Brush Set', 'Ekon', 450, 479, '<font color=\"#000000\">Say hello to our Bamboo Cleaning Brush Set: eco-friendly and effective. Made from sustainable bamboo, these brushes are perfect for all your cleaning needs. Ditch the plastic and clean green!</font><br>', 'Clean31.png', 'Clean32.png', 'Clean33.png', 60, 'In Stock', '2024-05-02 17:28:41', NULL),
(42, 15, 29, 'Assorted Plants', 'Ekon', 325, 350, '<font color=\"#000000\">Introducing our Assorted Plants: a mix of greenery to brighten any space. Easy to care for and visually pleasing, they add a touch of natures beauty to your home or office.</font><br>', 'Gardening11.png', 'Gardenin12.png', 'Gardening13.png', 70, 'In Stock', '2024-05-02 17:59:34', NULL),
(43, 15, 29, 'Coco Pots', 'Ekon', 200, 239, '<font face=\"Söhne, ui-sans-serif, system-ui, -apple-system, Segoe UI, Roboto, Ubuntu, Cantarell, Noto Sans, sans-serif, Helvetica Neue, Arial, Apple Color Emoji, Segoe UI Emoji, Segoe UI Symbol, Noto Color Emoji\" color=\"#000000\"><span style=\"font-size: 16px; white-space-collapse: preserve;\">Meet our Coco Pots: eco-friendly plant homes made from organic coconut coir. Perfect for your plants, providing good drainage and aeration. Go green with our sustainable pots!</span></font><br>', 'Gardening21.png', 'Gardening22.png', 'Gardening23.png', 20, 'In Stock', '2024-05-02 18:04:37', NULL),
(44, 15, 29, 'Organic Loam Soil', 'Ekon', 189, 200, '<font color=\"#000000\">Say hello to our Organic Loam Soil: the perfect start for happy, healthy plants. Packed with nutrients and free from chemicals, its ideal for all your gardening needs.</font><br>', 'Gardening31.png', 'Gardening32.png', 'Gardening33.png', 50, 'In Stock', '2024-05-02 18:10:31', NULL),
(45, 16, 30, 'Bamboo Kitchen Utensils Kit ', 'The Bamboo', 769, 799, '<font color=\"#000000\">Introducing our Kitchen Utensils Kit: all the essentials for cooking, all in one handy set. From stirring to serving, its got you covered in the kitchen!</font><br>', 'Kitchen11.png', 'Kitchen12.png', 'Kitchen13.png', 59, 'In Stock', '2024-05-02 18:25:01', NULL),
(46, 16, 30, 'Bamboo Bowl Set', 'The Bamboo', 510, 529, '<font color=\"#000000\">Meet our Bamboo Bowl Set: eco-friendly and versatile. Made from sustainable bamboo, these lightweight bowls are perfect for any meal, any day.</font><br>', 'Kitchen21.png', 'Kitchen22.png', 'Kitchen23.png', 35, 'In Stock', '2024-05-02 18:35:09', NULL),
(47, 15, 28, 'Bamboo Cleaning Brush Set', 'Ekon', 450, 479, '<font color=\"#000000\">Say hello to our Bamboo Cleaning Brush Set: eco-friendly and effective. Made from sustainable bamboo, these brushes are perfect for all your cleaning needs. Ditch the plastic and clean green!</font><br>', 'Clean31.png', 'Clean32.png', 'Clean33.png', 60, 'In Stock', '2024-05-02 18:48:10', NULL),
(48, 16, 30, 'Bamboo Chopping Board', 'The Bamboo', 200, 229, '<font color=\"#000000\">Say hello to our Bamboo Chopping Board: durable, easy to clean, and knife-friendly. Its the perfect addition to your kitchen!</font><br>', 'Kitchen31.png', 'Kitchen32.png', 'Kitchen33.png', 20, 'In Stock', '2024-05-02 18:56:10', NULL),
(49, 16, 31, 'Upcycled Wallet', 'Recycle Origin', 159, 200, 'Introducing our Upcycled Wallet: eco-friendly and cool. Each one is unique, made from recycled materials. Perfect for your cards and cash, its a stylish choice for a greener world.<br>', 'Cycle11.png', 'Cycle12.png', 'Cycle13.png', 20, 'In Stock', '2024-05-02 19:04:49', NULL),
(50, 16, 31, 'Upcycled Bag', 'Recycle Origin', 300, 329, '<font face=\"Söhne, ui-sans-serif, system-ui, -apple-system, Segoe UI, Roboto, Ubuntu, Cantarell, Noto Sans, sans-serif, Helvetica Neue, Arial, Apple Color Emoji, Segoe UI Emoji, Segoe UI Symbol, Noto Color Emoji\" color=\"#000000\"><span style=\"font-size: 16px; white-space-collapse: preserve;\">Introducing our Candy Wrapper Bag: colorful, fun, and planet-friendly! Made from recycled candy wrappers, its a unique accessory that adds a pop of color to any outfit.</span></font><br>', 'Cycle21.png', 'Cycle22.png', 'Cycle23.png', 25, 'In Stock', '2024-05-02 19:21:24', NULL),
(51, 16, 31, 'Upcycled Wall Clock', 'Recycle Origin', 269, 289, '<font color=\"#000000\">Meet our Upcycled Clock: cool and eco-friendly! Made from recycled materials, each clock is unique and adds a touch of character to your space.</font><br>', 'Cycle31.png', 'Cycle32.png', 'Cycle33.png', 35, 'In Stock', '2024-05-02 19:27:13', NULL),
(52, 16, 32, 'Upcycled Nursery Chair', 'EcoPlastic Company', 679, 699, 'Say hello to our Upcycled Nursery Chair: cozy, cute, and eco-friendly! Made from recycled materials, its a special seat for your little ones room.<br>', 'Furniture11.png', 'Furniture12.png', 'Furniture13.png', 150, 'In Stock', '2024-05-02 19:39:46', NULL),
(53, 16, 32, 'Upcycled Stool', 'EcoPlastic Company', 789, 799, '<font face=\"Söhne, ui-sans-serif, system-ui, -apple-system, Segoe UI, Roboto, Ubuntu, Cantarell, Noto Sans, sans-serif, Helvetica Neue, Arial, Apple Color Emoji, Segoe UI Emoji, Segoe UI Symbol, Noto Color Emoji\" color=\"#000000\"><span style=\"font-size: 16px; white-space-collapse: preserve;\">Introducing our Upcycled Stool: stylish and eco-friendly! Made from recycled materials, its a unique addition to any room, perfect for extra seating or as a decorative touch.</span></font><br>', 'Furniture21.png', 'Furniture22.png', 'Furniture23.png', 200, 'In Stock', '2024-05-02 19:50:24', NULL),
(55, 16, 32, 'Upcycled Table', 'EcoPlastic Company', 1199, 1299, 'Meet our Upcycled Table: stylish and eco-friendly! Made from recycled materials, its a unique addition to your space, perfect for meals, work, or simply gathering around.<br>', 'Furniture31.png', 'Furniture32.png', 'Furniture33.png', 250, 'In Stock', '2024-05-02 20:05:55', NULL),
(56, 17, 33, 'Wearable Jacket', 'Recotton', 479, 499, '<font color=\"#000000\">Meet our Recycled Wearable Art: cool and eco-friendly! Each piece is made from recycled materials, adding a unique touch to your style while reducing waste.</font><br>', 'Fashion11.png', 'Fashion12.png', 'Fashion13.png', 40, 'In Stock', '2024-05-02 20:06:45', NULL),
(57, 17, 33, 'Vintage Jacket', 'Recotton', 879, 899, 'Say hello to our Recycled Vintage Jacket: classic and eco-friendly! Made from repurposed materials, its a unique addition to your wardrobe with a touch of vintage charm.<br>', 'Fashion21.png', 'Fashion22.png', 'Fashion23.png', 40, 'In Stock', '2024-05-02 20:31:19', NULL),
(64, 17, 33, 'Recycled Sleak Jeans', 'Recotton', 669, 689, '<font color=\"#000000\">Meet our Recycled Jeans: eco-friendly and stylish! Made from recycled denim, theyre a cool choice for those who care about the planet and love comfy jeans.</font><br>', 'Fashion31.png', 'Fashion32.png', 'Fashion33.png', 40, 'In Stock', '2024-05-02 20:49:36', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `subcategory`
--

CREATE TABLE `subcategory` (
  `id` int(11) NOT NULL,
  `categoryid` int(11) DEFAULT NULL,
  `subcategory` varchar(255) DEFAULT NULL,
  `creationDate` timestamp NULL DEFAULT current_timestamp(),
  `updationDate` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `subcategory`
--

INSERT INTO `subcategory` (`id`, `categoryid`, `subcategory`, `creationDate`, `updationDate`) VALUES
(2, 4, 'Led Television', '2017-01-26 16:24:52', '26-01-2017 11:03:40 PM'),
(3, 4, 'Television', '2017-01-26 16:29:09', ''),
(4, 4, 'Mobiles', '2017-01-30 16:55:48', ''),
(5, 4, 'Mobile Accessories', '2017-02-04 04:12:40', ''),
(6, 4, 'Laptops', '2017-02-04 04:13:00', ''),
(7, 4, 'Computers', '2017-02-04 04:13:27', ''),
(8, 3, 'Comics', '2017-02-04 04:13:54', ''),
(9, 5, 'Beds', '2017-02-04 04:36:45', ''),
(10, 5, 'Sofas', '2017-02-04 04:37:02', ''),
(11, 5, 'Dining Tables', '2017-02-04 04:37:51', ''),
(12, 6, 'Men Footwears', '2017-03-10 20:12:59', ''),
(13, 7, 'Artificial', '2024-04-25 18:30:56', NULL),
(17, 8, 'Flower Pots', '2024-04-29 15:13:45', NULL),
(18, 9, 'Kitchenware', '2024-04-29 15:26:34', NULL),
(19, 9, 'Home Decor', '2024-04-29 15:27:02', NULL),
(20, 9, 'Office Supplies', '2024-04-29 15:29:35', NULL),
(21, 10, 'Cleaning Supplies', '2024-04-29 15:47:21', NULL),
(22, 10, 'Packagings', '2024-04-29 15:49:03', NULL),
(24, 12, 'Bathcare', '2024-04-29 16:41:04', NULL),
(25, 12, 'Cosmetics', '2024-04-29 16:41:55', '29-04-2024 10:13:27 PM'),
(26, 13, 'Foods', '2024-04-29 16:42:30', NULL),
(27, 13, 'Drinks', '2024-04-29 16:42:34', NULL),
(28, 15, 'Cleaning Supplies', '2024-04-29 16:43:46', NULL),
(29, 15, 'Gardening', '2024-04-29 16:43:56', NULL),
(30, 16, 'Kitchenware', '2024-04-29 16:44:16', NULL),
(31, 16, 'Recycled/Upcycled', '2024-04-29 16:44:56', NULL),
(32, 16, 'Furnitures', '2024-04-29 16:48:44', '29-04-2024 10:19:40 PM'),
(33, 17, 'Wearables', '2024-05-02 20:05:49', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `userlog`
--

CREATE TABLE `userlog` (
  `id` int(11) NOT NULL,
  `userEmail` varchar(255) DEFAULT NULL,
  `userip` binary(16) DEFAULT NULL,
  `loginTime` timestamp NULL DEFAULT current_timestamp(),
  `logout` varchar(255) DEFAULT NULL,
  `status` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `userlog`
--

INSERT INTO `userlog` (`id`, `userEmail`, `userip`, `loginTime`, `logout`, `status`) VALUES
(24, 'hanstephengo11@gmail.com', 0x3a3a3100000000000000000000000000, '2024-04-30 17:29:05', '30-04-2024 11:13:58 PM', 1),
(25, 'hanstephengo11@gmail.com', 0x3a3a3100000000000000000000000000, '2024-05-01 20:06:01', '02-05-2024 01:36:11 AM', 1),
(26, 'hanstephengo11@gmail.com', 0x3a3a3100000000000000000000000000, '2024-05-01 20:06:16', '02-05-2024 01:36:37 AM', 1),
(27, 'hanstephengo11@gmail.com', 0x3a3a3100000000000000000000000000, '2024-05-01 20:07:03', '02-05-2024 10:58:03 AM', 1),
(28, 'hanstephengo11@gmail.com', 0x3a3a3100000000000000000000000000, '2024-05-02 06:58:05', NULL, 1),
(29, 'hanstephengo11@gmail.com', 0x3a3a3100000000000000000000000000, '2024-05-02 06:58:07', '02-05-2024 12:28:28 PM', 1),
(30, 'hanstephengo11@gmail.com', 0x3a3a3100000000000000000000000000, '2024-05-02 06:58:41', '02-05-2024 12:32:37 PM', 1),
(31, 'hanstephengo11@gmail.com', 0x3a3a3100000000000000000000000000, '2024-05-02 07:02:44', '02-05-2024 12:40:10 PM', 1),
(32, 'hanstephengo11@gmail.com', 0x3a3a3100000000000000000000000000, '2024-05-02 07:10:16', NULL, 0),
(33, 'hanstephengo11@gmail.com', 0x3a3a3100000000000000000000000000, '2024-05-02 07:10:22', '02-05-2024 12:46:06 PM', 1),
(34, 'hanstephengo11@gmail.com', 0x3a3a3100000000000000000000000000, '2024-05-02 07:16:11', '02-05-2024 12:46:13 PM', 1),
(35, 'hanstephengo11@gmail.com', 0x3a3a3100000000000000000000000000, '2024-05-02 07:20:06', '02-05-2024 12:53:05 PM', 1),
(36, 'hanstephengo11@gmail.com', 0x3a3a3100000000000000000000000000, '2024-05-02 07:23:57', '02-05-2024 12:54:35 PM', 1),
(37, 'hanstephengo11@gmail.com', 0x3a3a3100000000000000000000000000, '2024-05-02 07:26:02', '02-05-2024 12:56:11 PM', 1),
(38, 'hanstephengo11@gmail.com', 0x3a3a3100000000000000000000000000, '2024-05-02 07:26:18', '02-05-2024 12:56:41 PM', 1),
(39, 'hanstephengo11@gmail.com', 0x3a3a3100000000000000000000000000, '2024-05-02 07:27:01', NULL, 1),
(40, 'hanstephengo11@gmail.com', 0x3a3a3100000000000000000000000000, '2024-05-02 07:28:05', '02-05-2024 12:58:14 PM', 1),
(41, '12345@gmail.com', 0x3a3a3100000000000000000000000000, '2024-05-02 10:37:28', '02-05-2024 04:08:47 PM', 1),
(42, 'demo@gmail.com', 0x3a3a3100000000000000000000000000, '2024-05-02 10:45:36', '02-05-2024 04:15:39 PM', 1),
(43, 'demo1@gmail.com', 0x3a3a3100000000000000000000000000, '2024-05-02 10:46:18', '02-05-2024 04:34:42 PM', 1),
(44, 'demo@gmail.com', 0x3a3a3100000000000000000000000000, '2024-05-02 11:08:40', NULL, 1);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `contactno` bigint(11) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `shippingAddress` longtext DEFAULT NULL,
  `shippingState` varchar(255) DEFAULT NULL,
  `shippingCity` varchar(255) DEFAULT NULL,
  `shippingPincode` int(11) DEFAULT NULL,
  `billingAddress` longtext DEFAULT NULL,
  `billingState` varchar(255) DEFAULT NULL,
  `billingCity` varchar(255) DEFAULT NULL,
  `billingPincode` int(11) DEFAULT NULL,
  `regDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `updationDate` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `contactno`, `password`, `shippingAddress`, `shippingState`, `shippingCity`, `shippingPincode`, `billingAddress`, `billingState`, `billingCity`, `billingPincode`, `regDate`, `updationDate`) VALUES
(2, 'Amit ', 'amit@gmail.com', 8285703355, '5c428d8875d2948607f3e3fe134d71b4', '', '', '', 0, '', '', '', 0, '2017-03-15 17:21:22', ''),
(3, 'hg', 'hgfhgf@gmass.com', 1121312312, '827ccb0eea8a706c4c34a16891f84e7b', '', '', '', 0, '', '', '', 0, '2018-04-29 09:30:32', ''),
(4, 'Hans Stephen Go', 'hanstephengo11@gmail.com', 921698153, '827ccb0eea8a706c4c34a16891f84e7b', 'asd', 'asd', 'asd', 0, 'asd', 'asd', 'asd', 0, '2024-04-30 17:29:01', NULL),
(5, 'Admin', '12345@gmail.com', 123456789, '827ccb0eea8a706c4c34a16891f84e7b', '123', '123', '123', 123, '123', '123', '123', 123, '2024-05-02 10:37:15', NULL),
(6, 'demo', 'demo@gmail.com', 12345, 'fe01ce2a7fbac8fafaed7c982a04e229', 'demo', 'demo', 'demo', 0, 'demo', 'demo', 'demo', 0, '2024-05-02 10:45:27', NULL),
(7, 'demo1', 'demo1@gmail.com', 12345, 'fe01ce2a7fbac8fafaed7c982a04e229', 'demo', 'demo', 'demo', 0, 'demo', 'demo', 'demo', 0, '2024-05-02 10:46:05', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `wishlist`
--

CREATE TABLE `wishlist` (
  `id` int(11) NOT NULL,
  `userId` int(11) DEFAULT NULL,
  `productId` int(11) DEFAULT NULL,
  `postingDate` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `wishlist`
--

INSERT INTO `wishlist` (`id`, `userId`, `productId`, `postingDate`) VALUES
(1, 1, 0, '2017-02-27 18:53:17');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `category`
--
ALTER TABLE `category`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `ordertrackhistory`
--
ALTER TABLE `ordertrackhistory`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `productreviews`
--
ALTER TABLE `productreviews`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `subcategory`
--
ALTER TABLE `subcategory`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `userlog`
--
ALTER TABLE `userlog`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `wishlist`
--
ALTER TABLE `wishlist`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `category`
--
ALTER TABLE `category`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `ordertrackhistory`
--
ALTER TABLE `ordertrackhistory`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `productreviews`
--
ALTER TABLE `productreviews`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=65;

--
-- AUTO_INCREMENT for table `subcategory`
--
ALTER TABLE `subcategory`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT for table `userlog`
--
ALTER TABLE `userlog`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=45;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `wishlist`
--
ALTER TABLE `wishlist`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
