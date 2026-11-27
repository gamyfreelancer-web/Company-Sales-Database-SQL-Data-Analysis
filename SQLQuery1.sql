Create Database companysales

use companysales 
go
---------------------------
-- create tables 

CREATE TABLE Customers (
    CustomerID INTEGER PRIMARY KEY,
    CustomerName VARCHAR(100),
    City VARCHAR(50)
);

CREATE TABLE Products (
    ProductID INTEGER PRIMARY KEY,
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    Price DECIMAL(10,2)
);

CREATE TABLE Orders (
    OrderID INTEGER PRIMARY KEY,
    CustomerID INTEGER,
    OrderDate DATE,
    FOREIGN KEY (CustomerID)
        REFERENCES Customers(CustomerID)
);

CREATE TABLE OrderDetails (
    OrderDetailID INTEGER PRIMARY KEY,
    OrderID INTEGER,
    ProductID INTEGER,
    Quantity INTEGER,
    FOREIGN KEY (OrderID)
        REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID)
        REFERENCES Products(ProductID)
);
---------------------------------
INSERT INTO Customers VALUES
(1, 'Ahmed', 'Cairo'),
(2, 'Sara', 'Sohag'),
(3, 'Mohamed', 'Giza'),
(4, 'Mona', 'Cairo');

INSERT INTO Products VALUES
(101, 'Laptop', 'Electronics', 25000),
(102, 'Mouse', 'Accessories', 300),
(103, 'Keyboard', 'Accessories', 500),
(104, 'Phone', 'Electronics', 15000);

INSERT INTO Orders VALUES
(1001, 1, '2026-01-05'),
(1002, 2, '2026-01-07'),
(1003, 1, '2026-01-10'),
(1004, 3, '2026-02-01');

INSERT INTO OrderDetails VALUES
(1, 1001, 101, 1),
(2, 1001, 102, 2),
(3, 1002, 103, 3),
(4, 1003, 104, 1),
(5, 1004, 102, 4);

------------------------------
--- data exploration
select *
from Customers;

select count(City) as count_city
from Customers
where City= 'Cairo' ;

select len(CustomerName) as lenth_name
from Customers;

select * 
from Customers
order by (CustomerName);

select * 
from Customers
where City in ('Giza','Sohag')

select * 
from Customers
where CustomerName like 's%'

select * 
from Customers
where CustomerName like '%m%'

select upper(CustomerName)
from Customers;
 
select lower(City)
from Customers;

select 
replace(City,'Giza','Aswan')
from Customers;

update Customers
set City ='Aswan'
where City='Giza';

----------------------------------

select * 
from OrderDetails

select  distinct(Quantity) 
from OrderDetails;

select max(Quantity)
from OrderDetails;

select min(Quantity)
from OrderDetails;

select * 
from OrderDetails
order by (Quantity) desc;
----------------------------------

select * 
from Orders

---------------------------
select *
from Products

select sum(Price)
from Products; 

select avg(Price)
from Products; 

select max(Price)
from Products; 

select min(Price)
from Products; 

select Category,sum(Price)
from Products
group by Category;

select Category,avg(Price)
from Products
group by Category;
-------------------------------

select *
from OrderDetails o 
join Products p
on o.ProductID=p.ProductID

select p.ProductName,o.Quantity,p.Price,
o.Quantity*p.Price
from OrderDetails o
join Products p
on o.ProductID=p.ProductID


select p.Category,sum(o.Quantity*p.Price) as total_revenue
from OrderDetails o
join Products p
on o.ProductID=p.ProductID
group by p.Category

--- data cleaning 
select *
from Customers 
where CustomerName is null 
or CustomerID is null
 
select *
from OrderDetails 
where Quantity is null 

select *
from Products 
where Price is null 

select count(*) as count_null, 
sum( case when Category is null then 1 else 0 end ) as null_Category,
sum(case when Price is null then 1 else 0 end) as null_price
from Products; 

update Customers
set City=trim(City);


--- data transformation

select trim(Category)
from Products

select upper(Category)
from Products

select* ,
SUBSTRING(ProductName,2,5)
from Products

select *,
RIGHT(ProductName,2)
from Products

select *,LEFT(ProductName,3)
from Products

select *, round(Price,1)
from Products


select *, 
YEAR(OrderDate),
MONTH(OrderDate),
DAY(OrderDate),
DATENAME(MONTH,OrderDate)
from Orders
----------------------------------------------
--- data analysis 
---اعرض اسم كل عميل وإجمالي عدد الطلبات الخاصة به.
select CustomerName,COUNT(od.OrderID) as count_orders
from Customers c
join Orders o
on c.CustomerID=o.CustomerID
join OrderDetails od
on o.OrderID=od.OrderID
group by c.CustomerName;

------------------------------
--اعرض اسم كل منتج وإجمالي الإيرادات الناتجة عنه
select p.ProductName,p.ProductID, 
sum(od.Quantity*p.Price) as total_revenue
from OrderDetails od
join Products p
on od.ProductID=p.ProductID
group by p.ProductName ,p.ProductID;

---------------------------------------------
--مطلوب منك تعرض أعلى 3 منتجات من حيث إجمالي الإيرادات.
with revenue as (
select p.ProductName,p.ProductID, 
sum(od.Quantity*p.Price) as total_revenue
from OrderDetails od
join Products p
on od.ProductID=p.ProductID
group by p.ProductName ,p.ProductID)
select top 3  ProductName, total_revenue
from revenue
order by total_revenue desc

----------------------------------------------
--تصنيف العملاء حسب إجمالي مشترياتهم.

select c.CustomerName,coalesce( sum(od.Quantity*p.Price),0) as tota_buy,
case 
when coalesce( sum(od.Quantity*p.Price),0) >14000 then 'high' 
when coalesce( sum(od.Quantity*p.Price),0) > 1000 then 'medim'
else 'low'
end
from Customers c
left join Orders o
on c.CustomerID=o.CustomerID
left join OrderDetails od
on o.OrderID=od.OrderID
left join Products p
on od.ProductID=p.ProductID
group by c.CustomerName 
-------------------------
--finsh--

