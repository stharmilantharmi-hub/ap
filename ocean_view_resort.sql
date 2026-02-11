/* =========================================================
========================================================= */

-- Drop database if it already exists
DROP DATABASE IF EXISTS ocean_view_resort;

-- Create database
CREATE DATABASE ocean_view_resort;
USE ocean_view_resort;

-- =========================================================
-- TABLE: User
-- =========================================================
CREATE TABLE User (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL
);

-- =========================================================
-- TABLE: Receptionist
-- (Inheritance resolved using FK to User)
-- =========================================================
CREATE TABLE Receptionist (
    receptionist_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    FOREIGN KEY (user_id) REFERENCES User(user_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- =========================================================
-- TABLE: Guest
-- =========================================================
CREATE TABLE Guest (
    guest_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    address VARCHAR(255),
    contact_number VARCHAR(15) NOT NULL
);

-- =========================================================
-- TABLE: RoomType
-- =========================================================
CREATE TABLE RoomType (
    room_type_id INT AUTO_INCREMENT PRIMARY KEY,
    type_name ENUM('SINGLE', 'DOUBLE', 'DELUXE', 'SUITE') NOT NULL UNIQUE,
    rate DECIMAL(10,2) NOT NULL CHECK (rate > 0)
);

-- =========================================================
-- TABLE: Reservation
-- =========================================================
CREATE TABLE Reservation (
    reservation_id INT AUTO_INCREMENT PRIMARY KEY,
    check_in_date DATE NOT NULL,
    check_out_date DATE NOT NULL,
    nights INT NOT NULL CHECK (nights > 0),
    total_bill DECIMAL(10,2) NOT NULL,

    guest_id INT NOT NULL,
    receptionist_id INT NOT NULL,
    room_type_id INT NOT NULL,

    CONSTRAINT fk_guest
        FOREIGN KEY (guest_id)
        REFERENCES Guest(guest_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT fk_receptionist
        FOREIGN KEY (receptionist_id)
        REFERENCES Receptionist(receptionist_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT fk_roomtype
        FOREIGN KEY (room_type_id)
        REFERENCES RoomType(room_type_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    CONSTRAINT chk_dates
        CHECK (check_out_date > check_in_date)
);

-- =========================================================
-- SAMPLE DATA INSERTION
-- =========================================================

-- Users
INSERT INTO User (username, password) VALUES
('admin', 'admin123'),
('reception1', 'password123');

-- Receptionists
INSERT INTO Receptionist (user_id) VALUES
(1),
(2);

-- Guests
INSERT INTO Guest (name, address, contact_number) VALUES
('Anuradha Kumara', 'Galle', '0771234567'),
('Nimali Perera', 'Colombo', '0719876543');

-- Room Types
INSERT INTO RoomType (type_name, rate) VALUES
('SINGLE', 5000.00),
('DOUBLE', 8000.00),
('DELUXE', 12000.00),
('SUITE', 18000.00);

-- Reservations
INSERT INTO Reservation (
    check_in_date,
    check_out_date,
    nights,
    total_bill,
    guest_id,
    receptionist_id,
    room_type_id
) VALUES (
    '2025-03-10',
    '2025-03-13',
    3,
    24000.00,
    1,
    1,
    2
);

-- =========================================================
-- USEFUL QUERIES (FOR REPORT DEMONSTRATION)
-- =========================================================

-- View full reservation details
SELECT 
    r.reservation_id,
    g.name AS guest_name,
    rt.type_name AS room_type,
    r.check_in_date,
    r.check_out_date,
    r.nights,
    r.total_bill
FROM Reservation r
JOIN Guest g ON r.guest_id = g.guest_id
JOIN RoomType rt ON r.room_type_id = rt.room_type_id;

-- =========================================================
-- END OF SQL FILE
-- =========================================================
