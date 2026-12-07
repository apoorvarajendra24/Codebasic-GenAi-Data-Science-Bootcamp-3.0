insert into movies
values (default,"krish 5","Bollywood",2030,4.0,"Yash raj films",1);

insert into movies
(title, industry, language_id)
values 
("baghban 2","bollywood", 1),
("baghban 3","bollywood", 1),
("baghban 4","bollywood", 1);

SELECT * FROM moviesdb.movies;

-- Update
update movies 
set 
	release_year=2022,
    imdb_rating=2.0
where movie_id=142;

-- Multiple rows updated but carefully -- if not using primary key 
-- 1. Turn off safe mode
SET SQL_SAFE_UPDATES = 0;

select movie_id from movies where title like "%Baghban%";

update movies
set 
	studio="Dhanraj film studios"
where movie_id in (142,143,144);

-- 3. Turn safe mode back on (best practice)
SET SQL_SAFE_UPDATES = 1;

select * from movies;

-- Delete
delete from movies where movie_id = 144;

delete from movies where movie_id in (141,142,143);
