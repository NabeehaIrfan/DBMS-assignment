
ASSIGNMENT02

Creating tables and inserting data: 

CREATE TABLE Customers (
  CustomerID INT PRIMARY KEY,
  CustomerName VARCHAR(100),
  City VARCHAR(50),
  State VARCHAR(50),
  JoinDate DATE
);

INSERT INTO Customers (CustomerID, CustomerName, City, State, JoinDate) VALUES
(1,'Ali Khan','Karachi','Sindh','2022-03-10'),
(2,'Fatima Noor','Lahore','Punjab','2021-07-18'),
(3,'Usman Ahmed','Islamabad','ICT','2020-11-05'),
(4,'Sara Iqbal','Karachi','Sindh','2023-01-22'),
(5,'Hamza Raza','Peshawar','KPK','2022-09-30'),
(6,'Ayesha Malik','Lahore','Punjab','2021-12-01'),
(7,'Bilal Sheikh','Karachi','Sindh','2020-05-14'),
(8,'Zainab Qureshi','Hyderabad','Sindh','2019-10-10'),
(9,'Omar Farooq','Quetta','Balochistan','2023-02-05'),
(10,'Noor Khan','Sialkot','Punjab','2020-08-25'),
(11,'Hina Bashir','Faisalabad','Punjab','2021-03-12'),
(12,'Danish Ali','Multan','Punjab','2022-06-06'),
(13,'Mariam Aziz','Karachi','Sindh','2023-04-01'),
(14,'Rehan Tariq','Lahore','Punjab','2019-09-09'),
(15,'Sadia Nisar','Islamabad','ICT','2020-02-20');


CREATE TABLE Salespersons (
  SalespersonID INT PRIMARY KEY,
  Name VARCHAR(100),
  Department VARCHAR(50),
  HireDate DATE
);

INSERT INTO Salespersons (SalespersonID, Name, Department, HireDate) VALUES
(1,'Ayesha','Sales','2019-03-01'),
(2,'Bilal','Sales','2020-06-15'),
(3,'Sana','Sales','2021-09-20');


CREATE TABLE Cars (
  CarID INT PRIMARY KEY,
  Model VARCHAR(100),
  Brand VARCHAR(50),
  Year INT,
  Price NUMERIC(10,2),
  Color VARCHAR(20),
  InventoryCount INT
);

INSERT INTO Cars (CarID, Model, Brand, Year, Price, Color, InventoryCount) VALUES
(1,'ModelA1','BrandA',2020,30000,'Red',10),
(2,'ModelA2','BrandA',2019,25000,'Blue',5),
(3,'ModelA3','BrandA',2021,32000,'Black',7),
(4,'ModelA4','BrandA',2018,28000,'White',3),
(5,'ModelA5','BrandA',2022,40000,'Red',2),
(6,'ModelA6','BrandA',2023,45000,'Blue',1),
(7,'ModelB1','BrandB',2024,60000,'Black',4),
(8,'ModelB2','BrandB',2021,55000,'White',2),
(9,'ModelC1','BrandC',2025,120000,'Silver',1),
(10,'ModelD1','BrandD',2017,20000,'Red',6),
(11,'ModelE1','BrandE',2015,15000,'Blue',8),
(12,'ModelF1','BrandF',2010,9000,'Green',12);

CREATE TABLE Sales (
  SaleID INT PRIMARY KEY,
  CustomerID INT REFERENCES Customers(CustomerID),
  CarID INT REFERENCES Cars(CarID),
  SaleDate DATE,
  SalePrice NUMERIC(12,2),
  SalespersonID INT REFERENCES Salespersons(SalespersonID)
);

INSERT INTO Sales (SaleID, CustomerID, CarID, SaleDate, SalePrice, SalespersonID) VALUES
(1,1,1,'2025-06-01',30000,2),
(2,2,1,'2025-06-02',30000,2),
(3,3,1,'2025-06-03',30000,2),
(4,4,1,'2025-06-04',30000,2),
(5,5,1,'2025-06-05',30000,2),
(6,6,1,'2025-06-06',30000,2),
(7,7,1,'2025-06-07',30000,2),
(8,8,1,'2025-06-08',30000,2),
(9,9,1,'2025-06-09',30000,2),
(10,10,1,'2025-06-10',30000,2),
(11,11,1,'2025-06-11',30000,2),
(12,12,1,'2025-06-12',30000,2),
(13,13,2,'2025-06-13',25000,2),
(14,14,3,'2025-06-14',32000,2),
(15,15,4,'2025-06-15',28000,2),
(16,1,5,'2025-06-16',40000,2),
(17,2,6,'2025-06-17',45000,2),
(18,3,7,'2025-06-18',60000,2),
(19,4,8,'2025-06-19',55000,2),
(20,5,10,'2025-06-20',20000,2),
(21,6,11,'2025-06-21',15000,2),
(22,7,9,'2025-07-30',125000,1),  
(23,8,7,'2025-07-05',60000,1),
(24,9,8,'2025-07-06',65000,1),
(25,10,2,'2024-01-05',25000,2), 
(26,11,3,'2025-07-01',32000,3);

