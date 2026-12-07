select
	d_p.product_code,
    f_s.date,
    d_p.product, 
    d_p.variant, 
    f_s.sold_quantity,
    f_gp.gross_price,
    f_gp.fiscal_year,
    round(f_s.sold_quantity*f_gp.gross_price,2) as gross_total
from dim_product d_p
join fact_sales_monthly f_s 
on d_p.product_code = f_s.product_code
join fact_gross_price f_gp
on
	f_gp.product_code = f_s.product_code and 
    f_gp.fiscal_year = get_fiscal_year(f_s.date)
WHERE 
    f_s.customer_code = 90002002 
    and get_fiscal_year(f_s.date) = 2021 
    -- and get_fiscal_quarter(f_s.date) = 'Q4'
order by 
    f_s.date ASC;
    
    
    
select
	s.date,
    sum(s.sold_quantity*g.gross_price) as gross_total
from fact_sales_monthly s
join fact_gross_price g 
on 
	s.product_code = g.product_code and
    g.fiscal_year = get_fiscal_year(s.date)
where customer_code = 90002002
group by s.date
order by s.date asc;

select * from fact_sales_monthly;