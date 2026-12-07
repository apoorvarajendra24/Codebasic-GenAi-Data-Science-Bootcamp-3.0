-- Inner join
select m.movie_id, title, budget, revenue, unit, currency
from movies m
join financials f
on m.movie_id = f.movie_id;

-- Left join
select m.movie_id, title, budget, revenue, unit, currency
from movies m
left join financials f
on m.movie_id = f.movie_id;

-- Right join
select f.movie_id, title, budget, revenue, unit, currency
from movies m
right join financials f
on m.movie_id = f.movie_id;

-- Full Outer join
select m.movie_id, title, budget, revenue, unit, currency
from movies m
left join financials f
on m.movie_id = f.movie_id
union
select m.movie_id, title, budget, revenue, unit, currency
from movies m
right join financials f
on m.movie_id = f.movie_id;

-- Using
select m.movie_id, title, budget
from movies m
left join financials f
using (movie_id);



select 
	m.title, group_concat(a.name separator " | ") as actors
from movies m
join movie_actor ma on ma.movie_id = m.movie_id
join actors a on a.actor_id = ma.actor_id
group by m.movie_id
order by m.title;

select a.name, group_concat(m.title separator " | ") as movie_title, count(m.title) as movie_cnt
from actors a
join movie_actor ma on a.actor_id = ma.actor_id
join movies m on ma.movie_id = m.movie_id
group by a.name
order by movie_cnt desc;


select m.title, l.name 
from movies m
join languages l using (language_id);

select 
	l.name as language,
    count(m.title) as movie_cnt
from languages l
join movies m using (language_id)
group by l.name
order by movie_cnt desc;

select
	m.title,
    l.name
from movies m
join languages l 
using (language_id)
where l.name = "Telugu";


select
	m.title,
    l.name,
    f.revenue, f.unit,
    case 
		when f.unit = "Thousands" then round(f.revenue/1000,2)
        when f.unit = "Billions" then round(f.revenue*1000,2)
        else round(f.revenue,2)
    end as revenue_miln
from movies m
join languages l using(language_id)
join financials f using(movie_id)
where l.name="Hindi"
order by revenue_miln desc;
