CREATE DATABASE IF NOT EXISTS alraai_hospital CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE alraai_hospital;
CREATE TABLE users (
 id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 name VARCHAR(150) NOT NULL,
 email VARCHAR(190) NOT NULL UNIQUE,
 password_hash VARCHAR(255) NOT NULL,
 role ENUM('user','admin') NOT NULL DEFAULT 'user',
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;
CREATE TABLE clinics (
 id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 name VARCHAR(150) NOT NULL,
 description TEXT NULL,
 icon VARCHAR(50) DEFAULT '🏥',
 active TINYINT(1) NOT NULL DEFAULT 1,
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;
CREATE TABLE doctors (
 id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 clinic_id INT UNSIGNED NOT NULL,
 name VARCHAR(150) NOT NULL,
 specialty VARCHAR(180) NULL,
 active TINYINT(1) NOT NULL DEFAULT 1,
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 FOREIGN KEY (clinic_id) REFERENCES clinics(id) ON DELETE RESTRICT
) ENGINE=InnoDB;
CREATE TABLE schedules (
 id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 doctor_id INT UNSIGNED NOT NULL,
 day_date DATE NOT NULL,
 start_time TIME NOT NULL,
 end_time TIME NOT NULL,
 capacity INT UNSIGNED NOT NULL,
 booked INT UNSIGNED NOT NULL DEFAULT 0,
 active TINYINT(1) NOT NULL DEFAULT 1,
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 CHECK (capacity > 0), CHECK (booked <= capacity),
 FOREIGN KEY (doctor_id) REFERENCES doctors(id) ON DELETE RESTRICT,
 UNIQUE KEY doctor_date_time (doctor_id, day_date, start_time, end_time)
) ENGINE=InnoDB;
CREATE TABLE bookings (
 id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 user_id INT UNSIGNED NOT NULL,
 schedule_id INT UNSIGNED NOT NULL,
 status ENUM('confirmed','cancelled') NOT NULL DEFAULT 'confirmed',
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE RESTRICT,
 FOREIGN KEY (schedule_id) REFERENCES schedules(id) ON DELETE RESTRICT
) ENGINE=InnoDB;
-- Example clinics; these may also be added via the admin panel.
INSERT INTO clinics(name,description,icon) VALUES
('عيادة الأطفال','طب الأطفال ومتابعة النمو','👶'),
('عيادة القلب','القلب والأوعية الدموية','❤️'),
('عيادة الداخلية','الأمراض الداخلية','🩺'),
('عيادة الجراحة','الجراحة العامة','🏥');
