CREATE DATABASE Customers_orders_db;
USE Customers_orders_db;

-- Таблица клиентов
CREATE TABLE Customers (
    CustomerID INTEGER PRIMARY KEY AUTOINCREMENT,
    CustomerName TEXT NOT NULL,
    ContactName TEXT NOT NULL,
    Country TEXT NOT NULL);

INSERT INTO Customers (CustomerID, CustomerName, ContactName, Coutry) VALUES
(1, 'ООО "Ромашка"', 'Иван Иванов', 'Россия'),
(2, 'ООО "Лютик"', 'Петр Петров', 'Украина'),
(3, 'ЗАО "Радуга"', 'Алексей Алексеева', 'Беларусь');


-- Таблица заказов
CREATE TABLE Orders (
    OrderID INTEGER PRIMARY KEY AUTOINCREMENT,
    CustomerID INTEGER NOT NULL,
    OrderDate DATE NOT NULL,
    Amount INTEGER,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID));

INSERT INTO Orders (OrderID, CustomerID, CustomerName, OrderDate, Amount) VALUES
(101, 1, '2023-10-01', 1500.00),
(102, 2, '2023-10-05', 2500.00),
(103, 1, '2023-10-10', 3000.00),
(104, 3, '2023-10-12', 1800.00);

--Запрос 1: Внутреннее соединение (INNER JOIN) — получить список заказов с именами клиентов

SELECT Orders.OrderID, Customers.CustomerName, Orders.OrderDate, Orders.Amount
FROM Orders
INNER JOIN Customers ON Orders.CustomerID = Customers.CustomerID;

--Запрос 2: Левое соединение (LEFT JOIN) — все клиенты и их заказы, даже если заказов нет

SELECT Customers.CustomerName, Orders.OrderID, Orders.OrderDate
FROM Customers
LEFT JOIN Orders ON Customers.CustomerID = Orders.CustomerID;

--Запрос 3: Правое соединение (RIGHT JOIN) — все заказы и соответствующие клиенты

SELECT Orders.OrderID, Customers.CustomerName, Orders.Amount
FROM Orders
RIGHT JOIN Customers ON Orders.CustomerID = Customers.CustomerID;

--Запрос 4: Полное внешнее соединение (FULL OUTER JOIN) — все клиенты и заказы, даже если нет соответствия (в некоторых системах, например MySQL, FULL OUTER JOIN не поддерживается, тогда используют UNION)

SELECT Customers.CustomerName, Orders.OrderID, Orders.OrderDate
FROM Customers
LEFT JOIN Orders ON Customers.CustomerID = Orders.CustomerID
UNION
SELECT Customers.CustomerName, Orders.OrderID, Orders.OrderDate
FROM Customers
RIGHT JOIN Orders ON Customers.CustomerID = Orders.CustomerID;

--Запрос 5: Получить список клиентов с количеством заказов

SELECT Customers.CustomerName, COUNT(Orders.OrderID) AS NumberOfOrders
FROM Customers
LEFT JOIN Orders ON Customers.CustomerID = Orders.CustomerID
GROUP BY Customers.CustomerName;

