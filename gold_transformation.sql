-- Please edit the sample below
CREATE OR REFRESH MATERIALIZED VIEW silver.cleaned_sales_data
(
    CONSTRAINT sales_quantity_check EXPECT(quantity IS NOT NULL) ON VIOLATION DROP ROW,
    CONSTRAINT sales_channel_check EXPECT(channel IS NOT NULL) ON VIOLATION DROP ROW,
    CONSTRAINT sales_promo_code_check EXPECT(promo_code IS NOT NULL) ON VIOLATION DROP ROW,
    CONSTRAINT customer_email_check EXPECT(email IS NOT NULL) ON VIOLATION DROP ROW
)
COMMENT "cleaned sales data"
AS
SELECT 
    fs.sales_id,
    fs.order_date,
    fs.customer_id,
    fs.product_id,
    fs.quantity,
    fs.discount,
    fs.region_id,
    fs.channel,
    fs.promo_code,
    c.first_name,
    c.last_name,
    c.email,
    c.join_date,
    c.vip,
    p.product_name,
    p.category,
    p.price,
    p.in_stock,
    r.region_name,
    r.country,
    fs.quantity * p.price AS revenue
FROM 
    lakeflow_dlt_uc.silver.fact_sales fs
LEFT JOIN
    lakeflow_dlt_uc.silver.customers c
    ON fs.customer_id = c.customer_id
LEFT JOIN
    lakeflow_dlt_uc.silver.product p
    ON fs.product_id = p.product_id
LEFT JOIN
    lakeflow_dlt_uc.silver.region r
    ON fs.region_id = r.region_id
WHERE
    fs.quantity IS NOT NULL
    AND fs.channel IS NOT NULL
    AND fs.promo_code IS NOT NULL
    AND c.email IS NOT NULL
