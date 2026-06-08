-- Database setup for selection_student project
-- Run this in phpMyAdmin or MySQL CLI

CREATE DATABASE IF NOT EXISTS `selection_student` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `selection_student`;

-- Users table for students/admins
CREATE TABLE IF NOT EXISTS `users` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `username` VARCHAR(100) NOT NULL UNIQUE,
  `password` VARCHAR(255) NOT NULL,
  `role` ENUM('student','admin') NOT NULL DEFAULT 'student',
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Example: insert a test user (replace hashed_password_here with password_hash result)
-- Recommended: create users via PHP using password_hash()
-- For quick testing you can insert a pre-hashed password. Example (generated via PHP):
-- INSERT INTO `users` (`username`, `password`, `role`) VALUES ('student1', '$2y$10$examplehash...', 'student');

-- If you need a simple plaintext test (NOT recommended):
-- INSERT INTO `users` (`username`, `password`, `role`) VALUES ('student1', '12345678', 'student');

-- Additional tables (if required):
-- CREATE TABLE `selections` (...);

-- End of file
