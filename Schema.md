Customer
Products
Orders

Order_Items
Customer Addresses
Categories
---------------------------------------------------------------------------
Customer (PK)
CustomerID
FirstName
LastName
Email
Phone
---------------------------------------------------------------------------
Customer_Addresses
AddressID (PK)
CustomerID (FK)
DeliveryAddressID
OrderDate
OrderStatus
---------------------------------------------------------------------------
Product 
ProductID (PK)
CategoryID (FK)
ProductName
Description
Price
---------------------------------------------------------------------------
Categoryies 
CategoryID (PK)
CategoryName
Description
---------------------------------------------------------------------------
Orders
OrderID (PK)
CustomerID (FK)
DeliveryAddressID (FK)
OrderDate
OrderStatus
---------------------------------------------------------------------------
Order_Item 
OrderID (PK/FK)
ProductID (PK/FK)
Quantity
UnitPrice
---------------------------------------------------------------------------



