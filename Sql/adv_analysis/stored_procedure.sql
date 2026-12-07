CREATE DEFINER=`root`@`localhost` PROCEDURE `get_monthly_gross_sales_for_customer`(
	c_code INT
)
BEGIN
	select
		s.date,
		sum(s.sold_quantity*g.gross_price) as gross_total
	from fact_sales_monthly s
	join fact_gross_price g 
	on 
		s.product_code = g.product_code and
		g.fiscal_year = get_fiscal_year(s.date)
	where customer_code = c_code
	group by s.date
	order by s.date asc;
END