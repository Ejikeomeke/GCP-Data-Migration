-- --Assignent Coorection
-- SELECT * FROM web_events
-- 	WHERE EXTRACT(YEAR FROM occurred_at) <= 2015 AND 
-- 		EXTRACT(MONTH FROM occurred_at) <= 2
-- 	ORDER BY occurred_at;

SELECT channel, COUNT(channel) AS channel_usage 
	FROM web_events
	GROUP BY channel
	ORDER BY channel_usage;


SELECT EXTRACT(YEAR FROM occurred_at) AS years, COUNT(occurred_at) AS web_events_count_yearly 
	FROM web_events
	GROUP BY years
	ORDER BY web_events_count_yearly;

-- counting the number of companies assigned to the sales rep
SELECT sales_rep_id, COUNT(sales_rep_id) AS company_asg FROM accounts
	GROUP BY sales_rep_id
	ORDER BY company_asg DESC;

SELECT * FROM sales_reps;
SELECT * FROM accounts;

-- let's see the name of the sales reps by joining the accounts and sales_reps TABLE
SELECT a.id, a.name AS company_name, 
	a.primary_poc AS point_contact, 
	s.name AS sales_rep_name 
	FROM accounts a
	JOIN sales_reps s
	ON a.sales_rep_id = s.id;

-- now let's count the number of companies handled by each employee
SELECT  s.name AS sales_rep_name, 
	COUNT(s.name) AS companies_asg
	FROM accounts a
	JOIN sales_reps s
	ON a.sales_rep_id = s.id
	GROUP BY s."name"
	ORDER BY companies_asg DESC;

-- ASSIGNMENT: find the total amount spent and ordered by each company
SELECT * FROM orders;
SELECT * FROM web_events;
