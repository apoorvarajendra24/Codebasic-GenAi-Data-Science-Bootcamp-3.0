select count(title) as cnt from movies where release_year between 2015 and 2022;
select min(release_year) as min_year, max(release_year) as max_year from movies;

select release_year,  
count(*) as total_movies
from movies
group by release_year
order by release_year desc;