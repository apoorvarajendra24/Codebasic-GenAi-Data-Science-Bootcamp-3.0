SELECT * FROM gdb0041.fact_sales_monthly;

select *
from fact_sales_monthly
where 
	customer_code = 90002002 and 
    get_fiscal_year(date)=2021 and
    get_fiscal_quarter(date)="Q4"
order by date asc
limit 1000000;
