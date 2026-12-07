WITH cte1 as (
SELECT 
	s.date, 
	s.customer_code,
	s.product_code,
	p.product, p.variant, 
	s.sold_quantity,
    c.market,
	g.gross_price as gross_price_per_item,
	ROUND(s.sold_quantity*g.gross_price,2) as gross_price_total,
	pre.pre_invoice_discount_pct
FROM fact_sales_monthly s
JOIN dim_customer c 
ON 
	s.customer_code = c.customer_code
JOIN dim_product p
ON 
	s.product_code=p.product_code
JOIN fact_gross_price g
ON 
	g.fiscal_year=s.fiscal_year AND
	g.product_code=s.product_code
JOIN fact_pre_invoice_deductions as pre
ON 
	pre.customer_code = s.customer_code AND
	pre.fiscal_year=s.fiscal_year
)
select 
	*,
    (gross_price_total - gross_price_total * pre_invoice_discount_pct) as net_invoice_sales
from cte1;


-- Using Views
select 
	*,
    (1 - pre_invoice_discount_pct) * gross_price_total as net_invoice_sales,
    (post.discounts_pct + post.other_deductions_pct) as post_invoice_discount_pct
from sales_pre_inv_discount pre;


with cte2 as (
select 
	*,
    (1 - pre_invoice_discount_pct) * gross_price_total as net_invoice_sales,
    (post.discounts_pct + post.other_deductions_pct) as post_invoice_discount_pct
from sales_pre_inv_discount pre
join fact_post_invoice_deductions post
on 
	pre.product_code = post.product_code and
    pre.customer_code = post.customer_code and
    pre.date = post.date
)
select 
	*,
    (1-post_invoice_diduction_pct) * net_invoice_sales as net_sales
from cte2;











