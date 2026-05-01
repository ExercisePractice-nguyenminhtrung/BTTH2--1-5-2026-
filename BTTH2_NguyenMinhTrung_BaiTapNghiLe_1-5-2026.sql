CREATE DATABASE IF NOT EXISTS cine_magic;
USE cine_magic;

CREATE TABLE IF NOT EXISTS movies (
	id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    duration_minutes TIME NOT NULL,
    age_restriction TINYINT NOT NULL DEFAULT 0
);

CREATE TABLE IF NOT EXISTS rooms (
	id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    max_seats TINYINT NOT NULL,
    status ENUM('active', 'maintenance') DEFAULT 'active' NOT NULL
);

CREATE TABLE IF NOT EXISTS showtimes (
	id INT AUTO_INCREMENT PRIMARY KEY,
    movie_id INT NOT NULL,
    room_id INT NOT NULL,
    show_time TIMESTAMP NOT NULL,
    ticket_price DECIMAL(10,2) NOT NULL CHECK(ticket_price >= 0),
    FOREIGN KEY (movie_id) REFERENCES movies (id),
    FOREIGN KEY (room_id) REFERENCES rooms (id)
);

CREATE TABLE IF NOT EXISTS bookings (
	id INT AUTO_INCREMENT PRIMARY KEY,
    showtime_id INT NOT NULL,
    customer_name VARCHAR(255) NOT NULL,
    phone CHAR(10) NOT NULL UNIQUE,
    booking_date TIMESTAMP NOT NULL,
    FOREIGN KEY (showtime_id) REFERENCES showtimes (id)
);

INSERT INTO movies (title, duration_minutes, age_restriction) VALUES ('Mai', '02:11:00', 18),
('Lật Mặt 7: Một Điều Ước', '02:10:00', 13),
('Nhà Bà Nữ', '01:42:00', 16),
('Bố Già', '02:08:00', 13);

INSERT INTO rooms (name, max_seats, status) VALUES ('Phòng 1', 100, 'active'),
('Phòng 2', 80, 'active'),
('Phòng 3', 60, 'maintenance');

INSERT INTO showtimes (movie_id, room_id, show_time, ticket_price) VALUES (1, 1, '2026-05-02 18:00:00', 90000),
(2, 1, '2026-05-02 21:00:00', 100000),
(3, 2, '2026-05-03 19:00:00', 120000),
(4, 2, '2026-05-03 16:00:00', 80000),
(1, 1, '2026-05-04 20:00:00', 95000);

INSERT INTO bookings (showtime_id, customer_name, phone, booking_date) VALUES (1, 'Nguyen Van A', '0900000001', '2026-05-01 10:00:00'),
(1, 'Tran Thi B', '0900000002', '2026-05-01 10:05:00'),
(2, 'Le Van C', '0900000003', '2026-05-01 11:00:00'),
(2, 'Pham Thi D', '0900000004', '2026-05-01 11:10:00'),
(3, 'Hoang Van E', '0900000005', '2026-05-01 12:00:00'),
(3, 'Do Thi F', '0900000006', '2026-05-01 12:15:00'),
(4, 'Nguyen Van G', '0900000007', '2026-05-01 13:00:00'),
(4, 'Tran Thi H', '0900000008', '2026-05-01 13:20:00'),
(5, 'Le Van I', '0900000009', '2026-05-01 14:00:00'),
(5, 'Pham Thi K', '0900000010', '2026-05-01 14:30:00');
