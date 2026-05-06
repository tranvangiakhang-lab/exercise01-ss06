CREATE DATABASE SalesDB;
USE SalesDB;

CREATE TABLE Bookings (
    id INT AUTO_INCREMENT PRIMARY KEY,
    city VARCHAR(100),
    status VARCHAR(20),
    total_price DECIMAL(15,2)
);

INSERT INTO Bookings (city, status, total_price) VALUES
('Đà Nẵng', 'COMPLETED', 5000000000),
('Nha Trang', 'COMPLETED', 3000000000),
('Hà Nội', 'CANCELLED', 2000000000),
('Hồ Chí Minh', 'COMPLETED', 0),
('Đà Nẵng', 'COMPLETED', 2000000000),
('Nha Trang', 'PENDING', 1000000000);

SELECT city, SUM(total_price) AS revenue
FROM Bookings
WHERE status = 'COMPLETED'
GROUP BY city
HAVING SUM(total_price) > 0;