WITH product_sales AS (
    SELECT
        d_p.product_code,
        f_s.date,
        d_p.product, 
        d_p.variant, 
        f_s.sold_quantity
    FROM dim_product d_p
    JOIN fact_sales_monthly f_s 
        ON d_p.product_code = f_s.product_code
    WHERE 
        f_s.customer_code = 90002002 
        AND get_fiscal_year(f_s.date) = 2021 
        -- AND get_fiscal_quarter(f_s.date) = 'Q4'
)
SELECT 
    f_gp.product_code,
    p.date,
    p.product,
    p.variant,
    p.sold_quantity,
    f_gp.fiscal_year,
    f_gp.gross_price,
    p.sold_quantity * f_gp.gross_price as gross_total
FROM fact_gross_price f_gp
JOIN product_sales p 
    ON 
    f_gp.product_code = p.product_code and 
    f_gp.fiscal_year = get_fiscal_year(p.date);
    
select * from fact_gross_price;