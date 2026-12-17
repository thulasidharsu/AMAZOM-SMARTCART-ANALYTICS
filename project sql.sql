create database amazon;
use amazon;
select*from amazon.customers;
select*from amazon.order_details;
select*from amazon.orders;
select*from amazon.products;
select*from amazon.reviews;
select*from amazon.suppliers;

-- task 3
-- retrive all customers from specific city 
select distinct city from amazon.customers;
select * from amazon.customers
where city="meganfort";
-- fetch all products under fruits category
select * from amazon.products
where category="Fruits";

-- task 4
select * from amazon.customers
where age>18;
alter table amazon.customers
modify age int not null check (age>18);
alter table amazon.customers
add constraint unique_name unique(name);

-- task 5
INSERT INTO amazon.products
(ProductID, ProductName, Category, Priceperunit, StockQuantity, SupplierID) values
(1001,'Organic Mango','Fruits',120,200,1),
(1002,'Brown Bread','Bakery',45,150,2),
(1003,'Cheddar Cheese','Dairy',220,75,3);

-- task 6
select * from amazon.products
where productId ="08928fcf-493c-4a7f-abca-615245a308e3";

update amazon.products
set StockQuantity = 500
where ProductID ="08928fcf-493c-4a7f-abca-615245a308e3";

-- task 7
select * from amazon.suppliers
where city ="South Tyler";

delete from amazon.suppliers
where SupplierID="084ee804-5238-48be-b2f8-0fc7c6c2b367";

-- task 8
Alter table amazon.reviews
add constraint chk_rating
check (Rating between 1 AND 5);

Alter table amazon.Customers
Modify PrimeMember varchar(10) default 'No';

-- task 9.1
select * from amazon.orders
where OrderDate > '2024-01-01';

-- task 9.2
select productid,avg(rating) from amazon.reviews
group by productid
having avg(rating)>4;

-- task 9.3
select productid,sum(quantity) from amazon.order_details
group by ProductID
order by sum(quantity);

-- task 10.1
select * from amazon.orders;
select customerid,sum(orderamount)
from amazon.orders
group by  customerid;

-- task 10.2
select customerid,sum(orderamount),rank()
over(order by sum(orderamount)desc)
from amazon.orders
group by CustomerID;

-- task 10.3
select customerid,sum(orderamount)
from amazon.orders
group by CustomerID
having sum(orderamount)>5000;

-- task 11.1
select o.orderid,sum(od.quantity*od.unitprice)
from amazon.orders as o
join amazon.order_details as od
on o.orderid=od.orderid
group by o.orderid;

-- task 11.2
select c.customerid,c.name,count(o.orderid) as totalorders
from amazon.customers as c
join amazon.orders as o
where o.orderdate between '2024-04-22' and '2025-07-31'
group by c.customerid,c.name
order by totalorders desc
limit 1;

-- task 11.3
select s.suppliername,sum(p.stockquantity) as totalstock
from amazon.suppliers as s
join amazon.products as p
on s.supplierid=p.supplierid
group by s.suppliername
order by totalstock desc
limit 1;

-- task 13.1
select productid,totalrevenue
from(select productid,sum(quantity*unitprice) as totalrevenue
from amazon.order_details 
group by productid) as sales
order by totalrevenue desc limit 3;

-- task 13.2
select customerid,name from amazon.customers
where customerid not in( select customerid from amazon.orders);

-- task 14.1
select city,count(*) as primemember
from amazon.customers
where primemember ="yes"
group by city
order by primemember desc;

-- task 14.2
select p.category,count(od.productid) as totalorders
from amazon.products as p
join amazon.order_details as od
on p.productid=od.productid
group by p.category
order by totalorders desc limit 3;

-- task 12 
use amazon;
DROP TABLE IF EXISTS categories;
CREATE TABLE categories (
    categoryid INT AUTO_INCREMENT PRIMARY KEY,
    category VARCHAR(100),
    subcategory VARCHAR(100)
);
INSERT INTO categories (category, subcategory)
SELECT DISTINCT Category, SubCategory
FROM products;
ALTER TABLE products
ADD COLUMN categoryid INT;

SET SQL_SAFE_UPDATES = 0;

UPDATE products p
JOIN categories c
ON p.Category = c.category
AND p.SubCategory = c.subcategory
SET p.categoryid = c.categoryid;

SET SQL_SAFE_UPDATES = 1;
ALTER TABLE products
ADD CONSTRAINT fk_products_category
FOREIGN KEY (categoryid)
REFERENCES categories(categoryid);
SELECT * FROM amazon.categories;
SELECT * FROM amazon.products;


