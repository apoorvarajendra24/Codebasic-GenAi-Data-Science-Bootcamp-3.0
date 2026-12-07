with actors_age (actor_name, age) as (
	select name as x, (year(current_date()) - birth_year) as y
    from actors
)
select actor_name, age
from actors_age
where age > 70 and age < 85;


WITH converted AS (
    SELECT 
        f.movie_id,budget,revenue,unit,currency, m.title, m.imdb_rating ,
-- budget conversion        
        (CASE
            WHEN unit = 'Billions' THEN ROUND(budget * 1000, 2)
            WHEN unit = 'Thousands' THEN ROUND(budget / 1000, 2)
            ELSE ROUND(budget, 2)
        END) 
        * (CASE WHEN currency = 'USD' THEN 83.50 ELSE 1 END) AS converted_budget,
-- revenue conversion        
        (CASE
            WHEN unit = 'Billions' THEN ROUND(revenue * 1000, 2)
            WHEN unit = 'Thousands' THEN ROUND(revenue / 1000, 2)
            ELSE ROUND(revenue, 2)
        END) 
        * (CASE WHEN currency = 'USD' THEN 83.50 ELSE 1 END) AS converted_revenue
    FROM financials f
    JOIN movies m on f.movie_id = m.movie_id
),
profit AS (
    SELECT 
        movie_id, title, imdb_rating,
        ROUND(converted_revenue - converted_budget, 2) AS profit,
        ROUND((converted_revenue - converted_budget) * 100 / converted_budget,2) AS profit_per
    FROM converted
)
select *
from profit
where profit_per >= 500 and imdb_rating < (select avg(imdb_rating) from movies);


select x.movie_id, y.title, y.imdb_rating, x.profit_per 
from (select *, (revenue - budget)*100/budget as profit_per from financials) as x
join (select * from movies where imdb_rating < (select avg(imdb_rating) from movies)) as y
on x.movie_id = y.movie_id
where profit_per >= 500;

with 
	x as (select *, (revenue - budget)*100/budget as profit_per from financials),
    y as (select * from movies where imdb_rating < (select avg(imdb_rating) from movies))
select x.movie_id, y.title, y.imdb_rating, x.profit_per
from x join y
on x.movie_id = y.movie_id
where profit_per >= 500;
