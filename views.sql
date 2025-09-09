SELECT o.id AS order_id, 
	o.account_id AS company_id, 
	a.name AS company, 
	o.occurred_at AS order_timestamp,
	o.total AS total_quantity_ordered,
	o.total_amt_usd,
	s.name AS sales_rep_attendant, 
	a.primary_poc AS point_of_contact,
	r.name AS region
FROM orders o
JOIN accounts a
ON a.id = o.account_id
JOIN sales_reps s
ON s.id = a.sales_rep_id
JOIN region r
ON r.id = s.region_id
ORDER BY order_timestamp;

CREATE VIEW public.demo AS (
	SELECT accounts.id, accounts.name AS company_name, accounts.primary_poc AS point_of_contact, sales_reps.name AS sales_attendant 
	FROM accounts
	LEFT JOIN sales_reps
	ON sales_reps.id = accounts.sales_rep_id
);

ALTER view demo RENAME to comapany_sales_reps;

SELECT * FROM demo;

CREATE VIEW public.company_orders AS (
SELECT o.id AS order_id, 
	o.account_id AS company_id, 
	a.name AS company, 
	o.occurred_at AS order_timestamp,
	o.total AS total_quantity_ordered,
	o.total_amt_usd,
	s.name AS sales_rep_attendant, 
	a.primary_poc AS point_of_contact,
	r.name AS region
FROM orders o
JOIN accounts a
ON a.id = o.account_id
JOIN sales_reps s
ON s.id = a.sales_rep_id
JOIN region r
ON r.id = s.region_id
ORDER BY order_timestamp
);

SELECT * FROM company_orders;

SELECT sales_rep_attendant, SUM(total_amt_usd) AS total_amt_generated
FROM company_orders
GROUP BY sales_rep_attendant
ORDER BY total_amt_generated DESC
LIMIT 5;

-- CLASS ASSIGNMENT: Find the total amount of goods sold by each sales rep attendant and the company that purchased the most in terms of financial value and quantity
SELECT sales_rep_attendant, company, SUM(total_quantity_ordered) AS total_ordered, SUM(total_amt_usd) AS total_amt_generated
FROM company_orders
GROUP BY sales_rep_attendant, company
ORDER BY total_amt_generated DESC;

