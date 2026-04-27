-- 1. Fake Urgency Detection
SELECT product_id, COUNT(*) AS views
FROM User_Events
WHERE event_type = 'view'
GROUP BY product_id
HAVING views < 3;

-- 2. Price Manipulation Detection
SELECT product_id, price,
       LAG(price) OVER (PARTITION BY product_id ORDER BY timestamp) AS prev_price
FROM Price_History;

-- 3. Suspicious Conversion Rate
SELECT product_id,
       SUM(CASE WHEN event_type='purchase' THEN 1 ELSE 0 END) * 1.0 /
       COUNT(*) AS conversion_rate
FROM User_Events
GROUP BY product_id;

-- 4. Time Gap Analysis
SELECT user_id,
       TIMESTAMPDIFF(SECOND,
           LAG(event_time) OVER (PARTITION BY user_id ORDER BY event_time),
           event_time) AS time_gap
FROM User_Events;

-- 5. Product Popularity Ranking
SELECT product_id,
       COUNT(*) AS views,
       RANK() OVER (ORDER BY COUNT(*) DESC) AS rank
FROM User_Events
GROUP BY product_id;
