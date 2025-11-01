create database IGLcompany;
use IGLcompany;
create table customers(
customer_id int primary key,
name varchar(50),
tier varchar(20)
);
insert into customers(customer_id,name,tier)values
(1,'Piyush','Premium'),
(2,'Priya','Regular'),
(3,'Rahul','Premium'),
(4,'Neha','Regular');
select * from customers;
create table transactions(
transaction_id int auto_increment primary key,
customer_id int,
transaction_date DATE,
category varchar(50),
amount decimal(10,2),
foreign key(customer_id) references
customers(customer_id)
);
insert into transactions(customer_id,transaction_date,category,amount)values
(1,'2025-08-10','Grocery',500),
(2,'2025-10-01','Clothes',1200),
(3,'2025-02-15','Electronics',2000);
select * from transactions;
select c.customer_id,c.name
from customers c
left join transactions t
on c.customer_id = t.customer_id
and t.transaction_date >= current_date-interval 6
month where t.customer_id is NULL;