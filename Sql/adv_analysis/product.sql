select
	d_p.product_code,
    f_s.date,
    d_p.product, 
    d_p.variant, 
    f_s.sold_quantity
from dim_product d_p
join fact_sales_monthly f_s 
on d_p.product_code = f_s.product_code
WHERE 
    f_s.customer_code = 90002002 
    and get_fiscal_year(f_s.date) = 2021 
    and get_fiscal_quarter(f_s.date) = 'Q4'
order by 
    f_s.date ASC;


