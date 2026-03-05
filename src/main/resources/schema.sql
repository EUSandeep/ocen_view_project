CREATE DATABASE IF NOT EXISTS oceanview;
USE oceanview;

CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL, -- In production, use hashing!
    role VARCHAR(20) DEFAULT 'STAFF'
);

CREATE TABLE IF NOT EXISTS rooms (
    room_number VARCHAR(10) PRIMARY KEY,
    type VARCHAR(50) NOT NULL,
    price_per_night DECIMAL(10, 2) NOT NULL,
    status VARCHAR(20) DEFAULT 'Available'
);

CREATE TABLE IF NOT EXISTS reservations (
    reservation_id INT AUTO_INCREMENT PRIMARY KEY,
    room_number VARCHAR(10),
    guest_name VARCHAR(100) NOT NULL,
    address TEXT,
    contact_number VARCHAR(15),
    check_in DATE NOT NULL,
    check_out DATE NOT NULL,
    total_cost DECIMAL(10, 2),
    status VARCHAR(20) DEFAULT 'Booked',
    FOREIGN KEY (room_number) REFERENCES rooms(room_number)
);

-- Insert default user (admin/admin123)
INSERT INTO users (username, password, role) VALUES ('admin', 'admin123', 'ADMIN') ON DUPLICATE KEY UPDATE id=id;

-- Insert some dummy rooms
INSERT INTO rooms (room_number, type, price_per_night) VALUES 
('101', 'Single', 50.00),
('102', 'Single', 50.00),
('201', 'Double', 80.00),
('202', 'Double', 80.00),
('301', 'Suite', 150.00);
