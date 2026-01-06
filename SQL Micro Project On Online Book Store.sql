drop table if exists books;
create table books(Book_ID	int primary key,
Title	varchar(100),
Author	varchar(100),
Genre	varchar(100),
Published_Year	int,
Price	numeric(10,2),
Stock	int
);

drop table if exists customers;
create table customers (Customer_ID	int primary key,
Name	varchar(100),
Email	varchar(100),
Phone	varchar(100),
City	varchar(100),
Country	varchar(100)
);

drop table if exists orders;
create table orders(Order_ID	int primary key,
Customer_ID	int references customers(customer_id),
Book_ID	int references books(book_id),
Order_Date	date,
Quantity	int,
Total_Amount	numeric(10,2)
); 

select * from books;
select * from customers;
select * from orders;

--1) Retrieve all books in the "Fiction" genre

select *
from books
where genre='Fiction';

--2) Find books published after the year 1950

select *
from books
where published_year>'1950'
order by published_year;

--3) List all customers from the Canada

select *
from customers
where country='Canada';

--4) Show orders placed in November 2023

select * 
from orders
where order_date between '1-11-2023' and '30-11-2023'
order by order_date;

--5) Retrieve the total stock of books available

select sum(stock) as total_stock
from books;


--6) Find the details of the most expensive book

select *
from books
order by price desc limit 1;

--7) Show all customers who ordered more than 1 quantity of a book

select *
from orders
where quantity>1
order by quantity;


--8) Retrieve all orders where the total amount exceeds $20

select *
from orders
where total_amount>20
order by total_amount;

--9) List all genres available in the Books table

select distinct genre
from books ;

--10) Find the book with the lowest stock

 select *
 from books
 order by stock limit 1;

--11) Calculate the total revenue generated from all orders

select sum(total_amount) as total_revenue
from orders;



--Advance Queries
--1) Retrieve the total number of books sold for each genre

select b.genre,sum(o.quantity) as sold_quantity
from orders o
join
books b
on o.book_id=b.book_id
group by genre;


--2) Find the average price of books in the "Fantasy" genre

select avg(price)
from books
where genre='Fantasy';

--By using group by

select genre,avg(price) as avg_price
from books
group by genre
having genre='Fantasy';

--3) List customers who have placed at least 2 orders

select customer_id,count(order_id) as t
from orders
group by customer_id
having count(order_id)>=2
order by customer_id;

--Same query but joining table's to display customer name from customers table 

select o.customer_id,c.name,count(o.order_id) as order_count
from orders o
join customers c
on o.customer_id=c.customer_id
group by o.customer_id,c.name
having count(order_id)>=2
order by o.customer_id;

--4) Find the most frequently ordered book

select book_id,count(book_id) as most_freqently_orderedbook
from orders
group by book_id
order by most_freqently_orderedbook desc,book_id limit 1;

--Same query but using join to display book name from books table

select o.book_id,b.title,count(o.book_id) as most_freqently_orderedbook
from orders o
join books b
on o.book_id=b.book_id
group by o.book_id,b.title
order by most_freqently_orderedbook desc,o.book_id limit 1;


--5) Show the top 3 most expensive books of 'Fantasy' Genre

select *
from books b
where genre='Fantasy'
order by price desc limit 3;

--Same query with using group by

select *
from books
group by book_id,genre
having genre='Fantasy'
order by price desc limit 3;

--6) Retrieve the total quantity of books sold by each author

select b.author,sum(o.quantity) as books_sold
from books b
join orders o
on b.book_id=o.book_id
group by b.author;

--7) List the cities where customers who spent over $300

select distinct c.city,c.name,o.total_amount
from customers c
join orders o
on c.customer_id=o.customer_id
where total_amount>300
order by total_amount desc;

--8) Find the customer who spent the most on orders

select c.customer_id,c.name,sum(o.total_amount) as most_spend
from customers c
join orders o
on c.customer_id=o.customer_id
group by c.name,c.customer_id
order by most_spend desc limit 1;


--9) Calculate the stock remaining after fulfilling all orders

select o.book_id,b.stock,sum(o.quantity) as orders,b.stock-sum(o.quantity) as stock_left
from orders o
join
books b
on o.book_id=b.book_id
group by o.book_id,b.stock
order by book_id;

--using left join to display books that are not ordered

select b.book_id,b.title,b.stock,coalesce(sum(o.quantity),0) as orders,
b.stock-coalesce(sum(o.quantity),0) as stock_left
from books b
left join orders o
on b.book_id=o.book_id
group by b.book_id
order by b.book_id;








