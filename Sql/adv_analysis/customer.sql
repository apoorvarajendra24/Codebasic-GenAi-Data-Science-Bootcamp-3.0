-- Analysis

-- Month --> 2021
-- Product Name --> individual
-- Variant 
-- Sold Qty
-- Gross price per item
-- Gross price total
-- Customer --> chroma

select * from dim_customer where customer like "%croma%";

select d_c.customer_code, f_s.product_code, sold_quantity, customer
from dim_customer d_c
join fact_sales_monthly f_s on d_c.customer_code = f_s.customer_code
where customer = "Croma";
