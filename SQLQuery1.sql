CREATE VIEW vw_PowerBI_Sales_Base AS
SELECT 
    o.order_id,
    c.customer_unique_id,
    c.customer_city,
    c.customer_state,
    CAST(o.order_purchase_timestamp AS DATE) AS order_date,
    YEAR(o.order_purchase_timestamp) AS sales_year,
    MONTH(o.order_purchase_timestamp) AS sales_month,
    oi.price AS product_price,
    oi.freight_value,
    (oi.price + oi.freight_value) AS total_transaction_value
FROM olist_orders_dataset o
JOIN olist_order_items_dataset oi ON o.order_id = oi.order_id
JOIN olist_customers_dataset c ON o.customer_id = c.customer_id
WHERE o.order_status = 'delivered';