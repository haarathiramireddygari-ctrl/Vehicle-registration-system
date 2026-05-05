CREATE DATABASE vehicle_db;
USE vehicle_db;
CREATE TABLE owners (
    owner_id INT AUTO_INCREMENT PRIMARY KEY,
    owner_name VARCHAR(100),
    phone VARCHAR(15)
);
CREATE TABLE vehicle_type (
    type_id INT AUTO_INCREMENT PRIMARY KEY,
    type_name VARCHAR(50)
);
CREATE TABLE city (
    city_id INT AUTO_INCREMENT PRIMARY KEY,
    city_name VARCHAR(100)
);
CREATE TABLE vehicles (
    vehicle_no VARCHAR(20) PRIMARY KEY,
    type_id INT,
    FOREIGN KEY (type_id) REFERENCES vehicle_type(type_id)
);
CREATE TABLE registration (
    reg_id INT AUTO_INCREMENT PRIMARY KEY,
    vehicle_no VARCHAR(20),
    owner_id INT,
    city_id INT,
    reg_date DATE,
    FOREIGN KEY (vehicle_no) REFERENCES vehicles(vehicle_no),
    FOREIGN KEY (owner_id) REFERENCES owners(owner_id),
    FOREIGN KEY (city_id) REFERENCES city(city_id)
);
INSERT INTO owners (owner_name, phone) VALUES
('Ravi Kumar', '9876543210'),
('Sita Devi', '9876543211'),
('Arjun Reddy', '9876543212'),
('Meena Sharma', '9876543213'),
('John Peter', '9876543214'),
('Anita Rao', '9876543215'),
('Kiran Das', '9876543216'),
('Rahul Verma', '9876543217'),
('Sneha Iyer', '9876543218'),
('David Kumar', '9876543219');
select*from vehicles;

INSERT INTO vehicle_type (type_name) VALUES
('Car'),
('Bike'),
('Truck'),
('Bus'),
('SUV');
select*from vehicle_type;
INSERT INTO city (city_name) VALUES
('Bangalore'),
('Mysore'),
('Chennai'),
('Hyderabad'),
('Mumbai');
select*from city;
INSERT INTO vehicles VALUES
('KA01AB1234', 1),
('KA02CD5678', 2),
('KA03EF9012', 3),
('KA04GH3456', 1),
('KA05IJ7890', 2),
('KA06KL1122', 5),
('KA07MN3344', 4),
('KA08OP5566', 1),
('KA09QR7788', 2),
('KA10ST9900', 3);
select*from vehicles;