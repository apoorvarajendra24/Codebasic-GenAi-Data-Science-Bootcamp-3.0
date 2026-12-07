-- normal query
select
	title,
    imdb_rating
from movies
order by imdb_rating desc
limit 1;

-- Subquery -> returning a single value
select
	title, imdb_rating
from movies
where imdb_rating = (
	select max(imdb_rating) from movies
    );

-- Subquery -> returning a list of value
select
	title, imdb_rating
from movies
where imdb_rating in (
	(select max(imdb_rating) from movies), 
    (select min(imdb_rating) from movies)
    );

-- Subquery -> returning a table
select 
	title, studio, imdb_rating 
from movies where imdb_rating > ( select avg(imdb_rating) from movies);

select name, (year(current_date()) - birth_year) as age
from actors 
where (year(current_date()) - birth_year) > 70 and  (year(current_date()) - birth_year)< 85;

select * 
from (select name, (year(current_date()) - birth_year) as age
from actors) as actors_age
where age > 70 and age < 85
order by age desc;


-- ANY clause
select actor_id, name from actors where actor_id = any(
select actor_id from movie_actor where movie_id in (101, 110, 121));

select title, imdb_rating from movies 
where imdb_rating > any(select min(imdb_rating) from movies where studio = "Marvel Studios");

-- ALL clause
select title, imdb_rating from movies 
where imdb_rating > (select max(imdb_rating) from movies where studio = "Marvel Studios");

select title, imdb_rating from movies 
where imdb_rating > all(select imdb_rating from movies where studio = "Marvel Studios");


-- Co-related Subquery
select a.name, group_concat(m.title separator " | ") as movie_list, count(m.title) as movie_cnt
from movies m
join movie_actor ma on m.movie_id = ma.movie_id
join actors a on a.actor_id = ma.actor_id
group by a.name
order by movie_cnt desc;

select ma.actor_id, a.name, count(*) as movie_cnt 
from movie_actor ma
join actors a on ma.actor_id = a.actor_id
group by actor_id
order by movie_cnt desc;

select 
	actor_id, 
    name,
    (select count(*) from movie_actor where actor_id = actors.actor_id) as movie_cnt
from actors
order by movie_cnt desc;








