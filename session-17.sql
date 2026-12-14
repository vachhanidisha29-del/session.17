USE hrdb;

CREATE TABLE gym_activity (
member_id INT PRIMARY KEY,
visits_last_30_days INT,
monthly_fee_inr INT,
FOREIGN KEY (member_id) REFERENCES members(member_id)
);

INSERT INTO gym_activity
(member_id, visits_last_30_days, monthly_fee_inr)
VALUES
(1, 2, 800),
(2, 5, 1000),
(3, 18, 2000),
(4, 12, 1500),
(5, 0, 900),
(6, 20, 2200),
(7, 9, 1300),
(8, 3, 1100),
(9, 16, 1800),
(10, 7, 1200),
(11, 25, 2500),
(12, 14, 1700),
(13, 1, 950),
(14, 19, 2100),
(15, 8, 1600);


-- Q2
SELECT
member_id,
CASE
WHEN visits_last_30_days >= 16 THEN 'Regular'
WHEN visits_last_30_days BETWEEN 8 AND 15 THEN 'Occasional'
ELSE 'Dormant'
END AS engagement
FROM gym_activity;



-- Q3
SELECT
CASE
WHEN monthly_fee_inr < 1200 THEN 'Basic'
WHEN monthly_fee_inr BETWEEN 1200 AND 1799 THEN 'Standard'
ELSE 'Premium'
END AS fee_category,
COUNT(member_id) AS total_members,
SUM(monthly_fee_inr) AS total_fees
FROM gym_activity
GROUP BY fee_category
ORDER BY
CASE fee_category
WHEN 'Basic' THEN 1
WHEN 'Standard' THEN 2
WHEN 'Premium' THEN 3
END;

-- Q4


SELECT
m.member_name,
CASE
WHEN g.visits_last_30_days < 4 THEN 'Churn Risk'
WHEN g.visits_last_30_days < 8 THEN 'Watch'
ELSE 'Healthy'
END AS risk_label
FROM members m
INNER JOIN gym_activity g
ON m.member_id = g.member_id
ORDER BY g.visits_last_30_days ASC;