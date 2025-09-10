-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3309
-- Generation Time: Sep 09, 2025 at 01:39 PM
-- Server version: 10.4.24-MariaDB
-- PHP Version: 8.1.6

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `mitnewsletterkushal`
--

-- --------------------------------------------------------

--
-- Table structure for table `admins`
--

CREATE TABLE `admins` (
  `id` int(11) NOT NULL,
  `username` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `full_name` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admins`
--

INSERT INTO `admins` (`id`, `username`, `full_name`, `password`, `created_at`) VALUES
(1, 'admin', 'Kushal Kamble', '$2y$10$z0PgXNPc8MX1pWU25AKzjuMuplf.41EMJwUP5C9uNHVUDsGPWKz6W', '2025-08-11 06:54:42');

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `slug`, `description`, `created_at`) VALUES
(1, 'This weeks insights', 'this-weeks-insights', NULL, '2025-08-28 07:39:01'),
(2, 'Quick bytes', 'quick-bytes', NULL, '2025-08-28 07:39:01'),
(3, 'AI tip of the week', 'ai-tip-week', NULL, '2025-08-28 07:39:01'),
(4, 'Toolbox', 'toolbox', NULL, '2025-08-28 07:39:01'),
(5, 'Market news', 'market-news', NULL, '2025-08-28 07:39:01'),
(6, 'Wellnessbyte', 'wellnessbyte', NULL, '2025-08-28 07:39:01'),
(7, 'Quote of the day', 'quote-of-the-day', NULL, '2025-08-28 07:39:01');

-- --------------------------------------------------------

--
-- Table structure for table `component_master`
--

CREATE TABLE `component_master` (
  `id` int(11) NOT NULL,
  `category_id` int(11) NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `subcategory` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `content_type` enum('text','image','video','link','mixed') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'text',
  `content` longtext COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `used_in` tinyint(1) DEFAULT 0,
  `used_in_post_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp(),
  `media_file` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('draft','published') COLLATE utf8mb4_unicode_ci DEFAULT 'draft'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `component_master`
--

INSERT INTO `component_master` (`id`, `category_id`, `title`, `subcategory`, `content_type`, `content`, `used_in`, `used_in_post_id`, `created_at`, `updated_at`, `media_file`, `status`) VALUES
(4, 1, 'Sample Insight KUSHAL', 'Sample Insight', 'text', 'TEST KAMBLE', 1, NULL, '2025-08-29 09:19:08', '2025-08-29 09:33:27', NULL, 'draft'),
(6, 2, 'Quick test title', 'Quick test subcategory', 'text', '', 1, NULL, '2025-09-02 04:36:22', '2025-09-02 06:55:03', NULL, 'draft'),
(8, 7, 'Quote motivation test', 'Quote motivation test', 'image', 'New joiner integration and faster productivity', 1, NULL, '2025-09-03 07:21:41', '2025-09-03 07:32:10', NULL, 'draft'),
(9, 5, 'Market News title', 'Market News subcategory', 'image', 'subcategory Sales team capabilities through targeted skill development', 1, NULL, '2025-09-03 07:22:39', '2025-09-04 05:41:55', NULL, 'draft'),
(10, 3, 'friday ai', 'friday ai sub', 'text', '<p><strong>✨ Welcome to Our Awesome AI-Powered Portal 🎉</strong><br />\\r\\n👋 Hello <strong>User</strong>,</p>\\r\\n\\r\\n<p>We&rsquo;re super excited to have you here! 💡 This editor allows you to create rich content with style, emojis, and smart formatting. 😍 Plus, with the power of AI tools 🤖, you can now write faster, smarter, and more creatively than ever before.</p>\\r\\n\\r\\n<p>🚀 Key Features You&rsquo;ll Love</p>\\r\\n\\r\\n<ul>\\r\\n	<li>✅ Write &amp; Edit with bold, italic, and underline</li>\\r\\n	<li>✅ Insert links 🔗, images 🖼️, and tables 📊</li>\\r\\n	<li>✅ Organize your work with lists:</li>\\r\\n	<li>🎯 Stay focused on your goals</li>\\r\\n</ul>\\r\\n\\r\\n<p>📌 Keep your notes handy</p>\\r\\n\\r\\n<ol>\\r\\n	<li>🕒 Save valuable time</li>\\r\\n	<li>🤖 How AI Tools Can Help You</li>\\r\\n	<li>📝 Content Writing: Generate blogs, articles, and social posts in seconds.</li>\\r\\n	<li>🎨 Creative Ideas: Get smart suggestions for designs, campaigns, and brainstorming.</li>\\r\\n	<li>📊 Data Insights: Let AI summarize reports and highlight key points.</li>\\r\\n	<li>🌐 Language Support: Instantly translate and reach global audiences.</li>\\r\\n</ol>\\r\\n\\r\\n<p>💬 Smart Chatbots: Provide 24/7 customer support automatically.</p>\\r\\n\\r\\n<p>💡 Pro Tips</p>\\r\\n\\r\\n<ol>\\r\\n	<li>✍️ Start with a clear headline &amp; add a short summary.</li>\\r\\n	<li>🧩 Use sections (H2/H3) to keep content structured.</li>\\r\\n	<li>🔁 Iterate quickly&mdash;draft, refine, and publish.</li>\\r\\n	<li>🚦 Ready to create something amazing? Hit &ldquo;Save&rdquo; 💾, share 📤, and inspire your audience today! 🌟</li>\\r\\n</ol>\\r\\n', 1, NULL, '2025-09-04 05:55:42', '2025-09-04 05:57:27', '1756965342_Admission-mob-Banner (61).jpg', 'published'),
(11, 4, 'Tool September ', 'Tool September  Subcategory ', 'text', 'test', 0, NULL, '2025-09-04 07:36:03', NULL, NULL, 'draft'),
(12, 6, 'Wellness Title', 'Wellness New Subcategory', 'text', 'test', 1, NULL, '2025-09-04 08:23:30', '2025-09-04 08:27:26', NULL, 'draft'),
(13, 1, 'This Week Insights Title', 'This Week Insights Title Subcategory', 'text', 'This Week Insights Content', 0, NULL, '2025-09-04 08:38:20', NULL, NULL, 'draft');

-- --------------------------------------------------------

--
-- Table structure for table `newsletter_logs`
--

CREATE TABLE `newsletter_logs` (
  `id` int(11) NOT NULL,
  `newsletter_id` int(11) DEFAULT NULL,
  `subscriber_email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('sent','failed') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'sent',
  `error_msg` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sent_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `newsletter_logs`
--

INSERT INTO `newsletter_logs` (`id`, `newsletter_id`, `subscriber_email`, `status`, `error_msg`, `sent_at`) VALUES
(1, 1, 'kushal.kamble@mitsde.com', 'sent', NULL, '2025-08-29 08:52:38'),
(2, 2, 'kushal.kamble@mitsde.com', 'sent', NULL, '2025-08-29 09:33:31'),
(3, 3, 'kushal.kamble@mitsde.com', 'sent', NULL, '2025-08-29 09:50:32'),
(4, 4, 'kushal.kamble@mitsde.com', 'sent', NULL, '2025-08-29 10:05:46'),
(5, NULL, 'kushal.kamble@mitsde.com', 'sent', NULL, '2025-08-29 10:21:27'),
(6, NULL, 'kushal.kamble@mitsde.com', 'sent', NULL, '2025-08-30 11:43:32'),
(7, NULL, 'kushal.kamble@mitsde.com', 'sent', NULL, '2025-08-30 11:49:23'),
(8, NULL, 'kushal.kamble@mitsde.com', 'sent', NULL, '2025-08-30 11:49:31'),
(9, 9, 'kushal.kamble@mitsde.com', 'sent', NULL, '2025-09-02 06:55:08'),
(10, 9, 'kushal.kamble1806@gmail.com', 'sent', NULL, '2025-09-02 06:55:12'),
(11, 9, 'manager1@gmail.com', 'sent', NULL, '2025-09-02 06:55:16'),
(12, 9, 'samirraut@gmail.com', 'sent', NULL, '2025-09-02 06:55:21'),
(13, 10, 'kushal.kamble@mitsde.com', 'sent', NULL, '2025-09-02 08:54:55'),
(14, 10, 'kushal.kamble1806@gmail.com', 'sent', NULL, '2025-09-02 08:55:00'),
(15, 10, 'manager1@gmail.com', 'sent', NULL, '2025-09-02 08:55:04'),
(16, 10, 'samirraut@gmail.com', 'sent', NULL, '2025-09-02 08:55:08'),
(17, 11, 'kushal.kamble@mitsde.com', 'sent', NULL, '2025-09-02 09:02:13'),
(18, 11, 'kushal.kamble1806@gmail.com', 'sent', NULL, '2025-09-02 09:02:17'),
(19, 11, 'manager1@gmail.com', 'sent', NULL, '2025-09-02 09:02:22'),
(20, 11, 'samirraut@gmail.com', 'sent', NULL, '2025-09-02 09:02:26'),
(21, 12, 'kushal.kamble@mitsde.com', 'sent', NULL, '2025-09-03 07:32:14'),
(22, 12, 'kushal.kamble1806@gmail.com', 'sent', NULL, '2025-09-03 07:32:19'),
(23, 12, 'manager1@gmail.com', 'sent', NULL, '2025-09-03 07:32:23'),
(24, 12, 'samirraut@gmail.com', 'sent', NULL, '2025-09-03 07:32:27'),
(25, 13, 'kushal.kamble@mitsde.com', 'sent', NULL, '2025-09-03 08:18:52'),
(26, 13, 'kushal.kamble1806@gmail.com', 'sent', NULL, '2025-09-03 08:18:57'),
(27, 13, 'manager1@gmail.com', 'sent', NULL, '2025-09-03 08:19:01'),
(28, 13, 'samirraut@gmail.com', 'sent', NULL, '2025-09-03 08:19:05'),
(29, 14, 'kushal.kamble@mitsde.com', 'sent', NULL, '2025-09-03 08:31:11'),
(30, 14, 'kushal.kamble1806@gmail.com', 'sent', NULL, '2025-09-03 08:31:15'),
(31, 14, 'manager1@gmail.com', 'sent', NULL, '2025-09-03 08:31:19'),
(32, 14, 'samirraut@gmail.com', 'sent', NULL, '2025-09-03 08:31:24'),
(33, 15, 'kushal.kamble@mitsde.com', 'sent', NULL, '2025-09-03 09:00:02'),
(34, 15, 'kushal.kamble1806@gmail.com', 'sent', NULL, '2025-09-03 09:00:06'),
(35, 15, 'manager1@gmail.com', 'sent', NULL, '2025-09-03 09:00:10'),
(36, 15, 'samirraut@gmail.com', 'sent', NULL, '2025-09-03 09:00:14'),
(37, 17, 'kushal.kamble@mitsde.com', 'sent', NULL, '2025-09-04 05:42:00'),
(38, 17, 'kushal.kamble1806@gmail.com', 'sent', NULL, '2025-09-04 05:42:04'),
(39, 17, 'manager1@gmail.com', 'sent', NULL, '2025-09-04 05:42:09'),
(40, 17, 'samirraut@gmail.com', 'sent', NULL, '2025-09-04 05:42:14'),
(41, 17, 'admin@example.com', 'sent', NULL, '2025-09-04 05:42:18'),
(42, 18, 'kushal.kamble@mitsde.com', 'sent', NULL, '2025-09-04 05:57:31'),
(43, 18, 'kushal.kamble1806@gmail.com', 'sent', NULL, '2025-09-04 05:57:35'),
(44, 18, 'manager1@gmail.com', 'sent', NULL, '2025-09-04 05:57:39'),
(45, 18, 'samirraut@gmail.com', 'sent', NULL, '2025-09-04 05:57:43'),
(46, 18, 'admin@example.com', 'sent', NULL, '2025-09-04 05:57:48'),
(47, 19, 'kushal.kamble@mitsde.com', 'sent', NULL, '2025-09-04 06:03:17'),
(48, 19, 'kushal.kamble1806@gmail.com', 'sent', NULL, '2025-09-04 06:03:21'),
(49, 19, 'manager1@gmail.com', 'sent', NULL, '2025-09-04 06:03:25'),
(50, 19, 'samirraut@gmail.com', 'sent', NULL, '2025-09-04 06:03:30'),
(51, 19, 'admin@example.com', 'sent', NULL, '2025-09-04 06:03:35'),
(52, 20, 'kushal.kamble@mitsde.com', 'sent', NULL, '2025-09-04 06:14:43'),
(53, 20, 'kushal.kamble1806@gmail.com', 'sent', NULL, '2025-09-04 06:14:47'),
(54, 20, 'manager1@gmail.com', 'sent', NULL, '2025-09-04 06:14:51'),
(55, 20, 'samirraut@gmail.com', 'sent', NULL, '2025-09-04 06:14:57'),
(56, 20, 'admin@example.com', 'sent', NULL, '2025-09-04 06:15:02'),
(57, 21, 'kushal.kamble@mitsde.com', 'sent', NULL, '2025-09-04 06:51:27'),
(58, 21, 'kushal.kamble1806@gmail.com', 'sent', NULL, '2025-09-04 06:51:31'),
(59, 21, 'manager1@gmail.com', 'sent', NULL, '2025-09-04 06:51:36'),
(60, 21, 'samirraut@gmail.com', 'sent', NULL, '2025-09-04 06:51:40'),
(61, 21, 'admin@example.com', 'sent', NULL, '2025-09-04 06:51:45'),
(62, 22, 'kushal.kamble@mitsde.com', 'sent', NULL, '2025-09-04 07:11:31'),
(63, 22, 'kushal.kamble1806@gmail.com', 'sent', NULL, '2025-09-04 07:11:36'),
(64, 22, 'manager1@gmail.com', 'sent', NULL, '2025-09-04 07:11:40'),
(65, 22, 'samirraut@gmail.com', 'sent', NULL, '2025-09-04 07:11:44'),
(66, 22, 'admin@example.com', 'sent', NULL, '2025-09-04 07:11:48'),
(67, 23, 'kushal.kamble@mitsde.com', 'sent', NULL, '2025-09-04 08:27:30'),
(68, 23, 'kushal.kamble1806@gmail.com', 'sent', NULL, '2025-09-04 08:27:34'),
(69, 23, 'manager1@gmail.com', 'sent', NULL, '2025-09-04 08:27:38'),
(70, 24, 'kushal.kamble@mitsde.com', 'sent', NULL, '2025-09-04 08:44:03'),
(71, 24, 'kushal.kamble1806@gmail.com', 'sent', NULL, '2025-09-04 08:44:07'),
(72, 24, 'manager1@gmail.com', 'sent', NULL, '2025-09-04 08:44:11'),
(73, 25, 'kushal.kamble@mitsde.com', 'sent', NULL, '2025-09-05 05:22:27'),
(74, 25, 'kushal.kamble1806@gmail.com', 'sent', NULL, '2025-09-05 05:22:31'),
(75, 25, 'manager1@gmail.com', 'sent', NULL, '2025-09-05 05:22:35'),
(76, 26, 'kushal.kamble@mitsde.com', 'sent', NULL, '2025-09-05 11:48:13'),
(77, 26, 'kushal.kamble1806@gmail.com', 'sent', NULL, '2025-09-05 11:48:18'),
(78, 26, 'manager1@gmail.com', 'sent', NULL, '2025-09-05 11:48:22'),
(79, 27, 'kushal.kamble@mitsde.com', 'sent', NULL, '2025-09-08 05:01:31'),
(80, 27, 'kushal.kamble1806@gmail.com', 'sent', NULL, '2025-09-08 05:01:39'),
(81, 27, 'manager1@gmail.com', 'sent', NULL, '2025-09-08 05:01:45'),
(82, 28, 'kushal.kamble@mitsde.com', 'sent', NULL, '2025-09-08 08:19:10'),
(83, 28, 'kushal.kamble1806@gmail.com', 'sent', NULL, '2025-09-08 08:19:16'),
(84, 28, 'manager1@gmail.com', 'sent', NULL, '2025-09-08 08:19:23'),
(85, 29, 'kushal.kamble@mitsde.com', 'sent', NULL, '2025-09-08 10:46:43'),
(86, 29, 'kushal.kamble1806@gmail.com', 'sent', NULL, '2025-09-08 10:46:50'),
(87, 29, 'manager1@gmail.com', 'sent', NULL, '2025-09-08 10:46:57'),
(88, 30, 'kushal.kamble@mitsde.com', 'sent', NULL, '2025-09-08 11:13:58'),
(89, 30, 'kushal.kamble1806@gmail.com', 'sent', NULL, '2025-09-08 11:14:05'),
(90, 30, 'manager1@gmail.com', 'sent', NULL, '2025-09-08 11:14:13'),
(91, 31, 'kushal.kamble@mitsde.com', 'sent', NULL, '2025-09-09 10:31:00'),
(92, 31, 'kushal.kamble1806@gmail.com', 'sent', NULL, '2025-09-09 10:31:06'),
(93, 31, 'manager1@gmail.com', 'sent', NULL, '2025-09-09 10:31:11');

-- --------------------------------------------------------

--
-- Table structure for table `newsletter_master`
--

CREATE TABLE `newsletter_master` (
  `id` int(11) NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `category_id` int(11) DEFAULT NULL,
  `subcategory` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `editor_content` longtext COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `image` varchar(1000) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `video` varchar(1000) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `links` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`links`)),
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp(),
  `scheduled_at` datetime DEFAULT NULL,
  `sent_status` enum('pending','sent','failed') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `newsletter_master`
--

INSERT INTO `newsletter_master` (`id`, `title`, `category_id`, `subcategory`, `editor_content`, `image`, `video`, `links`, `created_at`, `updated_at`, `scheduled_at`, `sent_status`) VALUES
(1, 'Test Newsletter', 4, 'ainews', '<p><strong>&lt;h2&gt;🚀 Weekly Tech Digest&lt;/h2&gt;<br />\r\n&lt;p&gt;Hello &lt;strong&gt;Subscribers&lt;/strong&gt;,&lt;/p&gt;<br />\r\n&lt;p&gt;Welcome to this week&rsquo;s &lt;em&gt;newsletter&lt;/em&gt;! Here&rsquo;s what&rsquo;s new:&lt;/p&gt;</strong></p>\r\n\r\n<p><strong>&lt;ul&gt;<br />\r\n&nbsp; &lt;li&gt;&lt;b&gt;AI Tip of the Week:&lt;/b&gt; Use &lt;i&gt;ChatGPT&lt;/i&gt; for faster debugging.&lt;/li&gt;<br />\r\n&nbsp; &lt;li&gt;&lt;b&gt;Toolbox:&lt;/b&gt; Try &lt;a href=&quot;https://www.postman.com/&quot; target=&quot;_blank&quot;&gt;Postman&lt;/a&gt; for API testing.&lt;/li&gt;<br />\r\n&nbsp; &lt;li&gt;&lt;b&gt;Wellness Byte:&lt;/b&gt; Take a 5-min break every hour for focus.&lt;/li&gt;<br />\r\n&lt;/ul&gt;</strong></p>\r\n\r\n<p><strong>&lt;blockquote&gt;<br />\r\n&nbsp; &quot;The best way to predict the future is to invent it.&quot; &ndash; Alan Kay<br />\r\n&lt;/blockquote&gt;</strong></p>\r\n\r\n<p><strong>&lt;p&gt;Thanks for reading, stay tuned for more updates! 🌟&lt;/p&gt;</strong><br />\r\n&nbsp;</p>\r\n', 'https://chsculture.org/wp-content/uploads/2021/12/Newsletter.png', '', '{\"post_id\":3,\"post_url\":\"http://localhost/newsletter-project-vishal/public/post.php?id=3\"}', '2025-08-29 08:52:33', '2025-08-29 08:52:38', NULL, 'sent'),
(2, 'Test Newsletter Vishal', 1, '', '<p>&lt;h2&gt;🚀 Weekly Tech Digest&lt;/h2&gt;<br />\r\n&lt;p&gt;Hello &lt;strong&gt;Subscribers&lt;/strong&gt;,&lt;/p&gt;<br />\r\n&lt;p&gt;Welcome to this week&rsquo;s &lt;em&gt;newsletter&lt;/em&gt;! Here&rsquo;s what&rsquo;s new:&lt;/p&gt;</p>\r\n\r\n<p>&lt;ul&gt;<br />\r\n&nbsp; &lt;li&gt;&lt;b&gt;AI Tip of the Week:&lt;/b&gt; Use &lt;i&gt;ChatGPT KUSHAL&lt;/i&gt; for faster debugging.&lt;/li&gt;<br />\r\n&nbsp; &lt;li&gt;&lt;b&gt;Toolbox:&lt;/b&gt; Try &lt;a href=&quot;https://www.postman.com/&quot; target=&quot;_blank&quot;&gt;Postman&lt;/a&gt; for API testing.&lt;/li&gt;<br />\r\n&nbsp; &lt;li&gt;&lt;b&gt;Wellness Byte:&lt;/b&gt; Take a 5-min break every hour for focus.&lt;/li&gt;<br />\r\n&lt;/ul&gt;</p>\r\n\r\n<p>&lt;blockquote&gt;<br />\r\n&nbsp; &quot;The best way to predict the future is to invent it.&quot; &ndash; Alan Kay<br />\r\n&lt;/blockquote&gt;</p>\r\n\r\n<p>&lt;p&gt;Thanks for reading, stay tuned for more updates! 🌟&lt;/p&gt;<br />\r\n&nbsp;</p>\r\n', 'https://chsculture.org/wp-content/uploads/2021/12/Newsletter.png', 'https://youtube.com/shorts/3L3cCwn5xaI?si=UyWA9xkWKFbeeYdD', '{\"post_id\":5,\"post_url\":\"http://localhost/newsletter-project-vishal/public/post.php?id=5\"}', '2025-08-29 09:33:26', '2025-08-29 09:33:31', NULL, 'sent'),
(3, 'Salman Khan', 1, 'Sallu', '<p>&lt;h2&gt;🚀 Weekly Tech Digest&lt;/h2&gt;<br />\r\n&lt;p&gt;Hello &lt;strong&gt;Subscribers&lt;/strong&gt;,&lt;/p&gt;<br />\r\n&lt;p&gt;Welcome to this week&rsquo;s &lt;em&gt;newsletter&lt;/em&gt;! Here&rsquo;s what&rsquo;s new:&lt;/p&gt;</p>\r\n\r\n<p>&lt;ul&gt;<br />\r\n&nbsp; &lt;li&gt;&lt;b&gt;AI Tip of the Week:&lt;/b&gt; Use &lt;i&gt;ChatGPT&lt;/i&gt; for faster debugging.&lt;/li&gt;<br />\r\n&nbsp; &lt;li&gt;&lt;b&gt;Toolbox:&lt;/b&gt; Try &lt;a href=&quot;https://www.postman.com/&quot; target=&quot;_blank&quot;&gt;Postman&lt;/a&gt; for API testing.&lt;/li&gt;<br />\r\n&nbsp; &lt;li&gt;&lt;b&gt;Wellness Byte:&lt;/b&gt; Take a 5-min break every hour for focus.&lt;/li&gt;<br />\r\n&lt;/ul&gt;</p>\r\n\r\n<p>&lt;blockquote&gt;<br />\r\n&nbsp; &quot;The best way to predict the future is to invent it.&quot; &ndash; Alan Kay<br />\r\n&lt;/blockquote&gt;</p>\r\n\r\n<p>&lt;p&gt;Thanks for reading, stay tuned for more updates! 🌟&lt;/p&gt;<br />\r\n&nbsp;</p>\r\n', 'https://mitsde.com/assets/images/homeimages/MITSDE-Banner.jpg', 'https://youtube.com/shorts/3L3cCwn5xaI?si=UyWA9xkWKFbeeYdD', '{\"post_id\":3,\"post_url\":\"http://localhost/newsletter-project-vishal/public/post.php?id=3\"}', '2025-08-29 09:50:23', '2025-08-29 09:50:32', NULL, 'sent'),
(4, 'Shahid Kapoor', 4, 'Quick XYZ', '<p>&lt;h2&gt;🚀 Weekly Tech Digest&lt;/h2&gt;<br />\r\n&lt;p&gt;Hello &lt;strong&gt;Subscribers&lt;/strong&gt;,&lt;/p&gt;<br />\r\n&lt;p&gt;Welcome to this week&rsquo;s &lt;em&gt;newsletter Kushal&lt;/em&gt;! Here&rsquo;s what&rsquo;s new:&lt;/p&gt;</p>\r\n\r\n<p>&lt;ul&gt;<br />\r\n&nbsp; &lt;li&gt;&lt;b&gt;AI Tip of the Week:&lt;/b&gt; Use &lt;i&gt;ChatGPT Kushal bhai&lt;/i&gt; for faster debugging.&lt;/li&gt;<br />\r\n&nbsp; &lt;li&gt;&lt;b&gt;Toolbox:&lt;/b&gt; Try &lt;a href=&quot;https://www.postman.com/&quot; target=&quot;_blank&quot;&gt;Postman&lt;/a&gt; for API testing.&lt;/li&gt;<br />\r\n&nbsp; &lt;li&gt;&lt;b&gt;Wellness Byte:&lt;/b&gt; Take a 5-min break every hour for focus.&lt;/li&gt;<br />\r\n&lt;/ul&gt;</p>\r\n\r\n<p>&lt;blockquote&gt;<br />\r\n&nbsp; &quot;The best way to predict the future is to invent it.&quot; &ndash; Alan Kay<br />\r\n&lt;/blockquote&gt;</p>\r\n\r\n<p>&lt;p&gt;Thanks for reading, stay tuned for more updates! 🌟&lt;/p&gt;<br />\r\n&nbsp;</p>\r\n', 'https://chsculture.org/wp-content/uploads/2021/12/Newsletter.png', 'https://youtube.com/shorts/3L3cCwn5xaI?si=UyWA9xkWKFbeeYdD', '{\"post_id\":3,\"post_url\":\"http://localhost/newsletter-project-vishal/public/post.php?id=3\"}', '2025-08-29 10:05:39', '2025-08-29 10:05:46', NULL, 'sent'),
(9, 'lms', 2, 'lms subtitle', '<p>abhi test test lms</p>\r\n', 'https://chsculture.org/wp-content/uploads/2021/12/Newsletter.png', '', '{\"post_id\":7,\"post_url\":\"http://localhost/newsletter-project-vishal/public/post.php?id=7\"}', '2025-09-02 06:55:03', '2025-09-02 06:55:21', NULL, 'sent'),
(10, 'September', 6, 'well sep', '<p>🚀 <strong>Key Features You&rsquo;ll Love</strong></p>\r\n\r\n<p>✅ Write &amp; Edit rich text with <strong>bold</strong>, <em>italic</em>, and &lt;u&gt;underline&lt;/u&gt;<br />\r\n✅ Insert <strong>links 🔗</strong>, images 🖼️, and tables 📊<br />\r\n✅ Organize ideas with <strong>lists</strong>:</p>\r\n\r\n<ul>\r\n	<li>\r\n	<p>🎯 Focus on your goals</p>\r\n	</li>\r\n	<li>\r\n	<p>📌 Keep notes handy</p>\r\n	</li>\r\n	<li>\r\n	<p>🕒 Save time</p>\r\n	</li>\r\n</ul>\r\n', '', '', '{\"post_id\":8,\"post_url\":\"http://localhost/newsletter-project-vishal/public/post.php?id=8\"}', '2025-09-02 08:54:51', '2025-09-02 08:55:08', NULL, 'sent'),
(11, 'june', 6, 'june test', '<p><strong>✨ Welcome to Our Awesome AI-Powered Portal 🎉</strong></p>\r\n\r\n<p>👋 Hello User,</p>\r\n\r\n<p>We&rsquo;re super excited to have you here! 💡<br />\r\nThis editor allows you to create rich content with style, emojis, and smart formatting. 😍<br />\r\nPlus, with the power of AI tools 🤖, you can now write faster, smarter, and more creatively than ever before.</p>\r\n\r\n<hr />\r\n<p>🚀 Key Features You&rsquo;ll Love</p>\r\n\r\n<ol>\r\n	<li>✅ Write &amp; Edit content with bold, italic, and underline</li>\r\n	<li>✅ Insert links 🔗, images 🖼️, and tables 📊</li>\r\n	<li>✅ Organize your work with lists:</li>\r\n</ol>\r\n\r\n<p>🎯 Stay focused on your goals<br />\r\n📌 Keep your notes handy<br />\r\n🕒 Save valuable time</p>\r\n\r\n<hr />\r\n<p>🤖 How AI Tools Can Help You</p>\r\n\r\n<ul>\r\n	<li>📝 Content Writing: Generate blogs, articles, and social posts in seconds.</li>\r\n	<li>🎨 Creative Ideas: Get smart suggestions for designs, campaigns, and brainstorming.</li>\r\n	<li>📊 Data Insights: Let AI summarize reports and highlight key points.</li>\r\n	<li>🌐 Language Support: Instantly translate and reach global audiences.</li>\r\n	<li>💬 Smart Chatbots: Provide 24/7 customer support automatically.</li>\r\n</ul>\r\n', '', '', '{\"post_id\":8,\"post_url\":\"http://localhost/newsletter-project-vishal/public/post.php?id=8\"}', '2025-09-02 09:02:09', '2025-09-02 09:02:26', NULL, 'sent'),
(12, 'Quote title', 7, 'Quote Subcategory title', '<p>✨ Welcome to Our Awesome AI-Powered Portal 🎉</p>\r\n\r\n<p>👋 Hello User,</p>\r\n\r\n<p>We&rsquo;re super excited to have you here! 💡 This editor allows you to create rich content with style, emojis, and smart formatting. 😍 Plus, with the power of AI tools 🤖, you can now write faster, smarter, and more creatively than ever before.</p>\r\n\r\n<p>🚀 Key Features You&rsquo;ll Love</p>\r\n\r\n<ul>\r\n	<li>\r\n	<p>✅ Write &amp; Edit with bold, italic, and underline</p>\r\n	</li>\r\n	<li>\r\n	<p>✅ Insert links 🔗, images 🖼️, and tables 📊</p>\r\n	</li>\r\n	<li>\r\n	<p>✅ Organize your work with lists:</p>\r\n\r\n	<ul>\r\n		<li>\r\n		<p>🎯 Stay focused on your goals</p>\r\n		</li>\r\n		<li>\r\n		<p>📌 Keep your notes handy</p>\r\n		</li>\r\n		<li>\r\n		<p>🕒 Save valuable time</p>\r\n		</li>\r\n	</ul>\r\n	</li>\r\n</ul>\r\n\r\n<p>🤖 How AI Tools Can Help You</p>\r\n\r\n<ul>\r\n	<li>\r\n	<p>📝 Content Writing: Generate blogs, articles, and social posts in seconds.</p>\r\n	</li>\r\n	<li>\r\n	<p>🎨 Creative Ideas: Get smart suggestions for designs, campaigns, and brainstorming.</p>\r\n	</li>\r\n	<li>\r\n	<p>📊 Data Insights: Let AI summarize reports and highlight key points.</p>\r\n	</li>\r\n	<li>\r\n	<p>🌐 Language Support: Instantly translate and reach global audiences.</p>\r\n	</li>\r\n	<li>\r\n	<p>💬 Smart Chatbots: Provide 24/7 customer support automatically.</p>\r\n	</li>\r\n</ul>\r\n\r\n<p>💡 Pro Tips</p>\r\n\r\n<ul>\r\n	<li>\r\n	<p>✍️ Start with a clear headline &amp; add a short summary.</p>\r\n	</li>\r\n	<li>\r\n	<p>🧩 Use sections (H2/H3) to keep content structured.</p>\r\n	</li>\r\n	<li>\r\n	<p>🔁 Iterate quickly&mdash;draft, refine, and publish.</p>\r\n	</li>\r\n</ul>\r\n\r\n<p>🚦 Ready to create something amazing? Hit &ldquo;Save&rdquo; 💾, share 📤, and inspire your audience today! 🌟</p>\r\n', '', '', '{\"post_id\":9,\"post_url\":\"http://localhost/newsletter-project-vishal/public/post.php?id=9\"}', '2025-09-03 07:32:10', '2025-09-03 07:32:28', NULL, 'sent'),
(13, 'Quote title', 7, 'Quote Subcategory title', '<p>✨ Welcome to Our Awesome AI-Powered Portal 🎉</p>\r\n\r\n<p>👋 Hello User,</p>\r\n\r\n<p>We&rsquo;re super excited to have you here! 💡 This editor allows you to create rich content with style, emojis, and smart formatting. 😍 Plus, with the power of AI tools 🤖, you can now write faster, smarter, and more creatively than ever before.</p>\r\n\r\n<p>🚀 Key Features You&rsquo;ll Love</p>\r\n\r\n<ul>\r\n	<li>\r\n	<p>✅ Write &amp; Edit with bold, italic, and underline</p>\r\n	</li>\r\n	<li>\r\n	<p>✅ Insert links 🔗, images 🖼️, and tables 📊</p>\r\n	</li>\r\n	<li>\r\n	<p>✅ Organize your work with lists:</p>\r\n\r\n	<ul>\r\n		<li>\r\n		<p>🎯 Stay focused on your goals</p>\r\n		</li>\r\n		<li>\r\n		<p>📌 Keep your notes handy</p>\r\n		</li>\r\n		<li>\r\n		<p>🕒 Save valuable time</p>\r\n		</li>\r\n	</ul>\r\n	</li>\r\n</ul>\r\n\r\n<p>🤖 How AI Tools Can Help You</p>\r\n\r\n<ul>\r\n	<li>\r\n	<p>📝 Content Writing: Generate blogs, articles, and social posts in seconds.</p>\r\n	</li>\r\n	<li>\r\n	<p>🎨 Creative Ideas: Get smart suggestions for designs, campaigns, and brainstorming.</p>\r\n	</li>\r\n	<li>\r\n	<p>📊 Data Insights: Let AI summarize reports and highlight key points.</p>\r\n	</li>\r\n	<li>\r\n	<p>🌐 Language Support: Instantly translate and reach global audiences.</p>\r\n	</li>\r\n	<li>\r\n	<p>💬 Smart Chatbots: Provide 24/7 customer support automatically.</p>\r\n	</li>\r\n</ul>\r\n\r\n<p>💡 Pro Tips</p>\r\n\r\n<ul>\r\n	<li>\r\n	<p>✍️ Start with a clear headline &amp; add a short summary.</p>\r\n	</li>\r\n	<li>\r\n	<p>🧩 Use sections (H2/H3) to keep content structured.</p>\r\n	</li>\r\n	<li>\r\n	<p>🔁 Iterate quickly&mdash;draft, refine, and publish.</p>\r\n	</li>\r\n</ul>\r\n\r\n<p>🚦 Ready to create something amazing? Hit &ldquo;Save&rdquo; 💾, share 📤, and inspire your audience today! 🌟</p>\r\n', '', '', '{\"post_id\":9,\"post_url\":\"http://localhost/newsletter-project-vishal/public/post.php?id=9\"}', '2025-09-03 08:18:48', '2025-09-03 08:19:06', NULL, 'sent'),
(14, '1', 1, 'new', '<h2><strong>✨ Welcome to Our Awesome AI-Powered Portal 🎉</strong></h2><p>👋 Hello<strong> User,</strong></p><p>We’re super excited to have you here! 💡 This editor allows you to create rich content with style, emojis, and smart formatting. 😍 Plus, with the power of AI tools 🤖, you can now write faster, smarter, and more creatively than ever before.</p><p>🚀 Key Features You’ll Love</p><ul><li>✅ Write &amp; Edit with bold, italic, and underline</li><li>✅ Insert links 🔗, images 🖼️, and tables 📊</li><li>✅ Organize your work with lists:</li></ul><p>🎯 Stay focused on your goals</p><ol><li>📌 Keep your notes handy</li><li>🕒 Save valuable time</li><li>🤖 How AI Tools Can Help You</li><li>📝 Content Writing: Generate blogs, articles, and social posts in seconds.</li><li>🎨 Creative Ideas: Get smart suggestions for designs, campaigns, and brainstorming.</li><li>📊 Data Insights: Let AI summarize reports and highlight key points.</li><li>🌐 Language Support: Instantly translate and reach global audiences.</li></ol><p>💬 Smart Chatbots: Provide 24/7 customer support automatically.</p><ul><li>💡 Pro Tips</li><li>✍️ Start with a clear headline &amp; add a short summary.</li><li>🧩 Use sections (H2/H3) to keep content structured.</li><li>🔁 Iterate quickly—draft, refine, and publish.</li><li>🚦 Ready to create something amazing? Hit “Save” 💾, share 📤, and inspire your audience today! 🌟</li></ul><p><a href=\"https://mitsde.com/assets/images/homeimages/MITSDE-Banner.jpg\">https://mitsde.com/assets/images/homeimages/MITSDE-Banner.jpg</a></p><p>&nbsp;</p>', '', '', '{\"post_id\":9,\"post_url\":\"http://localhost/newsletter-project-vishal/public/post.php?id=9\"}', '2025-09-03 08:31:07', '2025-09-03 08:31:24', NULL, 'sent'),
(15, '2', 3, '2', '<p>&nbsp;</p><p>&nbsp;</p><p>&nbsp;</p><figure class=\"image\"><img src=\"http://localhost/uploads/1756889961_30-day-Picsart-AiImageEnhancer.jpg\"></figure><p>&nbsp;</p><p>&nbsp;</p>', '', '', '{\"post_id\":9,\"post_url\":\"http://localhost/newsletter-project-vishal/public/post.php?id=9\"}', '2025-09-03 08:59:58', '2025-09-03 09:00:15', NULL, 'sent'),
(16, 'cron check', NULL, '', '<p>✨ Welcome to Our Awesome AI-Powered Portal 🎉</p>\n\n<p>👋 Hello User,</p>\n\n<p>We&rsquo;re super excited to have you here! 💡 This editor allows you to create rich content with style, emojis, and smart formatting. 😍 Plus, with the power of AI tools 🤖, you can now write faster, smarter, and more creatively than ever before.</p>\n\n<p>🚀 Key Features You&rsquo;ll Love</p>\n\n<p>✅ Write &amp; Edit with bold, italic, and underline</p>\n\n<p>✅ Insert links 🔗, images 🖼️, and tables 📊</p>\n\n<p>✅ Organize your work with lists:</p>\n\n<p>🎯 Stay focused on your goals</p>\n\n<p>📌 Keep your notes handy</p>\n\n<p>🕒 Save valuable time</p>\n\n<p>🤖 How AI Tools Can Help You</p>\n\n<p>📝 Content Writing: Generate blogs, articles, and social posts in seconds.</p>\n\n<p>🎨 Creative Ideas: Get smart suggestions for designs, campaigns, and brainstorming.</p>\n\n<p>📊 Data Insights: Let AI summarize reports and highlight key points.</p>\n\n<p>🌐 Language Support: Instantly translate and reach global audiences.</p>\n\n<p>💬 Smart Chatbots: Provide 24/7 customer support automatically.</p>\n\n<p>💡 Pro Tips</p>\n\n<p>✍️ Start with a clear headline &amp; add a short summary.</p>\n\n<p>🧩 Use sections (H2/H3) to keep content structured.</p>\n\n<p>🔁 Iterate quickly&mdash;draft, refine, and publish.</p>\n\n<p>🚦 Ready to create something amazing? Hit &ldquo;Save&rdquo; 💾, share 📤, and inspire your audience today! 🌟</p>\n', '', '', '{\"post_id\":9,\"post_url\":\"http://localhost/newsletter-project-vishal/public/post.php?id=9\"}', '2025-09-03 10:02:36', '2025-09-03 10:26:08', '2025-09-03 15:40:00', 'pending'),
(17, '3', 5, 'test', '<p>✨ Welcome to Our Awesome AI-Powered Portal 🎉</p>\r\n\r\n<p>👋 Hello User,</p>\r\n\r\n<p>We&rsquo;re super excited to have you here! 💡 This editor allows you to create rich content with style, emojis, and smart formatting. 😍 Plus, with the power of AI tools 🤖, you can now write faster, smarter, and more creatively than ever before.</p>\r\n\r\n<p>🚀 Key Features You&rsquo;ll Love</p>\r\n\r\n<p>✅ Write &amp; Edit with bold, italic, and underline</p>\r\n\r\n<p>✅ Insert links 🔗, images 🖼️, and tables 📊</p>\r\n\r\n<p>✅ Organize your work with lists:</p>\r\n\r\n<p>🎯 Stay focused on your goals</p>\r\n\r\n<p>📌 Keep your notes handy</p>\r\n\r\n<p>🕒 Save valuable time</p>\r\n\r\n<p>🤖 How AI Tools Can Help You</p>\r\n\r\n<p>📝 Content Writing: Generate blogs, articles, and social posts in seconds.</p>\r\n\r\n<p>🎨 Creative Ideas: Get smart suggestions for designs, campaigns, and brainstorming.</p>\r\n\r\n<p>📊 Data Insights: Let AI summarize reports and highlight key points.</p>\r\n\r\n<p>🌐 Language Support: Instantly translate and reach global audiences.</p>\r\n\r\n<p>💬 Smart Chatbots: Provide 24/7 customer support automatically.</p>\r\n\r\n<p>💡 Pro Tips</p>\r\n\r\n<p>✍️ Start with a clear headline &amp; add a short summary.</p>\r\n\r\n<p>🧩 Use sections (H2/H3) to keep content structured.</p>\r\n\r\n<p>🔁 Iterate quickly&mdash;draft, refine, and publish.</p>\r\n\r\n<p>🚦 Ready to create something amazing? Hit &ldquo;Save&rdquo; 💾, share 📤, and inspire your audience today! 🌟</p>\r\n', '', '', '{\"post_id\":9,\"post_url\":\"http://localhost/mitnewsletter/public/post.php?id=9\"}', '2025-09-04 05:41:55', '2025-09-04 05:42:18', NULL, 'sent'),
(18, 'test ai', 3, 'ainews', '<p>✨ Welcome to Our Awesome AI-Powered Portal 🎉<br />\r\n👋 Hello User,</p>\r\n\r\n<p>We&rsquo;re super excited to have you here! 💡 This editor allows you to create rich content with style, emojis, and smart formatting. 😍 Plus, with the power of AI tools 🤖, you can now write faster, smarter, and more creatively than ever before.</p>\r\n\r\n<p>🚀 Key Features You&rsquo;ll Love</p>\r\n\r\n<ol>\r\n	<li>✅ Write &amp; Edit with bold, italic, and underline</li>\r\n	<li>✅ Insert links 🔗, images 🖼️, and tables 📊</li>\r\n	<li>✅ Organize your work with lists:</li>\r\n	<li>🎯 Stay focused on your goals</li>\r\n</ol>\r\n\r\n<p>📌 Keep your notes handy</p>\r\n\r\n<ul>\r\n	<li>🕒 Save valuable time</li>\r\n	<li>🤖 How AI Tools Can Help You</li>\r\n	<li>📝 Content Writing: Generate blogs, articles, and social posts in seconds.</li>\r\n	<li>🎨 Creative Ideas: Get smart suggestions for designs, campaigns, and brainstorming.</li>\r\n	<li>📊 Data Insights: Let AI summarize reports and highlight key points.</li>\r\n	<li>🌐 Language Support: Instantly translate and reach global audiences.</li>\r\n	<li>💬 Smart Chatbots: Provide 24/7 customer support automatically.</li>\r\n</ul>\r\n\r\n<p>💡 Pro Tips</p>\r\n\r\n<ul>\r\n	<li>✍️ Start with a clear headline &amp; add a short summary.</li>\r\n	<li>🧩 Use sections (H2/H3) to keep content structured.</li>\r\n	<li>🔁 Iterate quickly&mdash;draft, refine, and publish.</li>\r\n</ul>\r\n\r\n<p>🚦 Ready to create something amazing? Hit &ldquo;Save&rdquo; 💾, share 📤, and inspire your audience today! 🌟</p>\r\n', 'https://chsculture.org/wp-content/uploads/2021/12/Newsletter.png', 'https://youtube.com/shorts/3L3cCwn5xaI?si=UyWA9xkWKFbeeYdD', '{\"post_id\":10,\"post_url\":\"http://localhost/mitnewsletter/public/post.php?id=10\"}', '2025-09-04 05:57:27', '2025-09-04 05:57:48', NULL, 'sent'),
(19, '23', 3, 'toootextkushal', '<p>✨ Welcome to Our Awesome AI-Powered Portal 🎉<br />\r\n👋 Hello User,</p>\r\n\r\n<p>We&rsquo;re super excited to have you here! 💡 This editor allows you to create rich content with style, emojis, and smart formatting. 😍 Plus, with the power of AI tools 🤖, you can now write faster, smarter, and more creatively than ever before.</p>\r\n\r\n<p>🚀 Key Features You&rsquo;ll Love</p>\r\n\r\n<p>✅ Write &amp; Edit with bold, italic, and underline<br />\r\n✅ Insert links 🔗, images 🖼️, and tables 📊<br />\r\n✅ Organize your work with lists:<br />\r\n🎯 Stay focused on your goals</p>\r\n\r\n<p>📌 Keep your notes handy<br />\r\n🕒 Save valuable time<br />\r\n🤖 How AI Tools Can Help You<br />\r\n📝 Content Writing: Generate blogs, articles, and social posts in seconds.<br />\r\n🎨 Creative Ideas: Get smart suggestions for designs, campaigns, and brainstorming.<br />\r\n📊 Data Insights: Let AI summarize reports and highlight key points.<br />\r\n🌐 Language Support: Instantly translate and reach global audiences.<br />\r\n💬 Smart Chatbots: Provide 24/7 customer support automatically.</p>\r\n\r\n<p>💡 Pro Tips<br />\r\n✍️ Start with a clear headline &amp; add a short summary.<br />\r\n🧩 Use sections (H2/H3) to keep content structured.<br />\r\n🔁 Iterate quickly&mdash;draft, refine, and publish.<br />\r\n🚦 Ready to create something amazing? Hit &ldquo;Save&rdquo; 💾, share 📤, and inspire your audience today! 🌟</p>\r\n', '', 'https://youtube.com/shorts/3L3cCwn5xaI?si=UyWA9xkWKFbeeYdD', '{\"post_id\":10,\"post_url\":\"http://localhost/mitnewsletter/public/post.php?id=10\"}', '2025-09-04 06:03:13', '2025-09-04 06:03:35', NULL, 'sent'),
(20, '23', 3, 'toootextkushal', '<p>✨ Welcome to Our Awesome AI-Powered Portal 🎉<br />\r\n👋 Hello User,</p>\r\n\r\n<p>We&rsquo;re super excited to have you here! 💡 This editor allows you to create rich content with style, emojis, and smart formatting. 😍 Plus, with the power of AI tools 🤖, you can now write faster, smarter, and more creatively than ever before.</p>\r\n\r\n<p>🚀 Key Features You&rsquo;ll Love</p>\r\n\r\n<p>✅ Write &amp; Edit with bold, italic, and underline<br />\r\n✅ Insert links 🔗, images 🖼️, and tables 📊<br />\r\n✅ Organize your work with lists:<br />\r\n🎯 Stay focused on your goals</p>\r\n\r\n<p>📌 Keep your notes handy<br />\r\n🕒 Save valuable time<br />\r\n🤖 How AI Tools Can Help You<br />\r\n📝 Content Writing: Generate blogs, articles, and social posts in seconds.<br />\r\n🎨 Creative Ideas: Get smart suggestions for designs, campaigns, and brainstorming.<br />\r\n📊 Data Insights: Let AI summarize reports and highlight key points.<br />\r\n🌐 Language Support: Instantly translate and reach global audiences.<br />\r\n💬 Smart Chatbots: Provide 24/7 customer support automatically.</p>\r\n\r\n<p>💡 Pro Tips<br />\r\n✍️ Start with a clear headline &amp; add a short summary.<br />\r\n🧩 Use sections (H2/H3) to keep content structured.<br />\r\n🔁 Iterate quickly&mdash;draft, refine, and publish.<br />\r\n🚦 Ready to create something amazing? Hit &ldquo;Save&rdquo; 💾, share 📤, and inspire your audience today! 🌟</p>\r\n', '', 'https://youtube.com/shorts/3L3cCwn5xaI?si=UyWA9xkWKFbeeYdD', '{\"post_id\":10,\"post_url\":\"http://localhost/mitnewsletter/public/post.php?id=10\"}', '2025-09-04 06:14:39', '2025-09-04 06:15:02', NULL, 'sent'),
(21, 'video test', 3, 'vide test', '<p>✨ Welcome to Our Awesome AI-Powered Portal 🎉<br />\r\n👋 Hello User,</p>\r\n\r\n<p>We&rsquo;re super excited to have you here! 💡 This editor allows you to create rich content with style, emojis, and smart formatting. 😍 Plus, with the power of AI tools 🤖, you can now write faster, smarter, and more creatively than ever before.</p>\r\n\r\n<p>🚀 Key Features You&rsquo;ll Love</p>\r\n\r\n<ul>\r\n	<li>✅ Write &amp; Edit with bold, italic, and underline</li>\r\n	<li>✅ Insert links 🔗, images 🖼️, and tables 📊</li>\r\n	<li>✅ Organize your work with lists:</li>\r\n	<li>🎯 Stay focused on your goals</li>\r\n	<li>📌 Keep your notes handy</li>\r\n	<li>🕒 Save valuable time</li>\r\n	<li>🤖 How AI Tools Can Help You</li>\r\n	<li>📝 Content Writing: Generate blogs, articles, and social posts in seconds.</li>\r\n	<li>🎨 Creative Ideas: Get smart suggestions for designs, campaigns, and brainstorming.</li>\r\n	<li>📊 Data Insights: Let AI summarize reports and highlight key points.</li>\r\n	<li>🌐 Language Support: Instantly translate and reach global audiences.</li>\r\n	<li>💬 Smart Chatbots: Provide 24/7 customer support automatically.</li>\r\n</ul>\r\n\r\n<p>💡 Pro Tips</p>\r\n\r\n<ul>\r\n	<li>✍️ Start with a clear headline &amp; add a short summary.</li>\r\n	<li>🧩 Use sections (H2/H3) to keep content structured.</li>\r\n	<li>🔁 Iterate quickly&mdash;draft, refine, and publish.</li>\r\n</ul>\r\n\r\n<p>🚦 Ready to create something amazing? Hit &ldquo;Save&rdquo; 💾, share 📤, and inspire your audience today! 🌟</p>\r\n', 'https://chsculture.org/wp-content/uploads/2021/12/Newsletter.png', 'https://youtube.com/shorts/n2J2fJy2GRM?si=qUQIJkVpdOPwn_EP', '{\"post_id\":11,\"post_url\":\"http://localhost/mitnewsletter/public/post.php?id=11\"}', '2025-09-04 06:51:23', '2025-09-04 06:51:45', NULL, 'sent'),
(22, 'test12', 3, 'test12', '<p><strong>✨ Welcome to Our Awesome AI-Powered Portal 🎉</strong><br />\r\n👋 Hello <strong>User</strong>,</p>\r\n\r\n<p>We&rsquo;re super excited to have you here! 💡 This editor allows you to create rich content with style, emojis, and smart formatting. 😍 Plus, with the power of AI tools 🤖, you can now write faster, smarter, and more creatively than ever before.</p>\r\n\r\n<p>🚀 Key Features You&rsquo;ll Love</p>\r\n\r\n<ul>\r\n	<li>✅ Write &amp; Edit with bold, italic, and underline</li>\r\n	<li>✅ Insert links 🔗, images 🖼️, and tables 📊</li>\r\n	<li>✅ Organize your work with lists:</li>\r\n	<li>🎯 Stay focused on your goals</li>\r\n</ul>\r\n\r\n<p>📌 Keep your notes handy</p>\r\n\r\n<ul>\r\n	<li>🕒 Save valuable time</li>\r\n	<li>🤖 How AI Tools Can Help You</li>\r\n	<li>📝 Content Writing: Generate blogs, articles, and social posts in seconds.</li>\r\n	<li>🎨 Creative Ideas: Get smart suggestions for designs, campaigns, and brainstorming.</li>\r\n	<li>📊 Data Insights: Let AI summarize reports and highlight key points.</li>\r\n	<li>🌐 Language Support: Instantly translate and reach global audiences.</li>\r\n	<li>💬 Smart Chatbots: Provide 24/7 customer support automatically.</li>\r\n</ul>\r\n\r\n<p>💡 Pro Tips</p>\r\n\r\n<ul>\r\n	<li>✍️ Start with a clear headline &amp; add a short summary.</li>\r\n	<li>🧩 Use sections (H2/H3) to keep content structured.</li>\r\n	<li>🔁 Iterate quickly&mdash;draft, refine, and publish.</li>\r\n</ul>\r\n\r\n<p>🚦 Ready to create something amazing? Hit &ldquo;Save&rdquo; 💾, share 📤, and inspire your audience today! 🌟</p>\r\n', 'https://chsculture.org/wp-content/uploads/2021/12/Newsletter.png', 'https://youtube.com/shorts/3L3cCwn5xaI?si=UyWA9xkWKFbeeYdD', '{\"post_id\":11,\"post_url\":\"http://localhost/mitnewsletter/public/post.php?id=11\"}', '2025-09-04 07:11:27', '2025-09-04 07:11:48', NULL, 'sent'),
(23, 'Wellness Title', 6, 'Wellness New Subcategory', '<p><strong>✨ Welcome to Our Awesome AI-Powered Portal 🎉</strong><br />\r\n👋 Hello <strong>User</strong>,</p>\r\n\r\n<p>We&rsquo;re super excited to have you here! 💡 This editor allows you to create rich content with style, emojis, and smart formatting. 😍 Plus, with the power of AI tools 🤖, you can now write faster, smarter, and more creatively than ever before.</p>\r\n\r\n<p>🚀 Key Features You&rsquo;ll Love</p>\r\n\r\n<ul>\r\n	<li>✅ Write &amp; Edit with bold, italic, and underline</li>\r\n	<li>✅ Insert links 🔗, images 🖼️, and tables 📊</li>\r\n	<li>✅ Organize your work with lists:</li>\r\n	<li>🎯 Stay focused on your goals</li>\r\n</ul>\r\n\r\n<p>📌 Keep your notes handy</p>\r\n\r\n<ul>\r\n	<li>🕒 Save valuable time</li>\r\n	<li>🤖 How AI Tools Can Help You</li>\r\n	<li>📝 Content Writing: Generate blogs, articles, and social posts in seconds.</li>\r\n	<li>🎨 Creative Ideas: Get smart suggestions for designs, campaigns, and brainstorming.</li>\r\n	<li>📊 Data Insights: Let AI summarize reports and highlight key points.</li>\r\n	<li>🌐 Language Support: Instantly translate and reach global audiences.</li>\r\n	<li>💬 Smart Chatbots: Provide 24/7 customer support automatically.</li>\r\n</ul>\r\n\r\n<p>💡 Pro Tips</p>\r\n\r\n<ol>\r\n	<li>✍️ Start with a clear headline &amp; add a short summary.</li>\r\n	<li>🧩 Use sections (H2/H3) to keep content structured.</li>\r\n	<li>🔁 Iterate quickly&mdash;draft, refine, and publish.</li>\r\n</ol>\r\n\r\n<p>🚦 Ready to create something amazing? Hit &ldquo;Save&rdquo; 💾, share 📤, and inspire your audience today! 🌟</p>\r\n', '', 'https://youtube.com/shorts/n2J2fJy2GRM?si=qUQIJkVpdOPwn_EP', '{\"post_id\":13,\"post_url\":\"http://localhost/mitnewsletter/public/post.php?id=13\"}', '2025-09-04 08:27:26', '2025-09-04 08:27:38', NULL, 'sent'),
(24, 'This Week insights', 1, 'This Week Insights Title Subcategory', '<p><strong>✨ Welcome to Our Awesome AI-Powered Portal 🎉</strong><br />\r\n👋 Hello <strong>User</strong>,</p>\r\n\r\n<p>We&rsquo;re super excited to have you here! 💡 This editor allows you to create rich content with style, emojis, and smart formatting. 😍 Plus, with the power of AI tools 🤖, you can now write faster, smarter, and more creatively than ever before.</p>\r\n\r\n<p><strong>🚀 Key Features You&rsquo;ll Love</strong></p>\r\n\r\n<ul>\r\n	<li>✅ Write &amp; Edit with bold, italic, and underline</li>\r\n	<li>✅ Insert links 🔗, images 🖼️, and tables 📊</li>\r\n	<li>✅ Organize your work with lists:</li>\r\n	<li>🎯 Stay focused on your goals</li>\r\n</ul>\r\n\r\n<p><strong>📌 Keep your notes handy</strong><br />\r\n🕒 Save valuable time</p>\r\n\r\n<ol>\r\n	<li>🤖 How AI Tools Can Help You</li>\r\n	<li>📝 Content Writing: Generate blogs, articles, and social posts in seconds.</li>\r\n	<li>🎨 Creative Ideas: Get smart suggestions for designs, campaigns, and brainstorming.</li>\r\n	<li>📊 Data Insights: Let AI summarize reports and highlight key points.</li>\r\n	<li>🌐 Language Support: Instantly translate and reach global audiences.</li>\r\n	<li>💬 Smart Chatbots: Provide 24/7 customer support automatically.</li>\r\n</ol>\r\n\r\n<p><strong>💡 Pro Tips</strong></p>\r\n\r\n<ul>\r\n	<li>✍️ Start with a clear headline &amp; add a short summary.</li>\r\n	<li>🧩 Use sections (H2/H3) to keep content structured.</li>\r\n	<li>🔁 Iterate quickly&mdash;draft, refine, and publish.</li>\r\n</ul>\r\n\r\n<p>🚦 Ready to create something amazing? Hit &ldquo;Save&rdquo; 💾, share 📤, and inspire your audience today! 🌟</p>\r\n', 'https://chsculture.org/wp-content/uploads/2021/12/Newsletter.png', 'https://youtube.com/shorts/n2J2fJy2GRM?si=vZ9NvtKDpniGVq2R', '{\"post_id\":14,\"post_url\":\"http://localhost/mitnewsletter/public/post.php?id=14\"}', '2025-09-04 08:43:59', '2025-09-04 08:44:12', NULL, 'sent'),
(25, 'Friday Market Post', 5, 'test', '<p><strong>✨ Welcome to Our Awesome AI-Powered Portal&nbsp; Friday🎉</strong><br />\r\n👋 Hello <strong>User</strong>,</p>\r\n\r\n<p>We&rsquo;re super excited to have you here! 💡 This editor allows you to create rich content with style, emojis, and smart formatting. 😍 Plus, with the power of AI tools 🤖, you can now write faster, smarter, and more creatively than ever before.</p>\r\n\r\n<p><strong>🚀 Key Features You&rsquo;ll Love</strong></p>\r\n\r\n<ul>\r\n	<li>✅ Write &amp; Edit with bold, italic, and underline</li>\r\n	<li>✅ Insert links 🔗, images 🖼️, and tables 📊</li>\r\n	<li>✅ Organize your work with lists:</li>\r\n	<li>🎯 Stay focused on your goals</li>\r\n	<li>📌 Keep your notes handy</li>\r\n	<li>🕒 Save valuable time</li>\r\n</ul>\r\n\r\n<p>🤖 How AI Tools Can Help You</p>\r\n\r\n<ul>\r\n	<li>📝 Content Writing: Generate blogs, articles, and social posts in seconds.</li>\r\n	<li>🎨 Creative Ideas: Get smart suggestions for designs, campaigns, and brainstorming.</li>\r\n	<li>📊 Data Insights: Let AI summarize reports and highlight key points.</li>\r\n	<li>🌐 Language Support: Instantly translate and reach global audiences.</li>\r\n	<li>💬 Smart Chatbots: Provide 24/7 customer support automatically.</li>\r\n</ul>\r\n\r\n<p>💡 Pro Tips</p>\r\n\r\n<ul>\r\n	<li>✍️ Start with a clear headline &amp; add a short summary.</li>\r\n	<li>🧩 Use sections (H2/H3) to keep content structured.</li>\r\n	<li>🔁 Iterate quickly&mdash;draft, refine, and publish.</li>\r\n</ul>\r\n\r\n<p>🚦 Ready to create something amazing? Hit &ldquo;Save&rdquo; 💾, share 📤, and inspire your audience today! 🌟</p>\r\n', 'https://chsculture.org/wp-content/uploads/2021/12/Newsletter.png', 'https://youtube.com/shorts/3L3cCwn5xaI?si=UyWA9xkWKFbeeYdD', '{\"post_id\":16,\"post_url\":\"http://localhost/mitnewsletterfinal/public/post.php?id=16\"}', '2025-09-05 05:22:22', '2025-09-05 05:22:35', NULL, 'sent'),
(26, 'test', 3, 'ainews', '<p>✨ Welcome to Our <strong>Awesome </strong>AI-Powered Portal 🎉<br />\r\n👋 Hello <strong>User</strong>,</p>\r\n\r\n<p>We&rsquo;re super excited to have you here! 💡 This editor allows you to create rich content with style, emojis, and smart formatting. 😍 Plus, with the power of AI tools 🤖, you can now write faster, smarter, and more creatively than ever before.</p>\r\n\r\n<p>🚀 Key Features You&rsquo;ll Love</p>\r\n\r\n<p>✅ Write &amp; Edit with bold, italic, and underline<br />\r\n✅ Insert links 🔗, images 🖼️, and tables 📊<br />\r\n✅ Organize your work with lists:<br />\r\n🎯 Stay focused on your goals<br />\r\n📌 Keep your notes handy<br />\r\n🕒 Save valuable time</p>\r\n\r\n<p>🤖 How AI Tools Can Help You<br />\r\n📝 Content Writing: Generate blogs, articles, and social posts in seconds.<br />\r\n🎨 Creative Ideas: Get smart suggestions for designs, campaigns, and brainstorming.<br />\r\n📊 Data Insights: Let AI summarize reports and highlight key points.<br />\r\n🌐 Language Support: Instantly translate and reach global audiences.<br />\r\n💬 Smart Chatbots: Provide 24/7 customer support automatically.<br />\r\n💡 Pro Tips</p>\r\n\r\n<p>✍️ Start with a clear headline &amp; add a short summary.<br />\r\n🧩 Use sections (H2/H3) to keep content structured.<br />\r\n🔁 Iterate quickly&mdash;draft, refine, and publish.<br />\r\n🚦 Ready to create something amazing? Hit &ldquo;Save&rdquo; 💾, share 📤, and inspire your audience today! 🌟</p>\r\n', 'https://chsculture.org/wp-content/uploads/2021/12/Newsletter.png', 'https://youtube.com/shorts/3L3cCwn5xaI?si=UyWA9xkWKFbeeYdD', '{\"post_id\":17,\"post_url\":\"http://localhost/mitnewsletterkushal/public/post.php?id=17\"}', '2025-09-05 11:48:09', '2025-09-05 11:48:22', NULL, 'sent'),
(27, 'Monday Ai Tips', 3, 'Monday Ai Subcategory', '<p><strong>✨ Welcome to Our Awesome AI-Powered Portal &nbsp;Monday Ai Tips🎉</strong><br />\r\n👋 Hello <strong>User&nbsp;&nbsp;Monday Ai Tips</strong>,</p>\r\n\r\n<p>We&rsquo;re super excited to have you here! 💡 This editor allows you to create rich content with style, emojis, and smart formatting. 😍 Plus, with the power of AI tools 🤖, you can now write faster, smarter, and more creatively than ever before.</p>\r\n\r\n<p><strong>🚀 Key Features You&rsquo;ll Love</strong></p>\r\n\r\n<ul>\r\n	<li>✅ Write &amp; Edit with bold, italic, and underline</li>\r\n	<li>✅ Insert links 🔗, images 🖼️, and tables 📊</li>\r\n	<li>✅ Organize your work with lists:</li>\r\n	<li>🎯 Stay focused on your goals</li>\r\n	<li>📌 Keep your notes handy</li>\r\n	<li>🕒 Save valuable time</li>\r\n</ul>\r\n\r\n<p><strong>🤖 How AI Tools Can Help You</strong></p>\r\n\r\n<ul>\r\n	<li>📝 Content Writing: Generate blogs, articles, and social posts in seconds.</li>\r\n	<li>🎨 Creative Ideas: Get smart suggestions for designs, campaigns, and brainstorming.</li>\r\n	<li>📊 Data Insights: Let AI summarize reports and highlight key points.</li>\r\n	<li>🌐 Language Support: Instantly translate and reach global audiences.</li>\r\n	<li>💬 Smart Chatbots: Provide 24/7 customer support automatically.</li>\r\n</ul>\r\n\r\n<p><strong>💡 Pro Tips</strong></p>\r\n\r\n<ul>\r\n	<li>✍️ Start with a clear headline &amp; add a short summary.</li>\r\n	<li>🧩 Use sections (H2/H3) to keep content structured.</li>\r\n	<li>🔁 Iterate quickly&mdash;draft, refine, and publish.</li>\r\n</ul>\r\n\r\n<p>🚦 Ready to create something amazing? Hit &ldquo;Save&rdquo; 💾, share 📤, and inspire your audience today! 🌟</p>\r\n', 'https://chsculture.org/wp-content/uploads/2021/12/Newsletter.png', 'https://youtube.com/shorts/3L3cCwn5xaI?si=UyWA9xkWKFbeeYdD', '{\"post_id\":18,\"post_url\":\"http://localhost/mitnewsletterkushal/public/post.php?id=18\"}', '2025-09-08 05:01:24', '2025-09-08 05:01:45', NULL, 'sent'),
(28, 'Toolbox Volumn 1', 4, 'Toolbox Volumn 1 Subcategory', '<p><strong>✨ Welcome to Our Awesome AI-Powered Portal &nbsp;Toolbox Volumn 1 Subcategory&nbsp;🎉</strong><br />\r\n👋 Hello <strong>User</strong>,</p>\r\n\r\n<p>We&rsquo;re super excited to have you here! 💡 This editor allows you to create rich content with style, emojis, and smart formatting. 😍 Plus, with the power of AI tools 🤖, you can now write faster, smarter, and more creatively than ever before.</p>\r\n\r\n<p><strong>🚀 Key Features You&rsquo;ll Love</strong></p>\r\n\r\n<ul>\r\n	<li>✅ Write &amp; Edit with bold, italic, and underline</li>\r\n	<li>✅ Insert links 🔗, images 🖼️, and tables 📊</li>\r\n	<li>✅ Organize your work with lists:</li>\r\n	<li>🎯 Stay focused on your goals</li>\r\n	<li>📌 Keep your notes handy</li>\r\n	<li>🕒 Save valuable time</li>\r\n</ul>\r\n\r\n<p>🤖 How AI Tools Can Help You</p>\r\n\r\n<ul>\r\n	<li>📝 Content Writing: Generate blogs, articles, and social posts in seconds.</li>\r\n	<li>🎨 Creative Ideas: Get smart suggestions for designs, campaigns, and brainstorming.</li>\r\n	<li>📊 Data Insights: Let AI summarize reports and highlight key points.</li>\r\n	<li>🌐 Language Support: Instantly translate and reach global audiences.</li>\r\n	<li>💬 Smart Chatbots: Provide 24/7 customer support automatically.</li>\r\n</ul>\r\n\r\n<p>💡 Pro Tips</p>\r\n\r\n<ul>\r\n	<li>✍️ Start with a clear headline &amp; add a short summary.</li>\r\n	<li>🧩 Use sections (H2/H3) to keep content structured.</li>\r\n	<li>🔁 Iterate quickly&mdash;draft, refine, and publish.</li>\r\n</ul>\r\n\r\n<p>🚦 Ready to create something amazing? Hit &ldquo;Save&rdquo; 💾, share 📤, and inspire your audience today! 🌟</p>\r\n', 'https://chsculture.org/wp-content/uploads/2021/12/Newsletter.png', 'https://youtube.com/shorts/n2J2fJy2GRM?si=iItytvyjcKHO-BfZ', '{\"post_id\":20,\"post_url\":\"http://localhost/mitnewsletterkushal/public/post.php?id=20\"}', '2025-09-08 08:19:03', '2025-09-08 08:19:23', NULL, 'sent'),
(29, 'Ai test', 3, 'Ai tips of this week v3', '<p>test</p>\r\n', 'https://chsculture.org/wp-content/uploads/2021/12/Newsletter.png', 'https://youtube.com/shorts/n2J2fJy2GRM?si=vZ9NvtKDpniGVq2R', '{\"post_id\":24,\"post_url\":\"http://localhost/mitnewsletterkushal/public/post.php?id=24\"}', '2025-09-08 10:46:34', '2025-09-08 10:46:58', NULL, 'sent'),
(30, 'Quick Bytes', 2, 'Quick bytes volumn 1', '<p><strong>✨ Welcome to Our Awesome AI-Powered Portal &nbsp;Toolbox Volumn 1 Subcategory&nbsp;🎉</strong><br />\r\n👋 Hello <strong>User</strong>,</p>\r\n\r\n<p>We&rsquo;re super excited to have you here! 💡 This editor allows you to create rich content with style, emojis, and smart formatting. 😍 Plus, with the power of AI tools 🤖, you can now write faster, smarter, and more creatively than ever before.</p>\r\n\r\n<p>&nbsp;</p>\r\n\r\n<p><a href=\"https://chsculture.org/wp-content/uploads/2021/12/Newsletter.png\" target=\"_top\"><img alt=\"\" src=\"https://chsculture.org/wp-content/uploads/2021/12/Newsletter.png\" style=\"height:250px; width:501px\" /></a></p>\r\n\r\n<p><strong>🚀 Key Features You&rsquo;ll Love</strong></p>\r\n\r\n<ul>\r\n	<li>✅ Write &amp; Edit with bold, italic, and underline</li>\r\n	<li>✅ Insert links 🔗, images 🖼️, and tables 📊</li>\r\n	<li>✅ Organize your work with lists:</li>\r\n	<li>🎯 Stay focused on your goals</li>\r\n	<li>📌 Keep your notes handy</li>\r\n	<li>🕒 Save valuable time</li>\r\n</ul>\r\n\r\n<p><strong>🤖 How AI Tools Can Help You</strong></p>\r\n\r\n<ul>\r\n	<li>📝 Content Writing: Generate blogs, articles, and social posts in seconds.</li>\r\n	<li>🎨 Creative Ideas: Get smart suggestions for designs, campaigns, and brainstorming.</li>\r\n	<li>📊 Data Insights: Let AI summarize reports and highlight key points.</li>\r\n	<li>🌐 Language Support: Instantly translate and reach global audiences.</li>\r\n	<li>💬 Smart Chatbots: Provide 24/7 customer support automatically.</li>\r\n</ul>\r\n\r\n<p><strong>💡 Pro Tips</strong></p>\r\n\r\n<ul>\r\n	<li>✍️ Start with a clear headline &amp; add a short summary.</li>\r\n	<li>🧩 Use sections (H2/H3) to keep content structured.</li>\r\n	<li>🔁 Iterate quickly&mdash;draft, refine, <a href=\"http://localhost/mitnewsletterkushal/public/post.php?id=20\" target=\"_blank\">and publish.</a></li>\r\n</ul>\r\n\r\n<p>🚦 Ready to create something amazing? Hit &ldquo;Save&rdquo; 💾, share 📤, and inspire your <a href=\"http://localhost/mitnewsletterkushal/admin/post_view.php?id=23\" target=\"_blank\">audience </a>today! 🌟</p>\r\n\r\n<p><a href=\"https://chsculture.org/wp-content/uploads/2021/12/Newsletter.png\" target=\"_top\"><img alt=\"\" src=\"https://chsculture.org/wp-content/uploads/2021/12/Newsletter.png\" style=\"height:250px; width:501px\" /></a></p>\r\n', 'https://chsculture.org/wp-content/uploads/2021/12/Newsletter.png', 'https://youtube.com/shorts/n2J2fJy2GRM?si=iItytvyjcKHO-BfZ', '{\"post_id\":23,\"post_url\":\"http://localhost/mitnewsletterkushal/public/post.php?id=23\"}', '2025-09-08 11:13:52', '2025-09-08 11:14:13', NULL, 'sent'),
(31, 'test', 4, 'Toolbox Tuesday new subcategory', '<p>🚀 Key Features You&rsquo;ll Love</p>\r\n\r\n<p>✅ Write &amp; Edit with bold, italic, and underline<br />\r\n✅ Insert links 🔗, images 🖼️, and tables 📊<br />\r\n✅ Organize your work with lists:<br />\r\n🎯 Stay focused on your goals<br />\r\n📌 Keep your notes handy<br />\r\n🕒 Save valuable time</p>\r\n', 'https://chsculture.org/wp-content/uploads/2021/12/Newsletter.png', 'https://youtube.com/shorts/3L3cCwn5xaI?si=UyWA9xkWKFbeeYdD', '{\"post_id\":25,\"post_url\":\"http://localhost/mitnewsletterkushal/public/post.php?id=25\"}', '2025-09-09 10:30:53', '2025-09-09 10:31:12', NULL, 'sent');

-- --------------------------------------------------------

--
-- Table structure for table `posts`
--

CREATE TABLE `posts` (
  `id` int(11) NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` longtext COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `post_date` date DEFAULT curdate(),
  `author_id` int(11) DEFAULT NULL,
  `category_id` int(11) DEFAULT NULL,
  `subcategory` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `main_media` varchar(1000) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `links` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`links`)),
  `component_id` int(11) DEFAULT NULL,
  `status` enum('draft','published') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'draft',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `posts`
