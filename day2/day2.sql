USE sprint_day1;

-- Challenge A: Filter Won status
SELECT * FROM sales_leads WHERE status = 'Won';

-- Challenge B: Total value for Won deals
SELECT SUM(deal_value) AS total_won_revenue 
FROM sales_leads 
WHERE status = 'Won';

-- Challenge C: Average deal value per department
SELECT department, AVG(deal_value) AS avg_deal_value 
FROM sales_leads 
GROUP BY department;

-- Challenge D: Departments with average deal > 10,000
SELECT department, AVG(deal_value) AS avg_deal_value 
FROM sales_leads 
GROUP BY department 
HAVING AVG(deal_value) > 10000;