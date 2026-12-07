select * from fact_sales_monthly;
select * from dim_customer;
select * from fact_gross_price;

select 
	c.market,sum(s.sold_quantity) as total_qty,
    case 
		when sum(s.sold_quantity) > 5000000 then "Gold"
        else "Silver"
    end as market_badge
from dim_customer c
join fact_sales_monthly s
on 
	c.customer_code = s.customer_code
where get_fiscal_year(s.date) = 2021
group by c.market
order by c.market asc;



WITH market_sales AS (
    SELECT 
        c.market,
        SUM(s.sold_quantity) AS total_qty
    FROM dim_customer c
    JOIN fact_sales_monthly s 
        ON c.customer_code = s.customer_code
    WHERE get_fiscal_year(s.date) = 2021
    GROUP BY c.market
)
SELECT 
    market,
    total_qty,
    CASE 
        WHEN total_qty > 5000000 THEN 'Gold'
        ELSE 'Silver'
    END AS market_badge
FROM market_sales
ORDER BY total_qty DESC;
