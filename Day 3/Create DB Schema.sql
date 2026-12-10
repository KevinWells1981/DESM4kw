-- Category
CREATE TABLE Category (
CategoryID INT IDENTITY(1,1) PRIMARY KEY,
Description VARCHAR(100) NOT NULL
);

-- Products
CREATE TABLE Products (
ProductID INT IDENTITY(1,1) PRIMARY KEY,
CategoryID INT NOT NULL,
Description VARCHAR(200) NOT NULL,
Price DECIMAL(10,2) NOT NULL,

CONSTRAINT FK_Products_Category
FOREIGN KEY (CategoryID)
REFERENCES Category(CategoryID)
);

-- Customers
CREATE TABLE Customers (
CustomerID INT IDENTITY(1,1) PRIMARY KEY,
FirstName VARCHAR(50) NOT NULL,
Surname VARCHAR(50) NOT NULL,
DOB DATE NULL
);

-- Address
CREATE TABLE Address (
AddressID INT IDENTITY(1,1) PRIMARY KEY,
Address1 VARCHAR(100) NOT NULL,
Address2 VARCHAR(100) NULL,
Town VARCHAR(50) NOT NULL,
County VARCHAR(50) NULL,
PostCode VARCHAR(10) NOT NULL
);

-- Customer Address History
CREATE TABLE CustomerAddress (
CustomerID INT NOT NULL,
AddressID INT NOT NULL,
DateFrom DATE NOT NULL,
DateTo DATE NULL,

CONSTRAINT PK_CustomerAddress
PRIMARY KEY (CustomerID, AddressID, DateFrom),

CONSTRAINT FK_CustomerAddress_Customer
FOREIGN KEY (CustomerID)
REFERENCES Customers(CustomerID),

CONSTRAINT FK_CustomerAddress_Address
FOREIGN KEY (AddressID)
REFERENCES Address(AddressID)
);

-- Orders
CREATE TABLE Orders (
OrderID INT IDENTITY(1,1) PRIMARY KEY,
OrderDate DATE NOT NULL,
CustomerID INT NOT NULL,

CONSTRAINT FK_Orders_Customers
FOREIGN KEY (CustomerID)
REFERENCES Customers(CustomerID)
);

-- Order Products
CREATE TABLE OrderProducts (
OrderID INT NOT NULL,
ProductID INT NOT NULL,
Quantity INT NOT NULL,
UnitPrice DECIMAL (10,2) NOT NULL,

CONSTRAINT PK_OrderProducts
PRIMARY KEY (OrderID, ProductID),

CONSTRAINT FK_OrderProducts_Order
FOREIGN KEY (OrderID)
REFERENCES Orders(OrderID),

CONSTRAINT FK_OrderProducts_Product
FOREIGN KEY (ProductID)
REFERENCES Products(ProductID)
);