CREATE TABLE ServiceRecords (
  RecordID INT PRIMARY KEY,
  CarID INT REFERENCES Cars(CarID),
  ServiceDate DATE,
  ServiceType VARCHAR(50),
  Cost NUMERIC(10,2),
  TechnicianID INT
)

INSERT INTO ServiceRecords (RecordID, CarID, ServiceDate, ServiceType, Cost, TechnicianID) VALUES
(1,1,'2025-06-15','Engine',700,101),
(2,2,'2025-05-10','Engine',800,102),
(3,3,'2025-03-20','Oil',100,103),
(4,4,'2025-04-10','Tire',150,104),
(5,5,'2025-06-20','Engine',600,105),
(6,6,'2025-01-10','Battery',200,106);


PART 1: Basic Aggregate Functions


--1.Total number of customers:

SELECT COUNT(*) AS TotalCustomers FROM Customers;

--2. Average sale price of all car sales:

SELECT ROUND(AVG(SalePrice)::numeric,2) AS AvgSalePrice FROM Sales;

--3. Most expensive car ever sold (sale details + car model):

SELECT s.SaleID, c.CarID, c.Model, c.Brand, s.SalePrice, s.SaleDate
FROM Sales s
JOIN Cars c ON s.CarID = c.CarID
ORDER BY s.SalePrice DESC
LIMIT 1;

--4. Total inventory count of all cars in showroom:

SELECT SUM(InventoryCount) AS TotalInventory FROM Cars;

--5. Earliest and most recent sale dates:

SELECT MIN(SaleDate) AS EarliestSale, MAX(SaleDate) AS MostRecentSale FROM Sales;


PART 2: GROUP BY Exercises:


--1. Group cars by brand and count how many models each brand has:

SELECT Brand, COUNT(*) AS ModelCount
FROM Cars
GROUP BY Brand
ORDER BY ModelCount DESC;

--2. Total sales amount for each salesperson:

SELECT sp.SalespersonID, sp.Name, SUM(s.SalePrice) AS TotalSales
FROM Sales s
JOIN Salespersons sp ON s.SalespersonID = sp.SalespersonID
GROUP BY sp.SalespersonID, sp.Name
ORDER BY TotalSales DESC;

--3. Average sale price for each car model:

SELECT c.Model, ROUND(AVG(s.SalePrice)::numeric,2) AS AvgSalePrice
FROM Sales s
JOIN Cars c ON s.CarID = c.CarID
GROUP BY c.Model
ORDER BY AvgSalePrice DESC;

--4. For each service type, find the average service cost:

SELECT ServiceType, ROUND(AVG(Cost)::numeric,2) AS AvgCost
FROM ServiceRecords
GROUP BY ServiceType
ORDER BY AvgCost DESC;

--5. Count of cars by brand and color combination:

SELECT Brand, Color, COUNT(*) AS CountByBrandColor
FROM Cars
GROUP BY Brand, Color
ORDER BY Brand, Color;


PART 3: HAVING Clause Exercises:


--1. Identify brands that offer more than five different car models:

SELECT Brand, COUNT(*) AS Models
FROM Cars
GROUP BY Brand
HAVING COUNT(*) > 5;

--2. List car models that have been sold more than 10 times:

SELECT c.Model, COUNT(*) AS TimesSold
FROM Sales s
JOIN Cars c ON s.CarID = c.CarID
GROUP BY c.Model
HAVING COUNT(*) > 10;

--3. Find salespersons whose average sale price is greater than 50,000:

SELECT sp.SalespersonID, sp.Name, ROUND(AVG(s.SalePrice)::numeric,2) AS AvgSalePrice
FROM Sales s
JOIN Salespersons sp ON s.SalespersonID = sp.SalespersonID
GROUP BY sp.SalespersonID, sp.Name
HAVING AVG(s.SalePrice) > 50000;

--4. Identify months that had more than 20 sales (YYYY-MM):

SELECT TO_CHAR(SaleDate, 'YYYY-MM') AS YearMonth, COUNT(*) AS SalesCount
FROM Sales
GROUP BY YearMonth
HAVING COUNT(*) > 20;

--5. Find service types where the average cost is greater than 500:

SELECT ServiceType, ROUND(AVG(Cost)::numeric,2) AS AvgCost
FROM ServiceRecords
GROUP BY ServiceType
HAVING AVG(Cost) > 500;