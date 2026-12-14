CREATE DATABASE IF NOT EXISTS gentlemans_cut CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE gentlemans_cut;

CREATE TABLE IF NOT EXISTS admins (
 admin_id INT AUTO_INCREMENT PRIMARY KEY,
 username VARCHAR(80) NOT NULL UNIQUE,
 password_hash CHAR(64) NOT NULL
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS customers (
 customer_id INT AUTO_INCREMENT PRIMARY KEY,
 full_name VARCHAR(150) NOT NULL,
 whatsapp_number VARCHAR(20) NOT NULL UNIQUE,
 email VARCHAR(190) NULL,
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS barbers (
 barber_id INT AUTO_INCREMENT PRIMARY KEY,
 barber_name VARCHAR(120) NOT NULL,
 specialization VARCHAR(190),
 profile_photo TEXT,
 availability_status ENUM('Available','Unavailable') NOT NULL DEFAULT 'Available',
 specialty_tags VARCHAR(255) DEFAULT ''
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS services (
 service_id INT AUTO_INCREMENT PRIMARY KEY,
 service_name VARCHAR(150) NOT NULL,
 description TEXT,
 duration INT NOT NULL,
 category VARCHAR(100),
 is_active TINYINT(1) NOT NULL DEFAULT 1,
 price INT NOT NULL DEFAULT 0
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS bookings (
 booking_id INT AUTO_INCREMENT PRIMARY KEY,
 customer_id INT NOT NULL,
 barber_id INT NOT NULL,
 booking_date DATE NOT NULL,
 booking_time TIME NOT NULL,
 queue_number INT NOT NULL,
 total_duration INT NOT NULL,
 booking_status ENUM('Pending','Confirmed','In Progress','Completed','Cancelled') NOT NULL DEFAULT 'Pending',
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 UNIQUE KEY ux_queue (booking_date,queue_number),
 CONSTRAINT fk_book_customer FOREIGN KEY(customer_id) REFERENCES customers(customer_id) ON DELETE CASCADE,
 CONSTRAINT fk_book_barber FOREIGN KEY(barber_id) REFERENCES barbers(barber_id)
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS booking_details (
 booking_detail_id INT AUTO_INCREMENT PRIMARY KEY,
 booking_id INT NOT NULL,
 service_id INT NOT NULL,
 CONSTRAINT fk_detail_booking FOREIGN KEY(booking_id) REFERENCES bookings(booking_id) ON DELETE CASCADE,
 CONSTRAINT fk_detail_service FOREIGN KEY(service_id) REFERENCES services(service_id)
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS reminders (
 reminder_id INT AUTO_INCREMENT PRIMARY KEY,
 booking_id INT NOT NULL,
 reminder_schedule DATETIME NOT NULL,
 reminder_status ENUM('Scheduled','Sent','Failed') NOT NULL DEFAULT 'Scheduled',
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 CONSTRAINT fk_reminder_booking FOREIGN KEY(booking_id) REFERENCES bookings(booking_id) ON DELETE CASCADE
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS reminder_log (
 log_id INT AUTO_INCREMENT PRIMARY KEY,
 reminder_id INT NOT NULL,
 attempt_number INT NOT NULL,
 delivery_status VARCHAR(30) NOT NULL,
 detail TEXT,
 sent_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 CONSTRAINT fk_log_reminder FOREIGN KEY(reminder_id) REFERENCES reminders(reminder_id) ON DELETE CASCADE
) ENGINE=InnoDB;

INSERT IGNORE INTO admins(username,password_hash) VALUES ('admin','240be518fabd2724ddb6f04eeb1da5967448d7e831c08c8fa822809f74c720a9');
INSERT IGNORE INTO services(service_id,service_name,description,duration,category,price) VALUES
(1,'Haircut','Potongan rambut sesuai model pilihan.',30,'Hair Cut',50000),
(2,'Hair Wash','Keramas dan pijat kepala.',30,'Hair Care',25000),
(3,'Haircut + Hair Wash','Paket potong dan keramas.',60,'Package',70000),
(4,'Hair Styling','Penataan rambut.',30,'Styling',30000),
(5,'Hair Coloring','Pewarnaan rambut.',90,'Coloring',150000),
(6,'Hair Treatment','Perawatan rambut dan kulit kepala.',60,'Hair Care',100000);
INSERT IGNORE INTO barbers(barber_id,barber_name,specialization,specialty_tags) VALUES
(1,'Andi Pratama','Classic Cut & Fade','quick,fade'),
(2,'Rizky Maulana','Modern Styling','detail'),
(3,'Dimas Saputra','Hair Coloring & Treatment','coloring,detail');
