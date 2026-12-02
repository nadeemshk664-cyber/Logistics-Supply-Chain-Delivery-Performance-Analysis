SELECT COUNT(*)
FROM supply_chain;

SELECT *
FROM supply_chain
LIMIT 10;

SELECT column_name, data_type
FROM information_schema.columns
WHERE table_name = 'supply_chain'
ORDER BY ordinal_position;

SELECT
    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(*) AS total_order_items,
    ROUND(AVG(sales), 2) AS average_sales,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(AVG(order_profit_per_order), 2) AS average_profit
FROM supply_chain;

SELECT
    delivery_status,
    COUNT(*) AS total_orders,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(), 2
    ) AS percentage
FROM supply_chain
GROUP BY delivery_status
ORDER BY total_orders DESC;

SELECT
    late_delivery_risk,
    COUNT(*) AS total_orders,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(), 2
    ) AS percentage
FROM supply_chain
GROUP BY late_delivery_risk;

SELECT
    shipping_mode,
    COUNT(*) AS total_orders,
    ROUND(AVG(days_for_shipping_real), 2) AS avg_shipping_days,
    ROUND(AVG(delay_days), 2) AS avg_delay_days,
    ROUND(AVG(late_delivery_risk) * 100, 2) AS late_delivery_percentage
FROM supply_chain
GROUP BY shipping_mode
ORDER BY late_delivery_percentage DESC;

SELECT
    order_region,
    COUNT(*) AS total_orders,
    ROUND(AVG(late_delivery_risk) * 100, 2) AS late_delivery_percentage,
    ROUND(AVG(delay_days), 2) AS avg_delay_days
FROM supply_chain
GROUP BY order_region
ORDER BY late_delivery_percentage DESC;

SELECT
    order_month,
    COUNT(*) AS total_orders,
    ROUND(AVG(late_delivery_risk) * 100, 2) AS late_delivery_percentage,
    ROUND(AVG(delay_days), 2) AS average_delay
FROM supply_chain
GROUP BY order_month
ORDER BY order_month;

SELECT
    market,
    COUNT(*) AS total_orders,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(AVG(late_delivery_risk) * 100, 2) AS late_delivery_percentage,
    ROUND(AVG(delay_days), 2) AS average_delay
FROM supply_chain
GROUP BY market
ORDER BY late_delivery_percentage DESC;

SELECT
    customer_segment,
    COUNT(*) AS total_orders,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(AVG(late_delivery_risk) * 100, 2) AS late_delivery_percentage
FROM supply_chain
GROUP BY customer_segment
ORDER BY total_sales DESC;

SELECT
    order_region,
    COUNT(*) AS total_orders,
    ROUND(AVG(late_delivery_risk) * 100, 2) AS late_delivery_percentage,
    ROUND(AVG(delay_days), 2) AS average_delay
FROM supply_chain
GROUP BY order_region
ORDER BY late_delivery_percentage DESC
LIMIT 10;

SELECT
    product_name,
    SUM(sales) AS total_sales,
    AVG(order_profit_per_order) AS average_profit,
    SUM(order_item_quantity) AS total_quantity
FROM supply_chain
GROUP BY product_name
ORDER BY average_profit DESC
LIMIT 10;

SELECT
    shipping_mode,
    ROUND(AVG(days_for_shipping_real), 2) AS actual_days,
    ROUND(AVG(days_for_shipment_scheduled), 2) AS scheduled_days,
    ROUND(AVG(delay_days), 2) AS average_delay
FROM supply_chain
GROUP BY shipping_mode
ORDER BY average_delay DESC;

SELECT
    CASE
        WHEN delay_days > 0 THEN 'Delayed'
        WHEN delay_days = 0 THEN 'On Time'
        ELSE 'Early'
    END AS delivery_category,
    COUNT(*) AS total_records
FROM supply_chain
GROUP BY delivery_category
ORDER BY total_records DESC;

SELECT
    order_region,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(AVG(late_delivery_risk) * 100, 2) AS late_risk_percentage
FROM supply_chain
GROUP BY order_region
HAVING AVG(late_delivery_risk) > 0.5
ORDER BY late_risk_percentage DESC;

SELECT
    shipping_mode,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(AVG(sales), 2) AS average_sales
FROM supply_chain
GROUP BY shipping_mode
ORDER BY total_sales DESC;

SELECT
    order_country,
    ROUND(SUM(sales), 2) AS total_sales
FROM supply_chain
GROUP BY order_country
ORDER BY total_sales DESC
LIMIT 10;

WITH region_performance AS (
    SELECT
        order_region,
        COUNT(DISTINCT order_id) AS total_orders,
        AVG(late_delivery_risk) * 100 AS late_percentage
    FROM supply_chain
    GROUP BY order_region
)
SELECT
    order_region,
    total_orders,
    ROUND(late_percentage, 2) AS late_percentage
FROM region_performance
ORDER BY late_percentage DESC;

SELECT
    order_month,
    COUNT(*) AS total_records,
    SUM(COUNT(*)) OVER (ORDER BY order_month) AS cumulative_records
FROM supply_chain
GROUP BY order_month
ORDER BY order_month;

SELECT
    shipping_mode,
    ROUND(AVG(delay_days), 2) AS average_delay,
    RANK() OVER (ORDER BY AVG(delay_days) DESC) AS delay_rank
FROM supply_chain
GROUP BY shipping_mode;

SELECT
    product_name,
    ROUND(SUM(sales), 2) AS total_sales,
    RANK() OVER (ORDER BY SUM(sales) DESC) AS sales_rank
FROM supply_chain
GROUP BY product_name
ORDER BY sales_rank
LIMIT 10;

SELECT
    order_month,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(AVG(late_delivery_risk) * 100, 2) AS late_risk_percentage,
    ROUND(AVG(delay_days), 2) AS average_delay
FROM supply_chain
GROUP BY order_month
ORDER BY order_month;

SELECT
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(AVG(late_delivery_risk) * 100, 2) AS late_risk_percentage,
    ROUND(AVG(delay_days), 2) AS average_delay_days,
    ROUND(AVG(days_for_shipping_real), 2) AS average_shipping_days,
    ROUND(SUM(sales), 2) AS total_sales
FROM supply_chain;

SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT order_id) AS unique_orders,
    COUNT(*) FILTER (WHERE order_date IS NULL) AS missing_order_dates,
    COUNT(*) FILTER (WHERE shipping_date IS NULL) AS missing_shipping_dates,
    COUNT(*) FILTER (WHERE sales IS NULL) AS missing_sales,
    COUNT(*) FILTER (WHERE delay_days IS NULL) AS missing_delays
FROM supply_chain;

