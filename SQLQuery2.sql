ALTER VIEW vw_PowerBI_Sales_Base AS
SELECT 
    o.order_id,
    c.customer_city,
    p.payment_type,
    o.order_status, 
    oi.product_id,
    (oi.price + oi.freight_value) AS total_value
FROM olist_orders_dataset o
JOIN olist_order_payments_dataset p ON o.order_id = p.order_id
JOIN olist_order_items_dataset oi ON o.order_id = oi.order_id
JOIN olist_customers_dataset c ON o.customer_id = c.customer_id;