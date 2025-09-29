--Find all information regarding individuals who were contacted via
--the organic or adwords channels, and started their account at any point 
--in 2016, sorted from newest to oldest.

SELECT * FROM web_events
WHERE channel IN ('organic' 'adwords')
AND occurred_at >='01-01-2016'
AND occurred_at <'01-01-2017'
ORDER BY occurred_at DESC;

--Find all the companies whose names do not start with 'C' and end with 's'

SELECT * FROM DATASET
WHERE NAME not LIKE 'C%'
      NAME LIKE 'S%';

--Fetch a list of orders where the
--standard_qty is zero and either the gloss_qty or poster_qty is over 1000.

SELECT * FROM orders
WHERE standard_qty = 0
AND (gloss_qty OR poster_qty > 1000);

--Retrieve all the accounts whose primary point of contact 
--has a name that starts with ‘T’ or ‘E’. The result should be ordered alphabetically. 

SELECT * FROM accounts
WHERE primary_poc like 'T%'
      primary_poc like 'E%'
ORDER BY primary_poc ASC;


--Retrieve the total number of unique sales reps and unique accounts

SELECT DISTINCT name,sales_rep_id
FROM accounts;


--Fetch the website and primary point of contact for these accounts 
--: Walmart, Target, and Nordstrom

SELECT * FROM accounts
WHERE website IN ('Walmart','Target', 'Nordstrom') 
AND primary_poc IN ('Walmart','Target', 'Nordstrom');








