create database emp;

use emp;
create table papai (
id int primary key,
name varchar(50),
age int not null);

insert into papai values(101,"ram", 20);
insert into papai values(102,"rahim",22);
insert into papai values(103,"rakesh",23);
insert into papai values(104,"raktim",19);

select * from papai;

create table papai1(
id int primary key,
name  varchar(50));

insert into papai1 values(199,"roni");
insert into papai1 values(200,"rohit");
insert into papai1 values(201,"abhra");
insert into papai1 values(202,"sahil");
insert into papai1 values(203,"dipshikha");

select * from papai1;

--  data insert korar another technique  -- 
  
insert into papai1(id , name)
values
(101,"papai"),
(102,"sonai"),
(103,"sudipta"),
(104,"monis");

select * from papai1;

create table papai2(
rollno int primary key,
name varchar(50),
marks int not null,
grade varchar (2),
city varchar (50));

insert into papai2 values(110,"papai",98,"A","kolkata");
insert into papai2 values(111,"santosh",89,"B","medinipur");
insert into papai2 values(112,"sradhya",95,"A","chennai");
insert into papai2 values(113,"harry",70,"B","rajasthan");
insert into papai2 values(114,"soumen",80,"B","lakhnou");
insert into papai2 values(115,"kartik",60,"C","delhi");

select * from papai2;

select name, marks, city from papai2;

select distinct city from papai2;

--  where clause use      -- 
select * from papai2
where marks>80; 
select name ,grade from papai2
where marks >90;
select * from papai2
where grade ="A" and rollno = 112;

--  limit clause    --
select * from papai2 limit 3;  

--  order by clause      --  
select * from papai2 
order by city asc;
select * from papai2 
order by name asc;
select * from papai2 
order by rollno desc ;

--    aggregate function     --
create table papai3(
id int primary key,
amount int not null,
payment varchar(50),
date int );

insert into papai3 value(1,60,"cash",24-09-2020);
insert into papai3 value(2,30,"credit card",27-4-2020);
insert into papai3 value(3,90,"credit card",07-07-2020);
insert into papai3 value(4,50,"debit card",12-02-2020);
insert into papai3 value(5,40,"mobile payment",20-11-2020);
insert into papai3 value(6,40,"debit card",28-06-2021);
insert into papai3 value(7,10,"cash",25-08-2021);

select * from papai3;

select count(amount) from papai3;
select sum(amount) from papai3;
select max(amount) from papai3;
select min(amount) from papai3;
select avg(amount) from papai3;
select round(avg(amount) , 2) from papai3;        		 	# jodi decemil er por besi number thake tokhon ata use korte hoy #

--    group by value     --

select payment , sum(amount) as total
from papai3
group by payment order by total asc;

--    having clause     --

select payment , count(amount) as total
from papai3 group by payment
having count(amount) >= 2 and count(amount) <4
order by total asc  ;
select * from papai3;

--      joining in sql       -- 

create table papai5(
id int primary key,
name varchar (50),
age int not null,
profesion varchar(50));

insert into papai5 
(id,name,age, profesion)
value
(1,"papai",21,"data analyst"),
(2,"sudipta",22,"web developere"),
(3,"rakesh",22,"full stack developer"),
(4,"kartik",22,"data analyst"),
(5,"rahul",23,"software developer");

select * from papai5;

create table payment(
id int primary key,
amount int not null,
payment_mode varchar (20),
date varchar(50));

insert into payment
(id,amount,payment_mode,date)
value
(1,50000,"cash","24-09-2020"),
(2,46000,"credit card ","27-04-2020"),
(3,40000,"credit card ", "07-07-2020"),
(4,46000,"debit card","12-02-2020"),
(5,60000,"mobile payment","20-11-2020");

select * from payment ;

select * from papai5 
inner join payment  on papai5.id = payment.id;
select * from papai5 
left join payment  on papai5.id = payment.id;

select * from papai5 
right join payment  on papai5.id = payment.id;

select papai5.name , payment.amount , papai5.profesion from papai5 
inner join payment  on papai5.id = payment.id;

select * from papai5 
left join payment  on papai5.id = payment.id
union 
select * from papai5 
right join payment  on papai5.id = payment.id;

--    sql subsquary    --

create table subquary(
id int primary key,
name varchar (50),
marks int not null,
grade varchar(2),
city varchar(50));

insert into subquary
(id,name , marks , grade , city)
value
(101,"anil",78,"C","pune"),
(102,"bhumika",93,"A","mumbai"),
(103,"chetan",85,"B","mumbai"),
(104,"dhruv",96,"A","delhi"),
(105,"dipshikha",92,"A","delhi"),
(106,"farah",82,"A","delhi");

select * from subquary;
select avg(marks) from subquary;

select name,marks ,city  from subquary
where marks > 87.6667 
order by marks asc;

--    subquary update automatic the use this quaries      --
  
select name,marks ,city  from subquary
where marks > (select avg(marks) from subquary);

select id from subquary
where id % 2 =0;

--    subquary update automatic the use this quaries      --

select id , name from subquary
where id in (select id from subquary where id % 2 =0) ;

select marks ,city from subquary 
where city = "delhi"
order by marks asc ;

select max(marks)
from (select * from subquary where city = "delhi") as temp;
