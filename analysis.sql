-- Vrinda Store Q1: Which month had the highest delivered sales value?
SELECT SUBSTR(order_date, 1, 7) AS sales_month,
       SUM(amount_inr) AS delivered_sales_inr
FROM vrinda_store_order_lines
WHERE status = 'Delivered'
GROUP BY sales_month
ORDER BY delivered_sales_inr DESC, sales_month
LIMIT 1;

-- Vrinda Store Q2: Which five categories sold the most delivered units?
SELECT category, SUM(quantity) AS delivered_units
FROM vrinda_store_order_lines
WHERE status = 'Delivered'
GROUP BY category
ORDER BY delivered_units DESC, category
LIMIT 5;

-- Vrinda Store Q3: What share of orders was fully delivered on each channel?
-- Consolidate multiple lines for the same order ID within each channel.
WITH orders_by_channel AS (
    SELECT channel, order_id,
           MIN(CASE WHEN status = 'Delivered' THEN 1 ELSE 0 END) AS fully_delivered
    FROM vrinda_store_order_lines
    GROUP BY channel, order_id
)
SELECT channel,
       COUNT(*) AS total_orders,
       SUM(fully_delivered) AS fully_delivered_orders,
       ROUND(100.0 * SUM(fully_delivered) / COUNT(*), 2) AS fully_delivered_pct
FROM orders_by_channel
GROUP BY channel
ORDER BY fully_delivered_pct DESC, channel;
