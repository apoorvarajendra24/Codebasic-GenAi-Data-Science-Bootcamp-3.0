SELECT
    get_fiscal_year(date) AS fiscal_year,
    SUM(round(sold_quantity*gross_price,2)) AS yearly_sales
FROM fact_sales_monthly s
JOIN fact_gross_price g
ON 
	get_fiscal_year(s.date) = g.fiscal_year AND
    s.product_code = g.product_code
WHERE customer_code = 90002002 
GROUP BY get_fiscal_year(date)
ORDER BY fiscal_year ASC;


SELECT 
    get_fiscal_year(s.date) AS fiscal_year,
    s.product_code,
    SUM(sold_quantity*g.gross_price) AS total_sales
FROM fact_sales_monthly s
JOIN fact_gross_price g
ON 
	get_fiscal_year(s.date) = g.fiscal_year AND 
    s.product_code = g.product_code
WHERE customer_code = 90002002 
GROUP BY get_fiscal_year(date), product_code
ORDER BY fiscal_year ASC, total_sales DESC;