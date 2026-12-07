select release_year, count(*) as cnt 
from movies group by release_year 
having cnt>2
order by release_year desc;

select year(curdate());
select *, year(curdate())- birth_year as age from actors;
select *, (revenue - budget) as profit from financials;


WITH converted AS (
    SELECT movie_id,
        budget,
        revenue,
        unit,
        currency,
        CASE
            WHEN unit = 'Billions' THEN budget * 1000
            WHEN unit = 'Millions' THEN budget
            WHEN unit = 'Thousands' THEN budget / 1000
        END AS converted_budget,
        CASE
            WHEN unit = 'Billions' THEN revenue * 1000
            WHEN unit = 'Millions' THEN revenue
            WHEN unit = 'Thousands' THEN revenue / 1000
        END AS converted_revenue
    FROM financials
)
select *, round((converted_revenue - converted_budget),2) as profit,
round((converted_revenue - converted_budget) * 100 / converted_budget,2) as profit_percentage
from converted;
 