CREATE DATABASE shop_management;

CREATE TABLE Clients(
    ClientID INT PRIMARY KEY,
    ClientName VARCHAR(50),
    ClientEmail VARCHAR(100),
    City VARCHAR(50)
);

INSERT INTO Clients VALUES
(1,'Simran','simran@gmail.com','Ahmedabad'),
(2,'Maahi','maahi@gmail.com','Surat'),
(3,'Manan','manan@gmail.com','Vadodara'),
(4,'Isha','isha@gmail.com','Rajkot'),
(5,'Dhvni','dhvni@gmail.com','Bhavnagar');

SELECT * FROM Clients;

UPDATE Clients
SET City='Gandhinagar'
WHERE ClientID=3;

SELECT * FROM Clients
WHERE ClientName='Simran';

CREATE TABLE Purchases(
    PurchaseID INT PRIMARY KEY,
    ClientID INT,
    PurchaseDate DATE,
    BillAmount DECIMAL(10,2),
    FOREIGN KEY(ClientID) REFERENCES Clients(ClientID)
);

INSERT INTO Purchases VALUES
(101,1,'2026-07-01',1500),
(102,2,'2026-07-05',2500),
(103,3,'2026-07-10',1800),
(104,4,'2026-07-15',3200),
(105,5,'2026-07-20',1200);

SELECT * FROM Purchases;

SELECT * FROM Purchases
WHERE ClientID=1;

UPDATE Purchases
SET BillAmount=2000
WHERE PurchaseID=103;

SELECT *
FROM Purchases
WHERE PurchaseDate >= CURRENT_DATE - INTERVAL '30 days';

SELECT
MAX(BillAmount) AS HighestAmount,
MIN(BillAmount) AS LowestAmount,
AVG(BillAmount) AS AverageAmount
FROM Purchases;

CREATE TABLE Items(
    ItemID INT PRIMARY KEY,
    ItemName VARCHAR(50),
    Price DECIMAL(10,2),
    QuantityAvailable INT
);

INSERT INTO Items VALUES
(201,'Laptop',55000,10),
(202,'Mouse',800,50),
(203,'Keyboard',1200,30),
(204,'Headphones',1800,20),
(205,'Monitor',15000,0);

SELECT * FROM Items;

SELECT *
FROM Items
ORDER BY Price DESC;

UPDATE Items
SET Price=900
WHERE ItemID=202;

SELECT *
FROM Items
WHERE Price BETWEEN 500 AND 2000;

SELECT
MAX(Price) AS HighestPrice,
MIN(Price) AS LowestPrice
FROM Items;

CREATE TABLE PurchaseDetails(
    DetailID INT PRIMARY KEY,
    PurchaseID INT,
    ItemID INT,
    Quantity INT,
    TotalPrice DECIMAL(10,2),
    FOREIGN KEY(PurchaseID) REFERENCES Purchases(PurchaseID),
    FOREIGN KEY(ItemID) REFERENCES Items(ItemID)
);

INSERT INTO PurchaseDetails VALUES
(1,101,201,1,55000),
(2,102,202,2,1600),
(3,103,203,3,3600),
(4,104,204,2,3600),
(5,105,205,1,15000);

SELECT * FROM PurchaseDetails;

SELECT *
FROM PurchaseDetails
WHERE PurchaseID=103;

SELECT SUM(TotalPrice) AS TotalRevenue
FROM PurchaseDetails;

SELECT
ItemID,
SUM(Quantity) AS TotalOrdered
FROM PurchaseDetails
GROUP BY ItemID
ORDER BY TotalOrdered DESC
LIMIT 3;

SELECT
ItemID,
COUNT(*) AS TimesSold
FROM PurchaseDetails
GROUP BY ItemID;

DELETE FROM PurchaseDetails
WHERE DetailID=5;

DELETE FROM Purchases
WHERE PurchaseID=105;

DELETE FROM Items
WHERE QuantityAvailable=0;

DELETE FROM Clients
WHERE ClientID=5;