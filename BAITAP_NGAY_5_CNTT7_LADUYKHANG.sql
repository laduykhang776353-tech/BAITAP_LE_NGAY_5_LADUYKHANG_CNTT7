CREATE DATABASE Cine_Magic;

USE Cine_Magic;

CREATE TABLE movies (
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255) NOT NULL,
    duration_minutes INT NOT NULL,
    age_restriction INT DEFAULT 0,
    
    CONSTRAINT chk_age CHECK (age_restriction IN (0, 13, 16, 18))
);

CREATE TABLE rooms (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    max_seats INT NOT NULL,
    status VARCHAR(20) DEFAULT 'active',
    
    CONSTRAINT chk_status CHECK (status IN ('active', 'maintenance'))
);

CREATE TABLE showtimes (
    id INT PRIMARY KEY AUTO_INCREMENT,
    movie_id INT NOT NULL,
    room_id INT NOT NULL,
    show_time DATETIME NOT NULL,
    ticket_price DECIMAL(10,2) NOT NULL,
    
    CONSTRAINT fk_movie FOREIGN KEY (movie_id) REFERENCES movies(id),
    CONSTRAINT fk_room FOREIGN KEY (room_id) REFERENCES rooms(id),
    
    CONSTRAINT chk_price CHECK (ticket_price >= 0)
);

CREATE TABLE bookings (
    id INT PRIMARY KEY AUTO_INCREMENT,
    showtime_id INT NOT NULL,
    customer_name VARCHAR(255) NOT NULL,
    phone VARCHAR(20) NOT NULL,
    booking_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    
    CONSTRAINT fk_showtime FOREIGN KEY (showtime_id) REFERENCES showtimes(id)
);

INSERT INTO movies (title, duration_minutes, age_restriction) VALUES
('Avengers: Secret Wars', 150, 13),
('Fast & Furious 11', 140, 16),
('Doraemon Movie 2026', 100, 0),
('The Nun 3', 110, 18);


INSERT INTO rooms (name, max_seats, status) VALUES
('Room 1', 100, 'active'),
('Room 2', 80, 'active'),
('Room 3', 120, 'maintenance');

INSERT INTO showtimes (movie_id, room_id, show_time, ticket_price) VALUES
(1, 1, '2026-05-01 09:00:00', 90000),
(2, 2, '2026-05-01 10:30:00', 95000),
(3, 1, '2026-05-01 13:00:00', 70000),
(4, 2, '2026-05-01 15:30:00', 100000),
(1, 1, '2026-05-01 18:00:00', 120000);

INSERT INTO bookings (showtime_id, customer_name, phone) VALUES
(1, 'Nguyen Van A', '0901234567'),
(1, 'Tran Thi B', '0912345678'),
(2, 'Le Van C', '0923456789'),
(2, 'Pham Thi D', '0934567890'),
(3, 'Hoang Van E', '0945678901'),
(3, 'Do Thi F', '0956789012'),
(4, 'Bui Van G', '0967890123'),
(4, 'Nguyen Thi H', '0978901234'),
(5, 'Tran Van I', '0989012345'),
(5, 'Le Thi K', '0990123456');