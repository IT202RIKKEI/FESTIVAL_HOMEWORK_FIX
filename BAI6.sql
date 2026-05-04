<<<<<<< HEAD
=======
CREATE DATABASE cineMagic;
USE cineMagic;

CREATE TABLE movies (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    duration_minutes INT NOT NULL,
    age_restriction INT DEFAULT 0 CHECK (age_restriction IN (0, 13, 16, 18))
);

-- Bảng rooms
CREATE TABLE rooms (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    max_seats INT NOT NULL,
    status ENUM('active', 'maintenance') DEFAULT 'active'
);

-- Bảng showtimes
CREATE TABLE showtimes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    movie_id INT NOT NULL,
    room_id INT NOT NULL,
    show_time DATETIME NOT NULL,
    ticket_price DECIMAL(10,2) NOT NULL CHECK (ticket_price >= 0),

    FOREIGN KEY (movie_id) REFERENCES movies(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    FOREIGN KEY (room_id) REFERENCES rooms(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- Bảng bookings
CREATE TABLE bookings (
    id INT AUTO_INCREMENT PRIMARY KEY,
    showtime_id INT NOT NULL,
    customer_name VARCHAR(255) NOT NULL,
    phone VARCHAR(20) NOT NULL,
    booking_date DATETIME DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (showtime_id) REFERENCES showtimes(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);


-- ======================
-- THÊM DỮ LIỆU MOVIES
-- ======================
INSERT INTO movies (title, duration_minutes, age_restriction) VALUES
('Avengers: Secret Wars', 150, 13),
('Fast & Furious 11', 140, 16),
('The Nun 2', 110, 18), -- phim 18+
('Kung Fu Panda 4', 95, 0);

-- ======================
-- THÊM DỮ LIỆU ROOMS
-- ======================
INSERT INTO rooms (name, max_seats, status) VALUES
('Phòng 1', 100, 'active'),
('Phòng 2', 80, 'active'),
('Phòng 3', 120, 'maintenance'); -- phòng bảo trì

-- ======================
-- THÊM SHOWTIMES
-- (KHÔNG dùng phòng 3 vì đang bảo trì)
-- ======================
INSERT INTO showtimes (movie_id, room_id, show_time, ticket_price) VALUES
(1, 1, '2026-05-02 09:00:00', 80000),
(2, 1, '2026-05-02 12:00:00', 90000),
(3, 2, '2026-05-02 15:00:00', 100000),
(4, 2, '2026-05-02 18:00:00', 85000),
(1, 2, '2026-05-02 21:00:00', 95000);

-- ======================
-- THÊM BOOKINGS (10 vé)
-- ======================
INSERT INTO bookings (showtime_id, customer_name, phone, booking_date) VALUES
(1, 'Nguyen Van A', '0900000001', NOW()),
(1, 'Tran Thi B', '0900000002', NOW()),
(2, 'Le Van C', '0900000003', NOW()),
(2, 'Pham Thi D', '0900000004', NOW()),
(3, 'Hoang Van E', '0900000005', NOW()),
(3, 'Vo Thi F', '0900000006', NOW()),
(4, 'Dang Van G', '0900000007', NOW()),
(4, 'Bui Thi H', '0900000008', NOW()),
(5, 'Do Van I', '0900000009', NOW()),
(5, 'Nguyen Thi K', '0900000010', NOW());


>>>>>>> 274b4fa (UP LAI)
-- ======================

-- ======================
UPDATE rooms
SET status = 'maintenance'
WHERE id = 1;


-- ======================

-- ======================
UPDATE showtimes
SET room_id = 2
WHERE room_id = 1;


-- ======================

-- ======================
DELETE FROM bookings
WHERE phone = '0987654321';


-- ======================

-- ======================


DELETE FROM bookings
WHERE showtime_id IN (
    SELECT id FROM showtimes WHERE movie_id = 3
);


DELETE FROM showtimes
WHERE movie_id = 3;


DELETE FROM movies
WHERE id = 3;