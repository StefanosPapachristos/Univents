
USE `ismgroup19`;

DROP TABLE IF EXISTS `bookmark`;
DROP TABLE IF EXISTS `comment`;
DROP TABLE IF EXISTS `event`;
DROP TABLE IF EXISTS `student`;
DROP TABLE IF EXISTS `user`;

CREATE TABLE `user` (
  `id`       INT NOT NULL AUTO_INCREMENT,
  `name`     VARCHAR(50)  NOT NULL,
  `surname`  VARCHAR(50)  NOT NULL,
  `email`    VARCHAR(100) NOT NULL,
  `username` VARCHAR(50)  NOT NULL,
  `password` VARCHAR(50)  NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username_UNIQUE` (`username`),
  UNIQUE KEY `email_UNIQUE` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;


CREATE TABLE `student` (
  `id`       INT NOT NULL,
  `name`     VARCHAR(50)  NOT NULL,
  `surname`  VARCHAR(50)  NOT NULL,
  `email`    VARCHAR(100) NOT NULL,
  `username` VARCHAR(50)  NOT NULL,
  `password` VARCHAR(50)  NOT NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `fk_student_user` FOREIGN KEY (`id`) REFERENCES `user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;


CREATE TABLE `event` (
  `event_id`               INT NOT NULL AUTO_INCREMENT,
  `event_type`             VARCHAR(30)  NOT NULL,      -- 'talk' / 'challenge' / 'volunteering'
  `name`                   VARCHAR(100) NOT NULL,
  `event_date`             DATE         NOT NULL,
  `location`               VARCHAR(100) NULL,
  `description`            TEXT         NULL,
  `organizer_name`         VARCHAR(100) NULL,
  `organizer_social_media` VARCHAR(100) NULL,
  PRIMARY KEY (`event_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE `comment` (
  `comment_id`   INT NOT NULL AUTO_INCREMENT,
  `comment_text` TEXT      NOT NULL,
  `comment_date` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `student_id`   INT NOT NULL,
  `event_id`     INT NOT NULL,
  PRIMARY KEY (`comment_id`),
  CONSTRAINT `fk_comment_student` FOREIGN KEY (`student_id`) REFERENCES `student` (`id`),
  CONSTRAINT `fk_comment_event`   FOREIGN KEY (`event_id`)   REFERENCES `event` (`event_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;


CREATE TABLE `bookmark` (
  `student_id` INT NOT NULL,
  `event_id`   INT NOT NULL,
  PRIMARY KEY (`student_id`, `event_id`),
  CONSTRAINT `fk_bookmark_student` FOREIGN KEY (`student_id`) REFERENCES `student` (`id`),
  CONSTRAINT `fk_bookmark_event`   FOREIGN KEY (`event_id`)   REFERENCES `event` (`event_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



INSERT INTO `user` (`id`, `name`, `surname`, `email`, `username`, `password`) VALUES
(1, 'Ελπίδα', 'Κυριακοπούλου', 't8240271@aueb.gr', 'elpida', '1111'),
(2, 'Άρης',   'Γιαννακόπουλος', 't8240027@aueb.gr', 'aris',   '2222');

INSERT INTO `student` (`id`, `name`, `surname`, `email`, `username`, `password`) VALUES
(1, 'Ελπίδα', 'Κυριακοπούλου', 't8240271@aueb.gr', 'elpida', '1111'),
(2, 'Άρης',   'Γιαννακόπουλος', 't8240027@aueb.gr', 'aris',   '2222');

INSERT INTO `event` (`event_type`, `name`, `event_date`, `location`, `description`, `organizer_name`, `organizer_social_media`) VALUES
('talk', 'Panathenea', '2026-05-18', 'Αθήνα',
 'Το ετήσιο πολιτιστικό και αθλητικό φεστιβάλ με διαγωνισμούς, εκθέσεις και live performances στο κέντρο της Αθήνας.',
 'ΟΠΑ', '@aueb'),
('talk', 'TechBiz', '2026-09-24', 'Αθήνα',
 'Συνέδριο καινοτομίας και επιχειρηματικότητας. Γνωρίστε startups, επενδυτές και τις τελευταίες τεχνολογικές τάσεις.',
 'TechBiz', '@techbiz');

INSERT INTO `comment` (`comment_text`, `student_id`, `event_id`) VALUES
('Καλο συνεδριο, θα το προτεινα για φοιτητές που ασχολουνται με την επιχειρηματικότητα!', 1, 1);

SELECT * FROM `user`;
SELECT * FROM `student`;
SELECT * FROM `event`;
SELECT * FROM `comment`;