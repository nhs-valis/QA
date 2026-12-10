CREATE TABLE [Customers] (
  [CustomerID] int PRIMARY KEY,
  [FirstName] varchar(50),
  [LastName] varchar(50),
  [Email] varchar(255),
  [Phone] varchar(20)
)
GO

CREATE TABLE [Addresses] (
  [AddressID] int PRIMARY KEY,
  [AddressLine1] varchar(100),
  [AddressLine2] varchar(100),
  [City] varchar(100),
  [Postcode] varchar(10),
  [Country] varchar(100)
)
GO

CREATE TABLE [Customer_Addresses] (
  [CustomerID] int,
  [AddressID] int,
  [AddressType] varchar(20),
  PRIMARY KEY ([CustomerID], [AddressID])
)
GO

CREATE TABLE [Categories] (
  [CategoryID] int PRIMARY KEY,
  [CategoryName] varchar(100),
  [Description] varchar(500)
)
GO

CREATE TABLE [Products] (
  [ProductID] int PRIMARY KEY,
  [ProductName] varchar(150),
  [Description] varchar(1000),
  [Price] decimal(10,2),
  [StockQuantity] int,
  [CategoryID] int,
  [CategoryName] varchar(100)
)
GO

CREATE TABLE [Orders] (
  [OrderID] int PRIMARY KEY,
  [CustomerID] int,
  [OrderDate] datetime,
  [OrderStatus] varchar(30)
)
GO

CREATE TABLE [Order_Items] (
  [OrderID] int,
  [ProductID] int,
  [Quantity] int,
  [UnitPrice] decimal(10,2),
  PRIMARY KEY ([OrderID], [ProductID])
)
GO

ALTER TABLE [Customer_Addresses] ADD FOREIGN KEY ([CustomerID]) REFERENCES [Customers] ([CustomerID])
GO

ALTER TABLE [Customer_Addresses] ADD FOREIGN KEY ([AddressID]) REFERENCES [Addresses] ([AddressID])
GO

ALTER TABLE [Products] ADD FOREIGN KEY ([CategoryID]) REFERENCES [Categories] ([CategoryID])
GO

ALTER TABLE [Orders] ADD FOREIGN KEY ([CustomerID]) REFERENCES [Customers] ([CustomerID])
GO

ALTER TABLE [Order_Items] ADD FOREIGN KEY ([OrderID]) REFERENCES [Orders] ([OrderID])
GO

ALTER TABLE [Order_Items] ADD FOREIGN KEY ([ProductID]) REFERENCES [Products] ([ProductID])
GO
