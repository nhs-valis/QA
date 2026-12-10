// Online Shopping Website
// Normalised Database Design - 2NF

Table Customers {
  CustomerID int [pk]
  FirstName varchar(50)
  LastName varchar(50)
  Email varchar(255)
  Phone varchar(20)
}

Table Addresses {
  AddressID int [pk]
  AddressLine1 varchar(100)
  AddressLine2 varchar(100)
  City varchar(100)
  Postcode varchar(10)
  Country varchar(100)
}

Table Customer_Addresses {
  CustomerID int [pk, ref: > Customers.CustomerID]
  AddressID int [pk, ref: > Addresses.AddressID]
  AddressType varchar(20)
}

Table Categories {
  CategoryID int [pk]
  CategoryName varchar(100)
  Description varchar(500)
}

Table Products {
  ProductID int [pk]
  ProductName varchar(150)
  Description varchar(1000)
  Price decimal(10,2)
  StockQuantity int
  CategoryID int [ref: > Categories.CategoryID]
  CategoryName varchar(100)
}

Table Orders {
  OrderID int [pk]
  CustomerID int [ref: > Customers.CustomerID]
  OrderDate datetime
  OrderStatus varchar(30)
}

Table Order_Items {
  OrderID int [pk, ref: > Orders.OrderID]
  ProductID int [pk, ref: > Products.ProductID]
  Quantity int
  UnitPrice decimal(10,2)
}