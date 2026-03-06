CREATE TABLE Users (
ID INT IDENTITY(1,1) PRIMARY KEY,
FirstName NVARCHAR(100) NOT NULL,
LastName NVARCHAR(100) NOT NULL,
Email NVARCHAR(150) UNIQUE NOT NULL,
PhoneNumber VARCHAR(10) UNIQUE,
CreatedAt DATETIME DEFAULT GETDATE()
); 


select * from Users   


INSERT INTO Users (FirstName, LastName, Email, PhoneNumber)
VALUES
('Sarthak','Solanki','sarthak.solanki@gmail.com','9876500001'),
('Ankit','Sahu','ankit.sahu@gmail.com','9876500002'),
('Rishikesh','Moon','rishikesh.moon@gmail.com','9876500003'),
('Aryan','Bangre','aryan.bangre@gmail.com','9876500004'),
('Pratyush','Sen','pratyush.sen@gmail.com','9876500005'),
('Yash','Parate','yash.parate@gmail.com','9876500006'),
('Anuj','Verma','anuj.verma@gmail.com','9876500007'),
('Satyam','Verma','satyam.verma@gmail.com','9876500008'),   
('Tejashvi','Solanki','tejashvi.solanki@gmail.com','9876500009'),
('Chirayu','Singh','chirayu.singh@gmail.com','9876500010');   





----------------------------------------------------------------second table--------------------------------------------------------------------

CREATE TABLE Categories (
CategoryId INT IDENTITY(1,1) PRIMARY KEY,
CategoryName NVARCHAR(100) NOT NULL
);

select * from Categories

INSERT INTO Categories (CategoryName)
VALUES
('Electronics'),-- 1
('Books'),-- 2
('Clothing'),-- 3
('Sports'),-- 4
('Home Appliances');-- 5


-----------------------------------------------------------third table--------------------------------------------------------------------

CREATE TABLE Products (
ProductId INT IDENTITY(1,1) PRIMARY KEY,
Name NVARCHAR(150) NOT NULL,
Description NVARCHAR(300),
Price DECIMAL(10,2) NOT NULL CHECK (Price >= 0),
Stock INT NOT NULL CHECK (Stock >= 0),
CategoryId INT NOT NULL,

CONSTRAINT FK_Products_Categories FOREIGN KEY (CategoryId) REFERENCES Categories(CategoryId)
);


select * from Products 


INSERT INTO Products (Name, Description, Price, Stock, CategoryId)
VALUES
('Samsung Galaxy M34','5G Smartphone with AMOLED display',18999,20,1),
('Dell Inspiron Laptop','15 inch laptop with Intel i5 processor',65000,10,1),
('Sony Headphones','Noise cancelling wireless headphones',7999,25,1), -------------------------- Electronics (CategoryId = 1)
('C# Programming Guide','Beginner to advanced C# concepts',599,50,2),
('ASP.NET Core Web API','Complete guide to building APIs',799,40,2),---------------------------- Books (CategoryId = 2)
('Men Cotton T-Shirt','Comfortable casual wear',499,60,3),
('Women Denim Jacket','Stylish blue denim jacket',1999,15,3),------------------------------------ Clothing (CategoryId = 3)
('Running Shoes','Lightweight sports shoes',2999,30,4),
('Cricket Bat','English willow cricket bat',4999,12,4),-------------------------------------------Sports (CategoryId = 4)
('Microwave Oven','20L convection microwave oven',8500,8,5),
('Electric Kettle','1.5L stainless steel kettle',1200,20,5);-------------------------------------- Home Appliances (CategoryId = 5)



--------------------------------------------------------------fourth table --------------------------------------------------------------------------------



CREATE TABLE Orders (
OrderId INT IDENTITY(1,1) PRIMARY KEY,
UserId INT NOT NULL,
OrderDate DATETIME DEFAULT GETDATE(),

CONSTRAINT FK_Orders_Users FOREIGN KEY (UserId) REFERENCES Users(ID)
); 

select * from Orders 



INSERT INTO Orders (UserId)
VALUES
(1),
(3),
(5),
(2),
(7),
(4),
(6),
(8),
(9);



-----------------------------------------------------------------------fifth table -------------------------------------------------------------------------------------


CREATE TABLE OrderItems (
OrderItemId INT IDENTITY(1,1) PRIMARY KEY,
OrderId INT NOT NULL,
ProductId INT NOT NULL,
Quantity INT NOT NULL CHECK (Quantity > 0),

CONSTRAINT FK_OrderItems_Orders
FOREIGN KEY (OrderId)
REFERENCES Orders(OrderId),

CONSTRAINT FK_OrderItems_Products
FOREIGN KEY (ProductId)
REFERENCES Products(ProductId)
);   
 


select  * from OrderItems 




INSERT INTO OrderItems (OrderId, ProductId, Quantity)
VALUES
(1,1,1),
(1,4,2),---------------------------------------Order 1
(2,2,1),
(2,3,1),---------------------------------------Order 2
(3,8,1),
(3,5,1),-------------------------------------- Order 3
(4,6,2),-------------------------------------- Order 4
(5,9,1),-------------------------------------- Order 5
(6,7,1),
(6,10,1),-------------------------------------- Order 6
(7,11,1),-------------------------------------- Order 7
(8,3,2),
(8,2,1),--------------------------------------- Order 8
(9,8,1),
(9,2,1),
(9,2,1);---------------------------------------- Order 9  







-------------------------------------------------------------- for joins  for filter data  and enq.------------------------------------------------------------------------ 




SELECT 
o.OrderId,------------- from ordertable 
u.FirstName,-----------from usertable 
p.Name,-----------------from product table
oi.Quantity ---------------from orderitem table 
FROM Orders o
JOIN Users u ON o.UserId = u.ID
JOIN OrderItems oi ON o.OrderId = oi.OrderId
JOIN Products p ON oi.ProductId = p.ProductId;



