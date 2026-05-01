CREATE DATABASE cine_magic2;
USE cine_magic2;

CREATE TABLE movies (
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255) NOT NULL,
    duration_minutes INT NOT NULL,
    age_restriction INT DEFAULT 0 CHECK (age_restriction IN (0, 13, 16, 18))
);

CREATE TABLE rooms (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    max_seats INT NOT NULL,
    status_room ENUM('active','maintenance') DEFAULT 'active' 
);

CREATE TABLE showtimes (
    id INT PRIMARY KEY AUTO_INCREMENT,
    movie_id INT NOT NULL,
    FOREIGN KEY (movie_id) REFERENCES movies(id),
    room_id INT NOT NULL,
    FOREIGN KEY (room_id) REFERENCES rooms(id),
    show_time DATETIME NOT NULL,
    ticket_price DECIMAL(10, 2) NOT NULL CHECK (ticket_price >= 0)
);

CREATE TABLE bookings (
    id INT PRIMARY KEY AUTO_INCREMENT,
    showtime_id INT NOT NULL,
    FOREIGN KEY (showtime_id) REFERENCES showtimes(id),
    customer_name VARCHAR(255) NOT NULL,
    phone VARCHAR(20) NOT NULL,
    booking_date DATETIME DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO movies (title, duration_minutes, age_restriction) VALUES
('Godzilla x Kong: Đế Chế Mới', 115, 13),
('Lật Mặt 7: Một Điều Ước', 138, 13),
('Mai', 131, 16),
('Deadpool & Wolverine', 127, 18);

INSERT INTO rooms (name, max_seats, status_room) VALUES
('Cinema 1', 120, 'active'),
('Cinema 2', 150, 'active'),
('Cinema 3', 100, 'maintenance');

INSERT INTO showtimes (movie_id, room_id, show_time, ticket_price) VALUES
(1, 1, '2026-05-01 18:00:00', 85000), 
(2, 2, '2026-05-01 19:30:00', 90000), 
(3, 1, '2026-05-01 20:30:00', 95000), 
(4, 2, '2026-05-01 22:00:00', 100000), 
(1, 2, '2026-05-02 09:00:00', 75000); 

INSERT INTO bookings (showtime_id, customer_name, phone) VALUES
(1, 'Nguyễn Minh Q', '0901234567'),
(1, 'Đặng Trần T', '0987654321'),
(2, 'Trần Văn A', '0911222333'),
(2, 'Lê Thị B', '0922333444'),
(3, 'Phạm Văn C', '0933444555'),
(3, 'Hoàng Thị D', '0944555666'),
(4, 'Ngô Văn E', '0955666777'),
(4, 'Vũ Thị F', '0966777888'),
(5, 'Đinh Văn G', '0977888999'),
(5, 'Lý Thị H', '0999000111');