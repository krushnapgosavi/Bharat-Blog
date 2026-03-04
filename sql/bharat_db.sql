-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Mar 04, 2026 at 12:02 PM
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
-- Database: `bharat`
--

-- --------------------------------------------------------

--
-- Table structure for table `contact`
--

CREATE TABLE `contact` (
  `sno` int(50) NOT NULL,
  `name` text NOT NULL,
  `phone_num` varchar(50) NOT NULL,
  `msg` text NOT NULL,
  `date` datetime NOT NULL DEFAULT current_timestamp(),
  `email` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `post`
--

CREATE TABLE `post` (
  `sno` int(11) NOT NULL,
  `title` text NOT NULL,
  `slug` text NOT NULL,
  `content` text NOT NULL,
  `date` datetime NOT NULL,
  `img_file` text NOT NULL,
  `sub_heading` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `post`
--

INSERT INTO `post` (`sno`, `title`, `slug`, `content`, `date`, `img_file`, `sub_heading`) VALUES
(1, 'Vedas', 'About the 4 vedas which contains all the knowledge of world', 'The Vedas (/ˈveɪdəz/[4] or /ˈviːdəz/;[5] Sanskrit: वेदः, romanized: Vēdaḥ, lit. \'knowledge\'), sometimes collectively called the Veda, are a large body of religious texts originating in ancient India. Composed in Vedic Sanskrit, the texts constitute the oldest layer of Sanskrit literature and the oldest scriptures of Hinduism.[6][7][8]\r\n\r\nThere are four Vedas: the Rigveda, the Yajurveda, the Samaveda and the Atharvaveda.[9][10] Each Veda has four subdivisions – the Samhitas (mantras and benedictions), the Brahmanas (commentaries on and explanation of rituals, ceremonies and sacrifices – Yajñas), the Aranyakas (text on rituals, ceremonies, sacrifices and symbolic-sacrifices), and the Upanishads (texts discussing meditation, philosophy and spiritual knowledge).[9][11][12] Some scholars add a fifth category – the Upāsanās (worship).[13][14] The texts of the Upanishads discuss ideas akin to the heterodox śramana traditions.[15] The Samhitas and Brahmanas describe daily rituals and are generally meant for the Brahmacharya and Gr̥hastha stages of the Chaturashrama system, while the Aranyakas and Upanishads are meant for the Vānaprastha and Sannyasa stages, respectively.\r\n\r\nVedas are śruti (\"what is heard\"),[16] distinguishing them from other religious texts, which are called smr̥ti (\"what is remembered\"). Hindus consider the Vedas to be apauruṣeya, which means \"not of a man, superhuman\"[17] and \"impersonal, authorless\",[18][19][20] revelations of sacred sounds and texts heard by ancient sages after intense meditation.[21][22]\r\n\r\nThe Vedas have been orally transmitted since the 2nd millennium BCE with the help of elaborate mnemonic techniques.[23][24][25] The mantras—the oldest part of the Vedas—are recited in the modern age for their phonology rather than their semantics, and are regarded as \"primordial rhythms of creation\", preceding the forms to which they refer.[26] By reciting them the cosmos is regenerated, \"by enlivening and nourishing the forms of creation at their base.\"[26]\r\n\r\nThe various Indian philosophies and Hindu sects have taken differing positions on the Vedas. Schools of Indian philosophy that acknowledge the importance or primal authority of the Vedas comprise Hindu philosophy specifically and are together classified as the six \"orthodox\" (āstika) schools.[note 2] However, śramaṇa traditions, such as Charvaka, Ajivika, Buddhism, and Jainism, which did not regard the Vedas as authoritative, are referred to as \"heterodox\" or \"non-orthodox\" (nāstika) schools.[15][27]', '2026-03-04 16:17:32', 'C:\\Users\\tothe\\Downloads\\(Sukta_1),_Adhyaya_1,_lines_1.1.1_to_1.1.9,_Sanskrit,_Devanagari.jpg', 'The Ultimate Knowledge Source'),
(2, 'Vedas', 'About the 4 vedas which contains all the knowledge of world', 'rig ved\r\nyajurved\r\nsamved\r\natharvaved', '2026-03-04 16:20:43', 'C:\\Users\\tothe\\Downloads\\(Sukta_1),_Adhyaya_1,_lines_1.1.1_to_1.1.9,_Sanskrit,_Devanagari.jpg', 'The Ultimate Knowledge Source');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `contact`
--
ALTER TABLE `contact`
  ADD PRIMARY KEY (`sno`);

--
-- Indexes for table `post`
--
ALTER TABLE `post`
  ADD PRIMARY KEY (`sno`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `contact`
--
ALTER TABLE `contact`
  MODIFY `sno` int(50) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `post`
--
ALTER TABLE `post`
  MODIFY `sno` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