--

INSERT INTO `posts` (`id`, `title`, `description`, `post_date`, `author_id`, `category_id`, `subcategory`, `main_media`, `links`, `component_id`, `status`, `created_at`, `updated_at`) VALUES
(5, 'Demo Post for Newsletter', '<p>&lt;h2&gt;🚀 Weekly Tech Digest&lt;/h2&gt;<br />\r\n&lt;p&gt;Hello &lt;strong&gt;Subscribers&lt;/strong&gt;,&lt;/p&gt;<br />\r\n&lt;p&gt;Welcome to this week&rsquo;s &lt;em&gt;newsletter&lt;/em&gt;! Here&rsquo;s what&rsquo;s new:&lt;/p&gt;</p>\r\n\r\n<p>&lt;ul&gt;<br />\r\n&nbsp; &lt;li&gt;&lt;b&gt;AI Tip of the Week:&lt;/b&gt; Use &lt;i&gt;ChatGPT&lt;/i&gt; for faster debugging.&lt;/li&gt;<br />\r\n&nbsp; &lt;li&gt;&lt;b&gt;Toolbox:&lt;/b&gt; Try &lt;a href=&quot;https://www.postman.com/&quot; target=&quot;_blank&quot;&gt;Postman&lt;/a&gt; for API testing.&lt;/li&gt;<br />\r\n&nbsp; &lt;li&gt;&lt;b&gt;Wellness Byte:&lt;/b&gt; Take a 5-min break every hour for focus.&lt;/li&gt;<br />\r\n&lt;/ul&gt;</p>\r\n\r\n<p>&lt;blockquote&gt;<br />\r\n&nbsp; &quot;The best way to predict the future is to invent it.&quot; &ndash; Alan Kay<br />\r\n&lt;/blockquote&gt;</p>\r\n\r\n<p>&lt;p&gt;Thanks for reading, stay tuned for more updates! 🌟&lt;/p&gt;<br />\r\n&nbsp;</p>\r\n', '2025-08-29', 1, 3, 'ainews NEW', '1756459239_kushal-kamble -2022-09-16-at-3.56.13-PM-300x300.jpeg', NULL, 4, 'published', '2025-08-29 09:20:39', NULL),
(11, 'market kushal title', '<p><strong>✨ Welcome to Our Awesome AI-Powered Portal 🎉</strong><br />\r\n👋 Hello <strong>User</strong>,</p>\r\n\r\n<p>We&rsquo;re super excited to have you here! 💡 This editor allows you to create rich content with style, emojis, and smart formatting. 😍 Plus, with the power of AI tools 🤖, you can now write faster, smarter, and more creatively than ever before.</p>\r\n\r\n<ul>\r\n	<li>🚀 Key Features You&rsquo;ll Love</li>\r\n	<li>✅ Write &amp; Edit with bold, italic, and underline</li>\r\n	<li>✅ Insert links 🔗, images 🖼️, and tables 📊</li>\r\n	<li>✅ Organize your work with lists:</li>\r\n	<li>🎯 Stay focused on your goals</li>\r\n</ul>\r\n\r\n<p>📌 Keep your notes handy</p>\r\n\r\n<ul>\r\n	<li>🕒 Save valuable time</li>\r\n	<li>🤖 How AI Tools Can Help You</li>\r\n	<li>📝 Content Writing: Generate blogs, articles, and social posts in seconds.</li>\r\n	<li>🎨 Creative Ideas: Get smart suggestions for designs, campaigns, and brainstorming.</li>\r\n	<li>📊 Data Insights: Let AI summarize reports and highlight key points.</li>\r\n	<li>🌐 Language Support: Instantly translate and reach global audiences.</li>\r\n	<li>💬 Smart Chatbots: Provide 24/7 customer support automatically.</li>\r\n</ul>\r\n\r\n<p>💡 Pro Tips</p>\r\n\r\n<ul>\r\n	<li>✍️ Start with a clear headline &amp; add a short summar&#39;y.</li>\r\n	<li>🧩 Use sections (H2/H3) to keep content structured.</li>\r\n	<li>🔁 Iterate quickly&mdash;draft, refine, and publish.</li>\r\n</ul>\r\n\r\n<p>🚦 Ready to create something amazing? Hit &ldquo;Save&rdquo; 💾, share 📤, and inspire your audience today! 🌟</p>\r\n', '2025-09-04', 1, 5, 'market subcategory ', '1756967587_img-d320oqYWscvU8q8HLX0brOyX.jpg', NULL, 10, 'published', '2025-09-04 06:33:07', NULL),
(12, 'Market News of September ', '<p><strong>✨ Welcome to Our Awesome AI-Powered Portal 🎉</strong><br />\r\n👋 Hello <strong>User</strong>,</p>\r\n\r\n<p>We&rsquo;re super excited to have you here! 💡 This editor allows you to create rich content with style, emojis, and smart formatting. 😍 Plus, with the power of AI tools 🤖, you can now write faster, smarter, and more creatively than ever before.</p>\r\n\r\n<p><strong>🚀 Key Features You&rsquo;ll Love</strong></p>\r\n\r\n<ul>\r\n	<li>✅ Write &amp; Edit with bold, italic, and underline</li>\r\n	<li>✅ Insert links 🔗, images 🖼️, and tables 📊</li>\r\n	<li>✅ Organize your work with lists:</li>\r\n	<li>🎯 Stay focused on your goals</li>\r\n</ul>\r\n\r\n<p><strong>📌 Keep your notes handy</strong></p>\r\n\r\n<ol>\r\n	<li>🕒 Save valuable time</li>\r\n	<li>🤖 How AI Tools Can Help You</li>\r\n	<li>📝 Content Writing: Generate blogs, articles, and social posts in seconds.</li>\r\n	<li>🎨 Creative Ideas: Get smart suggestions for designs, campaigns, and brainstorming.</li>\r\n	<li>📊 Data Insights: Let AI summarize reports and highlight key points.</li>\r\n	<li>🌐 Language Support: Instantly translate and reach global audiences.</li>\r\n	<li>💬 Smart Chatbots: Provide 24/7 customer support automatically.</li>\r\n</ol>\r\n\r\n<p>💡 Pro Tips</p>\r\n\r\n<ul>\r\n	<li>✍️ Start with a clear headline &amp; add a short summary.</li>\r\n	<li>🧩 Use sections (H2/H3) to keep content structured.</li>\r\n	<li>🔁 Iterate quickly&mdash;draft, refine, and publish.</li>\r\n</ul>\r\n\r\n<p>🚦 Ready to create something amazing? Hit &ldquo;Save&rdquo; 💾, share 📤, and inspire your audience today! 🌟</p>\r\n', '2025-09-04', 1, 5, 'Market test', '1756970535_The-Future-of-AI-and-Its-Impact-on-Humanity.jpg', NULL, 10, 'published', '2025-09-04 07:22:15', NULL),
(13, 'Wellness Title of Post', '<p><strong>✨ Welcome to Our Awesome AI-Powered Portal 🎉</strong><br />\r\n👋 Hello <strong>User</strong>,</p>\r\n\r\n<p>We&rsquo;re super excited to have you here! 💡 This editor allows you to create rich content with style, emojis, and smart formatting. 😍 Plus, with the power of AI tools 🤖, you can now write faster, smarter, and more creatively than ever before.</p>\r\n\r\n<p>🚀 Key Features You&rsquo;ll Love</p>\r\n\r\n<ul>\r\n	<li>✅ Write &amp; Edit with bold, italic, and underline</li>\r\n	<li>✅ Insert links 🔗, images 🖼️, and tables 📊</li>\r\n	<li>✅ Organize your work with lists:</li>\r\n	<li>🎯 Stay focused on your goals</li>\r\n</ul>\r\n\r\n<p>📌 Keep your notes handy</p>\r\n\r\n<ol>\r\n	<li>🕒 Save valuable time</li>\r\n	<li>🤖 How AI Tools Can Help You</li>\r\n	<li>📝 Content Writing: Generate blogs, articles, and social posts in seconds.</li>\r\n	<li>🎨 Creative Ideas: Get smart suggestions for designs, campaigns, and brainstorming.</li>\r\n	<li>📊 Data Insights: Let AI summarize reports and highlight key points.</li>\r\n	<li>🌐 Language Support: Instantly translate and reach global audiences.</li>\r\n	<li>💬 Smart Chatbots: Provide 24/7 customer support automatically.</li>\r\n</ol>\r\n\r\n<p>💡 Pro Tips</p>\r\n\r\n<ul>\r\n	<li>✍️ Start with a clear headline &amp; add a short summary.</li>\r\n	<li>🧩 Use sections (H2/H3) to keep content structured.</li>\r\n	<li>🔁 Iterate quickly&mdash;draft, refine, and publish.</li>\r\n	<li>🚦 Ready to create something amazing? Hit &ldquo;Save&rdquo; 💾, share 📤, and inspire your audience today! 🌟</li>\r\n</ul>\r\n', '2025-09-04', 1, 6, 'Wellness New Subcategory', '1756974339_what-is-ai-artificial-intelligence.jpg', NULL, 12, 'published', '2025-09-04 08:25:39', NULL),
(14, 'This Weeks insights	Title ', '<p><strong>✨ Welcome to Our Awesome AI-Powered Portal 🎉</strong><br />\r\n👋 Hello <strong>User</strong>,</p>\r\n\r\n<p>We&rsquo;re super excited to have you here! 💡 This editor allows you to create rich content with style, emojis, and smart formatting. 😍 Plus, with the power of AI tools 🤖, you can now write faster, smarter, and more creatively than ever before.</p>\r\n\r\n<p>🚀 Key Features You&rsquo;ll Love</p>\r\n\r\n<ul>\r\n	<li>✅ Write &amp; Edit with bold, italic, and underline</li>\r\n	<li>✅ Insert links 🔗, images 🖼️, and tables 📊</li>\r\n	<li>✅ Organize your work with lists:</li>\r\n	<li>🎯 Stay focused on your goals</li>\r\n</ul>\r\n\r\n<p>📌 Keep your notes handy</p>\r\n\r\n<ol>\r\n	<li>🕒 Save valuable time</li>\r\n	<li>🤖 How AI Tools Can Help You</li>\r\n	<li>📝 Content Writing: Generate blogs, articles, and social posts in seconds.</li>\r\n	<li>🎨 Creative Ideas: Get smart suggestions for designs, campaigns, and brainstorming.</li>\r\n	<li>📊 Data Insights: Let AI summarize reports and highlight key points.</li>\r\n	<li>🌐 Language Support: Instantly translate and reach global audiences.</li>\r\n	<li>💬 Smart Chatbots: Provide 24/7 customer support automatically.</li>\r\n</ol>\r\n\r\n<p>💡 Pro Tips</p>\r\n\r\n<ul>\r\n	<li>✍️ Start with a clear headline &amp; add a short summary.</li>\r\n	<li>🧩 Use sections (H2/H3) to keep content structured.</li>\r\n	<li>🔁 Iterate quickly&mdash;draft, refine, and publish.</li>\r\n</ul>\r\n\r\n<p>🚦 Ready to create something amazing? Hit &ldquo;Save&rdquo; 💾, share 📤, and inspire your audience today! 🌟</p>\r\n', '2025-09-04', 1, 1, 'This weeks insights	Subcategory ', '1756975326_images.jfif', NULL, 13, 'published', '2025-09-04 08:42:06', NULL),
(15, 'This week insights', '<p><strong>✨ Welcome to Our Awesome AI-Powered Portal 🎉</strong><br />\r\n👋 Hello <strong>User</strong>,</p>\r\n\r\n<p>We&rsquo;re super excited to have you here! 💡 This editor allows you to create rich content with style, emojis, and smart formatting. 😍 Plus, with the power of AI tools 🤖, you can now write faster, smarter, and more creatively than ever before.</p>\r\n\r\n<p>🚀 Key Features You&rsquo;ll Love</p>\r\n\r\n<ul>\r\n	<li>✅ Write &amp; Edit with bold, italic, and underline</li>\r\n	<li>✅ Insert links 🔗, images 🖼️, and tables 📊</li>\r\n	<li>✅ Organize your work with lists:</li>\r\n	<li>🎯 Stay focused on your goals</li>\r\n</ul>\r\n\r\n<p>📌 Keep your notes handy</p>\r\n\r\n<ul>\r\n	<li>🕒 Save valuable time</li>\r\n	<li>🤖 How AI Tools Can Help You</li>\r\n	<li>📝 Content Writing: Generate blogs, articles, and social posts in seconds.</li>\r\n	<li>🎨 Creative Ideas: Get smart suggestions for designs, campaigns, and brainstorming.</li>\r\n	<li>📊 Data Insights: Let AI summarize reports and highlight key points.</li>\r\n	<li>🌐 Language Support: Instantly translate and reach global audiences.</li>\r\n	<li>💬 Smart Chatbots: Provide 24/7 customer support automatically.</li>\r\n</ul>\r\n\r\n<p>💡 Pro Tips</p>\r\n\r\n<ul>\r\n	<li>✍️ Start with a clear headline &amp; add a short summary.</li>\r\n	<li>🧩 Use sections (H2/H3) to keep content structured.</li>\r\n	<li>🔁 Iterate quickly&mdash;draft, refine, and publish.</li>\r\n</ul>\r\n\r\n<p>🚦 Ready to create something amazing? Hit &ldquo;Save&rdquo; 💾, share 📤, and inspire your audience today! 🌟</p>\r\n', '2025-09-04', 1, 1, 'This Week Insights new Title Subcategory', '1756976789_maxresdefault.jpg', NULL, 13, 'published', '2025-09-04 09:06:29', NULL),
(16, 'Friday Market  Post', '<p><strong>✨ Welcome to Our Awesome AI-Powered Portal Friday Post 🎉</strong><br />\r\n👋 Hello <strong>Friday Post</strong>,</p>\r\n\r\n<p>We&rsquo;re super excited to have you here! 💡 This editor allows you to create rich content with style, emojis, and smart formatting. 😍 Plus, with the power of AI tools 🤖, you can now write faster, smarter, and more creatively than ever before.</p>\r\n\r\n<p>🚀 Key Features You&rsquo;ll Love</p>\r\n\r\n<ul>\r\n	<li>✅ Write &amp; Edit with bold, italic, and underline</li>\r\n	<li>✅ Insert links 🔗, images 🖼️, and tables 📊</li>\r\n	<li>✅ Organize your work with lists:</li>\r\n	<li>🎯 Stay focused on your goals</li>\r\n	<li>📌 Keep your notes handy</li>\r\n	<li>🕒 Save valuable time</li>\r\n</ul>\r\n\r\n<p>🤖 How AI Tools Can Help You</p>\r\n\r\n<ul>\r\n	<li>📝 Content Writing: Generate blogs, articles, and social posts in seconds.</li>\r\n	<li>🎨 Creative Ideas: Get smart suggestions for designs, campaigns, and brainstorming.</li>\r\n	<li>📊 Data Insights: Let AI summarize reports and highlight key points.</li>\r\n	<li>🌐 Language Support: Instantly translate and reach global audiences.</li>\r\n	<li>💬 Smart Chatbots: Provide 24/7 customer support automatically.</li>\r\n</ul>\r\n\r\n<p>💡 Pro Tips</p>\r\n\r\n<ol>\r\n	<li>✍️ Start with a clear headline &amp; add a short summary.</li>\r\n	<li>🧩 Use sections (H2/H3) to keep content structured.</li>\r\n	<li>🔁 Iterate quickly&mdash;draft, refine, and publish.</li>\r\n</ol>\r\n\r\n<p>🚦 Ready to create something amazing? Hit &ldquo;Save&rdquo; 💾, share 📤, and inspire your audience today! 🌟</p>\r\n', '2025-09-05', 1, 5, 'Friday Market  Subcategory ', '1757048487_The-Future-of-AI-and-Its-Impact-on-Humanity.jpg', NULL, 9, 'published', '2025-09-05 05:01:27', NULL),
(17, 'Salman New Post', '<p><strong>✨ Welcome to Our Awesome AI-Powered Portal Salman Khan Market News 🎉</strong><br />\r\n👋 Hello <strong>User&nbsp;Salman Khan Market News</strong>,</p>\r\n\r\n<p>We&rsquo;re super excited to have you here! 💡 This editor allows you to create rich content with style, emojis, and smart formatting. 😍 Plus, with the power of AI tools 🤖, you can now write faster, smarter, and more creatively than ever before.</p>\r\n\r\n<p>🚀 Key Features You&rsquo;ll Love</p>\r\n\r\n<ul>\r\n	<li>✅ Write &amp; Edit with bold, italic, and underline</li>\r\n	<li>✅ Insert links 🔗, images 🖼️, and tables 📊</li>\r\n	<li>✅ Organize your work with lists:</li>\r\n	<li>🎯 Stay focused on your goals</li>\r\n</ul>\r\n\r\n<p>📌 Keep your notes handy<br />\r\n🕒 Save valuable time</p>\r\n\r\n<ul>\r\n	<li>🤖 How AI Tools Can Help You</li>\r\n	<li>📝 Content Writing: Generate blogs, articles, and social posts in seconds.</li>\r\n	<li>🎨 Creative Ideas: Get smart suggestions for designs, campaigns, and brainstorming.</li>\r\n	<li>📊 Data Insights: Let AI summarize reports and highlight key points.</li>\r\n	<li>🌐 Language Support: Instantly translate and reach global audiences.</li>\r\n	<li>💬 Smart Chatbots: Provide 24/7 customer support automatically.</li>\r\n</ul>\r\n\r\n<p>💡 Pro Tips</p>\r\n\r\n<ul>\r\n	<li>✍️ Start with a clear headline &amp; add a short summary.</li>\r\n	<li>🧩 Use sections (H2/H3) to keep content structured.</li>\r\n	<li>🔁 Iterate quickly&mdash;draft, refine, and publish.</li>\r\n</ul>\r\n\r\n<p>🚦 Ready to create something amazing? Hit &ldquo;Save&rdquo; 💾, share 📤, and inspire your audience today! 🌟</p>\r\n', '2025-09-05', 1, 5, 'Market subcategory  Salman', '1757066376_what-is-ai-artificial-intelligence.jpg', NULL, NULL, 'published', '2025-09-05 09:59:36', NULL),
(18, 'Monday Ai Tips', '<p><strong>✨ Welcome to Our Awesome AI-Powered Portal &nbsp;Monday Ai Tips🎉</strong><br />\r\n👋 Hello <strong>User</strong>,</p>\r\n\r\n<p>We&rsquo;re super excited to have you here! 💡 This editor allows you to create rich content with style, emojis, and smart formatting. 😍 Plus, with the power of AI tools 🤖, you can now write faster, smarter, and more creatively than ever before.</p>\r\n\r\n<p><strong>🚀 Key Features You&rsquo;ll Love</strong></p>\r\n\r\n<ul>\r\n	<li>✅ Write &amp; Edit with bold, italic, and underline</li>\r\n	<li>✅ Insert links 🔗, images 🖼️, and tables 📊</li>\r\n	<li>✅ Organize your work with lists:</li>\r\n	<li>🎯 Stay focused on your goals</li>\r\n	<li>📌 Keep your notes handy</li>\r\n	<li>🕒 Save valuable time</li>\r\n</ul>\r\n\r\n<p>🤖 How AI Tools Can Help You</p>\r\n\r\n<ul>\r\n	<li>📝 Content Writing: Generate blogs, articles, and social posts in seconds.</li>\r\n	<li>🎨 Creative Ideas: Get smart suggestions for designs, campaigns, and brainstorming.</li>\r\n	<li>📊 Data Insights: Let AI summarize reports and highlight key points.</li>\r\n	<li>🌐 Language Support: Instantly translate and reach global audiences.</li>\r\n	<li>💬 Smart Chatbots: Provide 24/7 customer support automatically.</li>\r\n</ul>\r\n\r\n<p>💡 Pro Tips</p>\r\n\r\n<ul>\r\n	<li>✍️ Start with a clear headline &amp; add a short summary.</li>\r\n	<li>🧩 Use sections (H2/H3) to keep content structured.</li>\r\n	<li>🔁 Iterate quickly&mdash;draft, refine, and publish.</li>\r\n</ul>\r\n\r\n<p>🚦 Ready to create something amazing? Hit &ldquo;Save&rdquo; 💾, share 📤, and inspire your audience today! 🌟</p>\r\n', '2025-09-08', 1, 3, 'Monday Ai Subcategory', '1757307529_what-is-ai-artificial-intelligence.jpg', NULL, NULL, 'published', '2025-09-08 04:58:49', NULL),
(19, 'Tuesday Ai Post', '<p><strong>✨ Welcome to Our Awesome AI-Powered Portal &nbsp;Tuesday Ai Tips🎉</strong><br />\r\n👋 Hello <strong>User</strong>,</p>\r\n\r\n<p>We&rsquo;re super excited to have you here! 💡 This editor allows you to create rich content with style, emojis, and smart formatting. 😍 Plus, with the power of AI tools 🤖, you can now write faster, smarter, and more creatively than ever before.</p>\r\n\r\n<p>🚀 Key Features You&rsquo;ll Love</p>\r\n\r\n<ul>\r\n	<li>✅ Write &amp; Edit with bold, italic, and underline</li>\r\n	<li>✅ Insert links 🔗, images 🖼️, and tables 📊</li>\r\n	<li>✅ Organize your work with lists:</li>\r\n	<li>🎯 Stay focused on your goals</li>\r\n	<li>📌 Keep your notes handy</li>\r\n	<li>🕒 Save valuable time</li>\r\n	<li>🤖 How AI Tools Can Help You</li>\r\n</ul>\r\n\r\n<p>📝 Content Writing: Generate blogs, articles, and social posts in seconds.</p>\r\n\r\n<ul>\r\n	<li>🎨 Creative Ideas: Get smart suggestions for designs, campaigns, and brainstorming.</li>\r\n	<li>📊 Data Insights: Let AI summarize reports and highlight key points.</li>\r\n	<li>🌐 Language Support: Instantly translate and reach global audiences.</li>\r\n	<li>💬 Smart Chatbots: Provide 24/7 customer support automatically.</li>\r\n	<li>💡 Pro Tips</li>\r\n</ul>\r\n\r\n<p>✍️ Start with a clear headline &amp; add a short summary.</p>\r\n\r\n<ul>\r\n	<li>🧩 Use sections (H2/H3) to keep content structured.</li>\r\n	<li>🔁 Iterate quickly&mdash;draft, refine, and publish.</li>\r\n</ul>\r\n\r\n<p>🚦 Ready to create something amazing? Hit &ldquo;Save&rdquo; 💾, share 📤, and inspire your audience today! 🌟</p>\r\n', '2025-09-08', 1, 3, 'Tuesday Ai Post', '1757316623_The-Future-of-AI-and-Its-Impact-on-Humanity.jpg', NULL, NULL, 'published', '2025-09-08 07:30:23', NULL),
(20, 'Toolbox Volumn 1', '<p><strong>✨ Welcome to Our Awesome AI-Powered Portal &nbsp;Toolbox Volumn 1 Subcategory&nbsp;🎉</strong><br />\r\n👋 Hello <strong>User</strong>,</p>\r\n\r\n<p>We&rsquo;re super excited to have you here! 💡 This editor allows you to create rich content with style, emojis, and smart formatting. 😍 Plus, with the power of AI tools 🤖, you can now write faster, smarter, and more creatively than ever before.</p>\r\n\r\n<p><strong>🚀 Key Features You&rsquo;ll Love</strong></p>\r\n\r\n<ul>\r\n	<li>✅ Write &amp; Edit with bold, italic, and underline</li>\r\n	<li>✅ Insert links 🔗, images 🖼️, and tables 📊</li>\r\n	<li>✅ Organize your work with lists:</li>\r\n	<li>🎯 Stay focused on your goals</li>\r\n	<li>📌 Keep your notes handy</li>\r\n	<li>🕒 Save valuable time</li>\r\n</ul>\r\n\r\n<p><strong>🤖 How AI Tools Can Help You</strong></p>\r\n\r\n<ul>\r\n	<li>📝 Content Writing: Generate blogs, articles, and social posts in seconds.</li>\r\n	<li>🎨 Creative Ideas: Get smart suggestions for designs, campaigns, and brainstorming.</li>\r\n	<li>📊 Data Insights: Let AI summarize reports and highlight key points.</li>\r\n	<li>🌐 Language Support: Instantly translate and reach global audiences.</li>\r\n	<li>💬 Smart Chatbots: Provide 24/7 customer support automatically.</li>\r\n</ul>\r\n\r\n<p><strong>💡 Pro Tips</strong></p>\r\n\r\n<ul>\r\n	<li>✍️ Start with a clear headline &amp; add a short summary.</li>\r\n	<li>🧩 Use sections (H2/H3) to keep content structured.</li>\r\n	<li>🔁 Iterate quickly&mdash;draft, refine, and publish.</li>\r\n</ul>\r\n\r\n<p>🚦 Ready to create something amazing? Hit &ldquo;Save&rdquo; 💾, share 📤, and inspire your audience today! 🌟</p>\r\n', '2025-09-08', 1, 4, 'Toolbox Volumn 1 Subcategory ', '1757319324_what-is-ai-artificial-intelligence.jpg', NULL, NULL, 'published', '2025-09-08 08:15:24', NULL),
(21, 'Toolbox Volumn 2', '<p><strong>✨ Welcome to Our Awesome AI-Powered Portal &nbsp;Toolbox Volumn 2 Subcategory&nbsp;🎉</strong><br />\r\n👋 Hello <strong>User</strong>,</p>\r\n\r\n<p>We&rsquo;re super excited to have you here! 💡 This editor allows you to create rich content with style, emojis, and smart formatting. 😍 Plus, with the power of AI tools 🤖, you can now write faster, smarter, and more creatively than ever before.</p>\r\n\r\n<p><strong>🚀 Key Features You&rsquo;ll Love</strong></p>\r\n\r\n<ul>\r\n	<li>✅ Write &amp; Edit with bold, italic, and underline</li>\r\n	<li>✅ Insert links 🔗, images 🖼️, and tables 📊</li>\r\n	<li>✅ Organize your work with lists:</li>\r\n	<li>🎯 Stay focused on your goals</li>\r\n	<li>📌 Keep your notes handy</li>\r\n	<li>🕒 Save valuable time</li>\r\n</ul>\r\n\r\n<p><strong>🤖 How AI Tools Can Help You</strong></p>\r\n\r\n<ul>\r\n	<li>📝 Content Writing: Generate blogs, articles, and social posts in seconds.</li>\r\n	<li>🎨 Creative Ideas: Get smart suggestions for designs, campaigns, and brainstorming.</li>\r\n	<li>📊 Data Insights: Let AI summarize reports and highlight key points.</li>\r\n	<li>🌐 Language Support: Instantly translate and reach global audiences.</li>\r\n	<li>💬 Smart Chatbots: Provide 24/7 customer support automatically.</li>\r\n</ul>\r\n\r\n<p><strong>💡 Pro Tips</strong></p>\r\n\r\n<ul>\r\n	<li>✍️ Start with a clear headline &amp; add a short summary.</li>\r\n	<li>🧩 Use sections (H2/H3) to keep content structured.</li>\r\n	<li>🔁 Iterate quickly&mdash;draft, refine, and publish.</li>\r\n</ul>\r\n\r\n<p>🚦 Ready to create something amazing? Hit &ldquo;Save&rdquo; 💾, share 📤, and inspire your audience today! 🌟</p>\r\n', '2025-09-08', 1, 4, 'Toolbox Volumn 2', '1757319364_img-d320oqYWscvU8q8HLX0brOyX.jpg', NULL, NULL, 'published', '2025-09-08 08:16:04', NULL),
(22, 'Toolbox Volumn 3 ', '<p><strong>✨ Welcome to Our Awesome AI-Powered Portal &nbsp;Toolbox Volumn 3 Subcategory&nbsp;🎉</strong><br />\r\n👋 Hello <strong>User</strong>,</p>\r\n\r\n<p>We&rsquo;re super excited to have you here! 💡 This editor allows you to create rich content with style, emojis, and smart formatting. 😍 Plus, with the power of AI tools 🤖, you can now write faster, smarter, and more creatively than ever before.</p>\r\n\r\n<p><strong>🚀 Key Features You&rsquo;ll Love</strong></p>\r\n\r\n<ul>\r\n	<li>✅ Write &amp; Edit with bold, italic, and underline</li>\r\n	<li>✅ Insert links 🔗, images 🖼️, and tables 📊</li>\r\n	<li>✅ Organize your work with lists:</li>\r\n	<li>🎯 Stay focused on your goals</li>\r\n	<li>📌 Keep your notes handy</li>\r\n	<li>🕒 Save valuable time</li>\r\n</ul>\r\n\r\n<p><strong>🤖 How AI Tools Can Help You</strong></p>\r\n\r\n<ul>\r\n	<li>📝 Content Writing: Generate blogs, articles, and social posts in seconds.</li>\r\n	<li>🎨 Creative Ideas: Get smart suggestions for designs, campaigns, and brainstorming.</li>\r\n	<li>📊 Data Insights: Let AI summarize reports and highlight key points.</li>\r\n	<li>🌐 Language Support: Instantly translate and reach global audiences.</li>\r\n	<li>💬 Smart Chatbots: Provide 24/7 customer support automatically.</li>\r\n</ul>\r\n\r\n<p><strong>💡 Pro Tips</strong></p>\r\n\r\n<ul>\r\n	<li>✍️ Start with a clear headline &amp; add a short summary.</li>\r\n	<li>🧩 Use sections (H2/H3) to keep content structured.</li>\r\n	<li>🔁 Iterate quickly&mdash;draft, refine, and publish.</li>\r\n</ul>\r\n\r\n<p>🚦 Ready to create something amazing? Hit &ldquo;Save&rdquo; 💾, share 📤, and inspire your audience today! 🌟</p>\r\n', '2025-09-08', 1, 4, 'Toolbox Volumn 3 Subcategory', '1757319403_The-Future-of-AI-and-Its-Impact-on-Humanity.jpg', NULL, NULL, 'published', '2025-09-08 08:16:43', NULL),
(23, 'Quick Bytes', '<p><strong>✨ Welcome to Our Awesome AI-Powered Portal &nbsp;Toolbox Volumn 1 Subcategory&nbsp;🎉</strong><br />\r\n👋 Hello <strong>User</strong>,</p>\r\n\r\n<p>We&rsquo;re super excited to have you here! 💡 This editor allows you to create rich content with style, emojis, and smart formatting. 😍 Plus, with the power of AI tools 🤖, you can now write faster, smarter, and more creatively than ever before.</p>\r\n\r\n<p>🚀 Key Features You&rsquo;ll Love</p>\r\n\r\n<ul>\r\n	<li>✅ Write &amp; Edit with bold, italic, and underline</li>\r\n	<li>✅ Insert links 🔗, images 🖼️, and tables 📊</li>\r\n	<li>✅ Organize your work with lists:</li>\r\n	<li>🎯 Stay focused on your goals</li>\r\n	<li>📌 Keep your notes handy</li>\r\n</ul>\r\n\r\n<p>🕒 Save valuable time<br />\r\n🤖 How AI Tools Can Help You</p>\r\n\r\n<p>📝 Content Writing: Generate blogs, articles, and social posts in seconds.<br />\r\n🎨 Creative Ideas: Get smart suggestions for designs, campaigns, and brainstorming.<br />\r\n📊 Data Insights: Let AI summarize reports and highlight key points.<br />\r\n🌐 Language Support: Instantly translate and reach global audiences.<br />\r\n💬 Smart Chatbots: Provide 24/7 customer support automatically.<br />\r\n💡 Pro Tips</p>\r\n\r\n<p>✍️ Start with a clear headline &amp; add a short summary.<br />\r\n🧩 Use sections (H2/H3) to keep content structured.<br />\r\n🔁 Iterate quickly&mdash;draft, refine, and publish.<br />\r\n🚦 Ready to create something amazing? Hit &ldquo;Save&rdquo; 💾, share 📤, and inspire your audience today! 🌟</p>\r\n', '2025-09-08', 1, 2, 'Quick bytes volumn 1', '1757328241_The-Future-of-AI-and-Its-Impact-on-Humanity.jpg', NULL, NULL, 'published', '2025-09-08 10:44:01', NULL),
(24, 'Ai tips of this week', '<p>✨ Welcome to Our Awesome AI-Powered Portal &nbsp;Toolbox Volumn 1 Subcategory&nbsp;🎉<br />\r\n👋 Hello User,</p>\r\n\r\n<p>We&rsquo;re super excited to have you here! 💡 This editor allows you to create rich content with style, emojis, and smart formatting. 😍 Plus, with the power of AI tools 🤖, you can now write faster, smarter, and more creatively than ever before.</p>\r\n\r\n<p>🚀 Key Features You&rsquo;ll Love</p>\r\n\r\n<p>✅ Write &amp; Edit with bold, italic, and underline<br />\r\n✅ Insert links 🔗, images 🖼️, and tables 📊<br />\r\n✅ Organize your work with lists:<br />\r\n🎯 Stay focused on your goals<br />\r\n📌 Keep your notes handy<br />\r\n🕒 Save valuable time<br />\r\n🤖 How AI Tools Can Help You</p>\r\n\r\n<p>📝 Content Writing: Generate blogs, articles, and social posts in seconds.<br />\r\n🎨 Creative Ideas: Get smart suggestions for designs, campaigns, and brainstorming.<br />\r\n📊 Data Insights: Let AI summarize reports and highlight key points.<br />\r\n🌐 Language Support: Instantly translate and reach global audiences.<br />\r\n💬 Smart Chatbots: Provide 24/7 customer support automatically.<br />\r\n💡 Pro Tips</p>\r\n\r\n<p>✍️ Start with a clear headline &amp; add a short summary.<br />\r\n🧩 Use sections (H2/H3) to keep content structured.<br />\r\n🔁 Iterate quickly&mdash;draft, refine, and publish.<br />\r\n🚦 Ready to create something amazing? Hit &ldquo;Save&rdquo; 💾, share 📤, and inspire your audience today! 🌟</p>\r\n', '2025-09-08', 1, 3, 'Ai tips of this week v3', '1757328301_The-Future-of-AI-and-Its-Impact-on-Humanity.jpg', NULL, NULL, 'published', '2025-09-08 10:45:01', NULL),
(25, 'Toolbox Tuesday new', '<p>🚀 Key Features You&rsquo;ll Love</p>\r\n\r\n<p>✅ Write &amp; Edit with bold, italic, and underline<br />\r\n✅ Insert links 🔗, images 🖼️, and tables 📊<br />\r\n✅ Organize your work with lists:<br />\r\n🎯 Stay focused on your goals<br />\r\n📌 Keep your notes handy<br />\r\n🕒 Save valuable time</p>\r\n', '2025-09-09', 1, 4, 'Toolbox Tuesday new subcategory ', '1757413333_what-is-ai-artificial-intelligence.jpg', NULL, NULL, 'published', '2025-09-09 10:22:13', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `subscribers`
--

CREATE TABLE `subscribers` (
  `id` int(11) NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `subscribers`
--

INSERT INTO `subscribers` (`id`, `name`, `email`, `created_at`, `status`) VALUES
(1, 'Kushal Kamble', 'kushal.kamble@mitsde.com', '2025-08-28 08:55:59', 1),
(3, 'shahrukh khan', 'kushal.kamble1806@gmail.com', '2025-09-02 06:35:40', 1),
(4, 'akshay kumar', 'manager1@gmail.com', '2025-09-02 06:36:05', 1),
(6, 'Amitabh bacchan', 'amitabh@example.com', '2025-09-04 05:17:19', 0);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`),
  ADD KEY `idx_categories_slug` (`slug`);

--
-- Indexes for table `component_master`
--
ALTER TABLE `component_master`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_component_category` (`category_id`);

--
-- Indexes for table `newsletter_logs`
--
ALTER TABLE `newsletter_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_logs_newsletter` (`newsletter_id`),
  ADD KEY `idx_logs_subscriber_email` (`subscriber_email`);

--
-- Indexes for table `newsletter_master`
--
ALTER TABLE `newsletter_master`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_nl_category` (`category_id`);

--
-- Indexes for table `posts`
--
ALTER TABLE `posts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_posts_author` (`author_id`),
  ADD KEY `idx_posts_category` (`category_id`),
  ADD KEY `idx_posts_component` (`component_id`);

--
-- Indexes for table `subscribers`
--
ALTER TABLE `subscribers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admins`
--
ALTER TABLE `admins`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `component_master`
--
ALTER TABLE `component_master`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `newsletter_logs`
--
ALTER TABLE `newsletter_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=94;

--
-- AUTO_INCREMENT for table `newsletter_master`
--
ALTER TABLE `newsletter_master`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT for table `posts`
--
ALTER TABLE `posts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `subscribers`
--
ALTER TABLE `subscribers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `component_master`
--
ALTER TABLE `component_master`
  ADD CONSTRAINT `fk_component_category` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `newsletter_logs`
--
ALTER TABLE `newsletter_logs`
  ADD CONSTRAINT `fk_logs_newsletter` FOREIGN KEY (`newsletter_id`) REFERENCES `newsletter_master` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `newsletter_master`
--
ALTER TABLE `newsletter_master`
  ADD CONSTRAINT `fk_nl_category` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `posts`
--
ALTER TABLE `posts`
  ADD CONSTRAINT `fk_posts_author` FOREIGN KEY (`author_id`) REFERENCES `admins` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_posts_category` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_posts_component` FOREIGN KEY (`component_id`) REFERENCES `component_master` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
