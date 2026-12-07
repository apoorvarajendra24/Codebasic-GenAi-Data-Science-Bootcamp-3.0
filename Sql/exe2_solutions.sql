select * from movies where industry="bollywood" order by imdb_rating desc limit 5;
select * from movies order by release_year desc;
select title, release_year from movies where release_year=2022;
select title, release_year from movies where release_year>2020;
select title, studio from movies where studio in ("Marvel Studios","Hombale Films");
select title, release_year from movies where title like "%thor%" order by release_year;
select title, studio from movies where studio not in ("Marvel Studios");