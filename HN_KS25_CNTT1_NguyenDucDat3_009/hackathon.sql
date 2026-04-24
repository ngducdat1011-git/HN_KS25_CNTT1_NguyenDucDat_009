CREATE DATABASE quan_ly_chuyen_bay;
USE quan_ly_chuyen_bay;

CREATE TABLE Passengers(
	passenger_id VARCHAR(5) PRIMARY KEY NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(15) NOT NULL UNIQUE
);

CREATE TABLE Airlines (
	airline_id VARCHAR(5) PRIMARY KEY NOT NULL,
    airline_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Flights(
	flight_id VARCHAR(5) PRIMARY KEY NOT NULL,
    route_name VARCHAR(100) NOT NULL,
    airline_id VARCHAR(5) NOT NULL,
    ticket_price DECIMAL(10,2) NOT NULL,
	available_seats INT NOT NULL,
    FOREIGN KEY (airline_id) REFERENCES Airlines(airline_id)
);

CREATE TABLE Bookings(
	booking_id INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    passenger_id VARCHAR(5) NOT NULL,
	flight_id VARCHAR(5) NOT NULL,
    status VARCHAR(20) NOT NULL,
	booking_date DATE NOT NULL,
    FOREIGN KEY (passenger_id) REFERENCES Passengers(passenger_id),
    FOREIGN KEY (flight_id) REFERENCES Flights(flight_id)
);

INSERT INTO Passengers
VALUES
	('P01', 'Trần Văn Bình', 'binh.tv@gamil.com', 0981111111),
    ('P02', 'Lê Thị Hoa', 'hoa.lt@gmail.com', 0982222222),
    ('P03', 'Nguyễn Trọng Tuấn', 'tuan.nt@gmail.com', 0983333333),
    ('P04', 'Hoàng Minh Châu', 'chau.hm@gmail.com', 0984444444),
    ('P05', 'Đinh Kiều Oanh', 'oanh.dk@gmail.com', 0985555555);
    
INSERT INTO Airlines
VALUES
	('A01', 'Vietnam Airlines'),
    ('A02', 'VietJet Air'),
    ('A03', 'Bamboo Airways'),
    ('A04', 'Pacific Airlines');

INSERT INTO Flights
VALUES
	('F01', 'HN-HCM', 'A01', 2500000, 50),
    ('F02', 'HN-DN', 'A01', 1500000, 30),
    ('F03', 'HCM-DN', 'A02', 1200000, 40),
    ('F04', 'HN-PQ', 'A03', 3000000, 20),
    ('F05', 'HCM-DL', 'A04', 1000000, 15);
    
INSERT INTO Bookings
VALUES	
	(1, 'P01', 'F01', 'Booked', '2025-10-01'),
    (2, 'P02', 'F03', 'Boarded', '2025-10-02'),
    (3, 'P01', 'F02', 'Boarded', '2025-10-03'),
    (4, 'P04', 'F05', 'Cancelled', '2025-10-04'),
    (5, 'P05', 'F01', 'Booked', '2025-10-05');
    
-- Chuyến bay 'HN-PQ' vừa được tăng cường tàu bay lớn hơn, hãy tăng available_seats thêm 10 ghế và tăng ticket_price lên 5%.
UPDATE Flights
SET available_seats = available_seats + 10 
WHERE route_name = 'HN-PQ';
UPDATE Flights 
SET ticket_price = ticket_price * ((100 + 5) / 100)
WHERE route_name = 'HN-PQ';
-- Cập nhật số điện thoại của hành khách có passenger_id = 'P03' thành '0999999999'.
UPDATE Passengers
SET phone = 0999999999
WHERE  passenger_id = 'P03';
-- Xóa tất cả các bản ghi đặt vé trong bảng Bookings có trạng thái là 'Cancelled' và được đặt trước ngày '2025-10-03'.
DELETE FROM Bookings
WHERE status = 'Cancelled' AND booking_date < '2025-10-03';

-- TRUY VẤN CƠ BẢN
-- Liệt kê các chuyến bay gồm flight_id, route_name, ticket_price có giá vé từ 1,200,000 đến 2,500,000 và đang có available_seats > 0. 
SELECT flight_id, route_name, ticket_price FROM Flights
WHERE ticket_price BETWEEN 1200000 AND 2500000 AND available_seats > 0; 

-- Lấy thông tin full_name, email của những hành khách có họ là 'Trần'.
SELECT full_name, email FROM Passengers
WHERE full_name LIKE '%Trần%';

-- Hiển thị danh sách các vé đã đặt gồm booking_id, passenger_id, booking_date. Sắp xếp theo booking_date giảm dần.
SELECT booking_id, passenger_id, booking_date FROM Bookings
ORDER BY booking_date DESC;

-- Lấy ra 3 chuyến bay có giá vé (ticket_price) đắt nhất trong hệ thống.
SELECT * FROM Flights
ORDER BY ticket_price DESC
LIMIT 3;
-- Hiển thị danh sách route_name, available_seats từ bảng Flights, bỏ qua 2 chuyến bay đầu tiên và lấy 2 chuyến bay tiếp theo (Phân trang).
SELECT route_name, available_seats FROM Flights
ORDER BY flight_id 
LIMIT 2 OFFSET 2;

-- TRUY VẤN DỮ LIỆU NÂNG CAO
-- Lấy thông tin chi tiết các chuyến bay (flight_id, route_name, ticket_price) có giá vé nhỏ hơn giá vé trung bình của tất cả các chuyến bay.
SELECT flight_id, route_name, ticket_price FROM Flights
WHERE ticket_price < (
	SELECT AVG(ticket_price) 
    FROM Flights
);

