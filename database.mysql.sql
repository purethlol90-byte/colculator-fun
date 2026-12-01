DROP DATABASE IF EXISTS `frame`;

CREATE DATABASE `frame`
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE `frame`;

CREATE TABLE IF NOT EXISTS `users` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `email` VARCHAR(255) NOT NULL,
  `avatar_initials` VARCHAR(10) NOT NULL DEFAULT '',
  `password_hash` VARCHAR(255) NULL,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `photos` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` BIGINT UNSIGNED NULL,
  `title` VARCHAR(200) NOT NULL,
  `description` TEXT NULL,
  `image_url` VARCHAR(2048) NOT NULL,
  `storage_provider` VARCHAR(50) NOT NULL DEFAULT 'external',
  `storage_key` VARCHAR(2048) NULL,
  `width` INT UNSIGNED NULL,
  `height` INT UNSIGNED NULL,
  `is_public` BOOLEAN NOT NULL DEFAULT TRUE,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `photos_user_id_index` (`user_id`),
  KEY `photos_created_at_index` (`created_at`),
  CONSTRAINT `photos_user_id_foreign`
    FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
    ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `likes` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `photo_id` BIGINT UNSIGNED NOT NULL,
  `user_id` BIGINT UNSIGNED NULL,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `likes_photo_user_unique` (`photo_id`, `user_id`),
  KEY `likes_user_id_index` (`user_id`),
  CONSTRAINT `likes_photo_id_foreign`
    FOREIGN KEY (`photo_id`) REFERENCES `photos` (`id`)
    ON DELETE CASCADE,
  CONSTRAINT `likes_user_id_foreign`
    FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
    ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `comments` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `photo_id` BIGINT UNSIGNED NOT NULL,
  `user_id` BIGINT UNSIGNED NULL,
  `body` TEXT NOT NULL,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `comments_photo_id_index` (`photo_id`),
  KEY `comments_created_at_index` (`created_at`),
  CONSTRAINT `comments_photo_id_foreign`
    FOREIGN KEY (`photo_id`) REFERENCES `photos` (`id`)
    ON DELETE CASCADE,
  CONSTRAINT `comments_user_id_foreign`
    FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
    ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `users` (`name`, `email`, `avatar_initials`)
VALUES
  ('Mia Chen', 'mia@example.com', 'MC'),
  ('Leo Park', 'leo@example.com', 'LP'),
  ('Sofia Reed', 'sofia@example.com', 'SR'),
  ('Theo Miller', 'theo@example.com', 'TM')
ON DUPLICATE KEY UPDATE
  `name` = VALUES(`name`),
  `avatar_initials` = VALUES(`avatar_initials`);

INSERT INTO `photos`
  (`user_id`, `title`, `description`, `image_url`, `storage_provider`, `height`)
VALUES
  (1, 'Quiet morning', 'A quiet landscape under soft morning light.',
   'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?auto=format&fit=crop&w=900&q=85',
   'external', 520),
  (2, 'Ocean blue', 'A wide open view toward the ocean.',
   'https://images.unsplash.com/photo-1500534314209-a25ddb2bd429?auto=format&fit=crop&w=900&q=85',
   'external', 680),
  (3, 'City in motion', 'A dynamic cityscape viewed from above.',
   'https://images.unsplash.com/photo-1477959858617-67f85cf4f1df?auto=format&fit=crop&w=900&q=85',
   'external', 450),
  (4, 'Green escape', 'Sunlight passing through a green forest.',
   'https://images.unsplash.com/photo-1441974231531-c6227db76b6e?auto=format&fit=crop&w=900&q=85',
   'external', 610),
  (1, 'Soft light', 'Warm sunlight over a calm landscape.',
   'https://images.unsplash.com/photo-1504198453319-5ce911bafcde?auto=format&fit=crop&w=900&q=85',
   'external', 470),
  (2, 'Desert road', 'An open road running through the desert.',
   'https://images.unsplash.com/photo-1500534623283-312aade485b7?auto=format&fit=crop&w=900&q=85',
   'external', 560),
  (3, 'Slow weekend', 'Green leaves and a peaceful afternoon.',
   'https://images.unsplash.com/photo-1497250681960-ef046c08a56e?auto=format&fit=crop&w=900&q=85',
   'external', 640),
  (4, 'Far horizon', 'Mountain peaks beneath an open sky.',
   'https://images.unsplash.com/photo-1464822759023-fed622ff2c3b?auto=format&fit=crop&w=900&q=85',
   'external', 490);
