-- Zippto Night Owl: SQL cross-checks for the notebook analysis.
-- Tables: orders_clean (cleaned delivered orders from zippto.ipynb)
--         experiment_assignment (customer experiment groups)

-- Q2: Net GMV by city since launch, ranked
SELECT city_clean, ROUND(SUM(net_gmv)) AS net_gmv
FROM orders_clean
WHERE since_launch = 1
GROUP BY city_clean
ORDER BY net_gmv DESC;

-- Q4 + Q6: Night vs day orders, AOV and margin per order
SELECT night, COUNT(*) AS orders, ROUND(AVG(gmv), 2) AS aov,
       ROUND(AVG(contribution_margin), 2) AS margin_per_order
FROM orders_clean
WHERE since_launch = 1
GROUP BY night;

-- Q12 check: Night orders by experiment group (JOIN)
SELECT e.experiment_group, COUNT(*) AS night_orders
FROM orders_clean o
JOIN experiment_assignment e ON o.customer_id = e.customer_id
WHERE o.since_launch = 1 AND o.night = 1
GROUP BY e.experiment_group;
