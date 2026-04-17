
--
-- Database: `think_less_app`
--

-- --------------------------------------------------------

--
-- Table structure for table `advice`
--

DROP TABLE IF EXISTS `advice`;
CREATE TABLE IF NOT EXISTS `advice` (
  `id` int NOT NULL AUTO_INCREMENT,
  `category` varchar(50) NOT NULL,
  `title` varchar(150) DEFAULT NULL,
  `message` text,
  `action_step` text,
  `mood_level` int DEFAULT NULL,
  `is_active` tinyint DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `advice`
--

INSERT INTO `advice` (`id`, `category`, `title`, `message`, `action_step`, `mood_level`, `is_active`, `created_at`) VALUES
(1, 'stress', 'Calm Yourself', 'Take a deep breath and slow your thinking.', 'Close your eyes for 10 seconds', 3, 1, '2026-04-16 17:39:04'),
(2, 'attached', 'Create Space', 'You may be too emotionally attached.', 'Focus on your personal goals today', 4, 1, '2026-04-16 17:39:04'),
(3, 'distant', 'Reconnect Slowly', 'You feel disconnected from others.', 'Send a simple message to someone', 2, 1, '2026-04-16 17:39:04'),
(4, 'overthinking', 'Stop Thinking', 'You are overanalyzing everything.', 'Take action instead of thinking', 5, 1, '2026-04-16 17:39:04');

-- --------------------------------------------------------

--
-- Table structure for table `decisions`
--

DROP TABLE IF EXISTS `decisions`;
CREATE TABLE IF NOT EXISTS `decisions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `keyword` varchar(100) DEFAULT NULL,
  `situation` text,
  `response` varchar(150) DEFAULT NULL,
  `explanation` text,
  `confidence_level` int DEFAULT NULL,
  `recommended_action` text,
  `is_active` tinyint DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `decisions`
--

INSERT INTO `decisions` (`id`, `keyword`, `situation`, `response`, `explanation`, `confidence_level`, `recommended_action`, `is_active`, `created_at`) VALUES
(1, 'study', 'User feels lazy to study', 'Start for 10 minutes', 'Small steps reduce pressure and increase focus', 90, 'Set a timer and begin now', 1, '2026-04-16 17:39:05'),
(2, 'relationship', 'User confused about relationship', 'Communicate calmly', 'Clear communication reduces misunderstanding', 85, 'Talk honestly with the other person', 1, '2026-04-16 17:39:05'),
(3, 'work', 'User unsure about work decision', 'Take a short break', 'A clear mind helps better decisions', 80, 'Step away and return later', 1, '2026-04-16 17:39:05'),
(4, 'Study', 'Hard to focus on exams', 'Break it down', 'Focusing on the whole syllabus is overwhelming. Study one chapter at a time.', 90, 'Study for 45 mins then take 15 min break', 1, '2026-04-16 19:18:50'),
(5, 'Work', 'Feeling burnout', 'Take a mini-break', 'Your brain needs rest to stay productive. Continuous work reduces efficiency.', 85, 'Go for a 10-minute walk right now', 1, '2026-04-16 19:18:50'),
(6, 'Relationship', 'Communication gap', 'Start an open talk', 'Avoiding the problem only creates more distance. Clarity brings peace.', 80, 'Schedule a time to talk tonight', 1, '2026-04-16 19:18:50'),
(7, 'Health', 'Lack of energy', 'Prioritize sleep', 'Physical health directly impacts decision making and mood.', 95, 'Go to bed 1 hour earlier tonight', 1, '2026-04-16 19:18:50'),
(8, 'Money', 'Overspending concerns', 'Track your expenses', 'Knowing where your money goes is the first step to financial control.', 88, 'Write down every penny spent today', 1, '2026-04-16 19:18:50'),
(9, 'Career', 'Stuck in career path', 'Seek mentorship', 'Getting an outside perspective can reveal paths you hadn\'t considered.', 82, 'Message a senior colleague for advice', 1, '2026-04-16 19:18:50'),
(10, 'family', 'Family gathering stress', 'Prioritize Quality Time', 'Family dynamics can be complex. Focus on one positive interaction rather than pleasing everyone.', 85, 'Plan a 1-on-1 activity with one family member', 1, '2026-04-16 19:29:59'),
(11, 'friends', 'Conflict with a friend', 'Listen First', 'Misunderstandings are often solved by listening rather than arguing your point immediately.', 80, 'Call your friend tomorrow just to listen', 1, '2026-04-16 19:29:59');

-- --------------------------------------------------------

--
-- Table structure for table `support_messages`
--

DROP TABLE IF EXISTS `support_messages`;
CREATE TABLE IF NOT EXISTS `support_messages` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(150) DEFAULT NULL,
  `message` text,
  `type` varchar(50) DEFAULT NULL,
  `priority_level` int DEFAULT NULL,
  `is_active` tinyint DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `support_messages`
--

INSERT INTO `support_messages` (`id`, `title`, `message`, `type`, `priority_level`, `is_active`, `created_at`) VALUES
(1, 'Stay Strong', 'You are stronger than you think.', 'motivation', 1, 1, '2026-04-16 17:39:05'),
(2, 'Keep Going', 'This moment will pass.', 'affirmation', 2, 1, '2026-04-16 17:39:05'),
(3, 'Daily Boost', 'You are doing your best and that is enough.', 'daily', 3, 1, '2026-04-16 17:39:05'),
(4, 'Stay Strong', 'You are capable of handling whatever comes your way today.', 'motivation', NULL, 1, '2026-04-16 19:19:00'),
(5, 'Better Choice', 'Every decision you make is a step toward a better version of you.', 'affirmation', NULL, 1, '2026-04-16 19:19:00'),
(6, 'Daily Tip', 'Progress is progress, no matter how small it seems.', 'daily', NULL, 1, '2026-04-16 19:19:00');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
CREATE TABLE IF NOT EXISTS `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `full_name` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `profile_image` varchar(255) DEFAULT NULL,
  `bio` text,
  `address` varchar(255) DEFAULT NULL,
  `city` varchar(100) DEFAULT NULL,
  `birthdate` date DEFAULT NULL,
  `is_active` tinyint DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
