-- Highest Cost Orders from Strata Scratch
-- Difficulty Medium

/* Find the customers with the highest daily total order cost between 
2019-02-01 and 2019-05-01. If a customer had more than one order on a certain day, 
sum the order costs on a daily basis. Output each customer's first name, total cost 
of their items, and the date. If multiple customers tie for the highest daily total 
on the same date, return all of them.*/

/* table customers

address:        text
city:           text
first_name:     text
id:             bigint
last_name:      text
phone_number:   text

table orders

cust_id:   bigint
id:        bigint
order_date:    date
order_details:   text
total_order_cost:  bigint 
*/

/* Find the customers with the highest daily total order cost between 
2019-02-01 and 2019-05-01. If a customer had more than one order on a certain day, 
sum the order costs on a daily basis. Output each customer's first name, total cost 
of their items, and the date. If multiple customers tie for the highest daily total 
on the same date, return all of them. */

Select c.first_name, o.order_date, sum(o.total_order_cost) as total_spend
from customers c
inner join orders o
on c.id = o.id
where o.order_date between '2019-02-01' and '2019-05-01'
group by c.first_name;
