select TitleOfCourtesy, FirstName, LastName from Employees 
where City = 'London' 
order by FirstName asc;

select ProductID, ProductName, UnitPrice, UnitsInStock from Products 
where UnitsInStock < 30 
order by UnitsInStock desc;

select CustomerID, CompanyName, Phone from Customers 
where Country in ('Sweden', 'Germany', 'France', 'Spain', 'UK');

select * from Customers 
where Fax is null;

select * from Products 
where UnitsInStock < ReorderLevel and UnitsOnOrder != 0;

select FirstName, LastName from Employees 
where year(HireDate) = 1993;

select * from Products 
where UnitPrice between 50 and 100;

select * from Customers 
where CompanyName like 'M%';

select * from Customers 
where ContactTitle like '%manager%';

Select Count(*) as จำนวน,
avg(unitprice) as ราคาเฉลี่ย,
max(unitprice) as ราคาสูงสุด,
min(unitprice) as ราคาต่ำสุด,
sum(unitsInStock) as จำนวนสินค้ารวมทั้งหมด 
from Products;

select CategoryID, count(*) as จำนวน from products
group by CategoryID


Select ReceiptID, sum(UnitPrice*Quantity) as ยอดเงินรวม
from details
group by ReceiptID

select
    categoryid,
    count(*) as productcount
from dbo.products
group by categoryid
having count(*) >= 2;


select 
    country, 
    count(*) as จำนวนลูกค้า
from 
    customers
group by 
    country
having 
    count(*) > 3;

    select 
    orderid, 
    count(*) as จำนวนรายการ
from 
    [order details]
group by 
    orderid
having 
    count(*) = 1;

    select 
    categoryid,
    avg(unitprice) as ราคาเฉลี่ย,
    max(unitprice) as ราคาสูงสุด,
    min(unitprice) as ราคาต่ำสุด
from  products
where supplierid <10
group by categoryid
having avg(unitprice) < 20;





select categoryid, avg(unitprice) as ราคาเฉลี่ย
     ,max(unitprice) as ราคาสูงสุด , min(unitprice) as ราคาต่ำสุด
from products
where supplierid < 10
group by categoryid
having avg(unitprice) < 20

select 
    employeeid, 
    count(orderid) as จำนวนใบเสร็จ
from 
    orders
where 
    year(orderdate) = 1997 
    and shipcountry = 'USA'
group by 
    employeeid
having 
    count(*) >= 10;